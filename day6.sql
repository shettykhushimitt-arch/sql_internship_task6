-- using scalar subqueries

-- Scalar subqueries return exactly one value (one row, one column).
-- Used when the outer query needs a single value for comparison


use library_database_management_system;

select title, copies
from book
where copies != (select max(copies) from book);


select *
from book
where year = (select min(year) from book);


SELECT title, copies
FROM book
WHERE copies > (SELECT AVG(copies) FROM book);


-- correlated subquery

-- A subquery that depends on the outer query for its value.
-- runs again and again for each row of the outer query.
-- usually written with EXISTS, IN, or direct comparison.

--   exists:Checks whether the subquery returns at least one row for the outer query row.
-- exists works better for correlated subqueries, especially when the subquery depends on outer rows and you only care about existence

select name
from author a
where EXISTS (
    select 1
    from book b
    where b.author_id = a.author_id and b.copies > 5
);

-- in:Checks whether the outer query value matches any value in the subquery’s result.
-- 'in' works well when subquery returns a small list of known values.

SELECT title
FROM book
WHERE author_id IN (SELECT author_id FROM book WHERE copies > 5);

-- some  more examples
select title
from book
where author_id in (
    select author_id
    from book
    group by author_id
    having count(*) > 1
);

select name
from member
where member_id in (
    select member_id
    from loan
);

select name
from author a
where exists (
    select 1
    from book b
    where b.author_id = a.author_id
);

SELECT name
FROM member m
WHERE EXISTS (
    SELECT 1
    FROM loan l
    WHERE l.member_id = m.member_id
      AND l.loan_date > '2025-09-21'
);







