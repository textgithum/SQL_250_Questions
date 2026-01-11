create database Inter_View;
use Inter_View;

 create table employee (
 emp_id int primary key auto_increment,
 emp_name varchar(50),
 email varchar(50),
 salary int ,
 city varchar(50),
 dept_id int
 );
  
INSERT INTO employee (emp_name, email, salary, city, dept_id) VALUES
('Amit','amit@gmail.com',30000,'Pune',101),
('Neha','neha@gmail.com',35000,'Mumbai',102),
('Rahul','rahul@gmail.com',28000,'Pune',101),
('Sneha','sneha@gmail.com',40000,'Delhi',103),
('Rohan','rohan@gmail.com',45000,'Mumbai',102),
('Pooja','pooja@gmail.com',32000,'Pune',101),
('Kunal','kunal@gmail.com',38000,'Delhi',103),
('Anita','anita@gmail.com',29000,'Nagpur',104),
('Suresh','suresh@gmail.com',50000,'Mumbai',102),
('Meena','meena@gmail.com',31000,'Pune',101),
('Ajay','ajay@gmail.com',27000,'Nagpur',104),
('Nikita','nikita@gmail.com',36000,'Delhi',103),
('Vikas','vikas@gmail.com',42000,'Mumbai',102),
('Sonali','sonali@gmail.com',33000,'Pune',101),
('Arjun','arjun@gmail.com',48000,'Delhi',103),
('Komal','komal@gmail.com',26000,'Nagpur',104),
('Deepak','deepak@gmail.com',39000,'Mumbai',102),
('Isha','isha@gmail.com',34000,'Pune',101),
('Manoj','manoj@gmail.com',41000,'Delhi',103),
('Riya','riya@gmail.com',37000,'Mumbai',102),
('Nilesh','nilesh@gmail.com',29500,'Pune',101),
('Swati','swati@gmail.com',30500,'Delhi',103),
('Yash','yash@gmail.com',46000,'Mumbai',102),
('Priya','priya@gmail.com',31500,'Pune',101),
('Akash','akash@gmail.com',27500,'Nagpur',104),
('Pankaj','pankaj@gmail.com',38500,'Delhi',103),
('Simran','simran@gmail.com',35500,'Mumbai',102),
('Harsh','harsh@gmail.com',32500,'Pune',101),
('Kriti','kriti@gmail.com',44500,'Delhi',103),
('Varun','varun@gmail.com',49500,'Mumbai',102),
('Aarti','aarti@gmail.com',28500,'Nagpur',104),
('Mohit','mohit@gmail.com',36500,'Pune',101),
('Tina','tina@gmail.com',40500,'Delhi',103),
('Rakesh','rakesh@gmail.com',43500,'Mumbai',102),
('Bhavna','bhavna@gmail.com',29500,'Pune',101),
('Jay','jay@gmail.com',50500,'Delhi',103),
('Priti','priti@gmail.com',31500,'Mumbai',102),
('Sanket','sanket@gmail.com',34500,'Pune',101),
('Divya','divya@gmail.com',37500,'Delhi',103),
('Om','om@gmail.com',25500,'Nagpur',104),
('Karan','karan@gmail.com',46500,'Mumbai',102),
('Payal','payal@gmail.com',33500,'Pune',101),
('Ankur','ankur@gmail.com',42500,'Delhi',103),
('Ritu','ritu@gmail.com',29500,'Nagpur',104),
('Tejas','tejas@gmail.com',38500,'Mumbai',102),
('Mansi','mansi@gmail.com',31500,'Pune',101),
('Rohit','rohit@gmail.com',47500,'Delhi',103),
('Sheetal','sheetal@gmail.com',30500,'Nagpur',104),
('Dev','dev@gmail.com',52000,'Mumbai',102);

-- Topic:- Select
-- Q1. Write a query to display all records from the employee table.
select * from employee;
 
 -- Q2.	Write a query to display only employee name and salary.
 select emp_name, salary from employee;
 
 -- Q3.	Write a query to display employee id, name, and city.
 select emp_id, emp_name, city from employee;
 
 -- Q4. Write a query to display all employees whose salary is greater than 30000.
 select * from employee
 where salary > 30000;
 
 -- Q5.	Write a query to display employees working in a specific department.
select emp_name, dept_id from employee
where dept_id = 101;  -- or any specific department

-- topic:- WHERE with Conditions
-- Q6.	Write a query to display employees from Pune city.
 select emp_name, city from employee
 where city= 'Pune';
 
 -- Q7.	Write a query to display employees whose salary is less than 25000.
select emp_name, salary from employee
where salary <25000; 

-- Q8.	Write a query to display employees whose department id is 101.
select emp_name, dept_id from employee
where dept_id=101; 

-- Q9. Write a query to display employees not belonging to department 102.
select emp_name, dept_id from employee
where dept_id !=101; 

-- Q10.	Write a query to display employees whose city is not Mumbai.
select emp_name, city from employee
where city !='Mumbai'; 

-- AND / OR / NOT
-- Q11.	Write a query to display employees from Pune with salary greater than 30000.
select emp_name, city, salary from employee
where city='Pune' and salary>30000;

-- Q12.	Write a query to display employees from Mumbai or Delhi.
select emp_name, city from employee
where city='Delhi' or  city='Mumbai';

-- Q13.	Write a query to display employees whose salary is greater than 30000 and department id is 101.
select emp_name, salary, dept_id from employee
where salary>30000 and dept_id=101;

-- Q14.	Write a query to display employees who are not from Pune.
select emp_name, city from employee
where city !='Pune';

-- Q15.	Write a query to display employees whose salary is greater than 40000 or city is Mumbai.
select emp_name, salary, city from employee
where salary>40000 or city= 'Mumbai';

--  DISTINCT
-- Q16.	Write a query to display distinct cities from the employee table.
SELECT DISTINCT city  FROM employee;

-- Q17.	Write a query to display unique department ids.
SELECT DISTINCT dept_id  FROM employee;

-- Q18.	Write a query to display distinct combinations of city and department id.
SELECT DISTINCT dept_id, city FROM employee;

-- ORDER BY
-- Q19.	Write a query to display employees ordered by salary in ascending order.
SELECT * from employee
ORDER BY salary ASC;

-- Q20.	Write a query to display employees ordered by salary in descending order.
SELECT * from employee
ORDER BY salary desc;

-- Q21.	Write a query to sort employees by city name.
SELECT * from employee
ORDER BY city ASC;

-- Q22.	Write a query to sort employees by department id and salary.
SELECT * from employee
ORDER BY dept_id ASC, salary ASC;

-- LIMIT / OFFSET
-- Q23.	Write a query to display top 5 highest paid employees.
select emp_name, salary from employee
order by salary desc
limit 5;

-- Q24.	Write a query to display first 10 records from the employee table.
select * from employee
limit 10;

-- Q25.	Write a query to skip first 5 records and fetch next 10 records.
select * from employee
limit 10 offset 5;

-- Q26.	Write a query to display the second highest salary using LIMIT.
select emp_name, salary from employee
order by salary desc
limit 1 offset 1;

-- LIKE operator
-- 27.	Write a query to display employees whose name starts with ‘A’.
select emp_name from employee
where emp_name like 'A%';

-- 28.	Write a query to display employees whose name ends with ‘a’.
select emp_name from employee
where emp_name like '%a';

-- 29.	Write a query to display employees whose name contains ‘it’.
select emp_name from employee
where emp_name like '%it%';

-- 30.	Write a query to display employees whose email contains ‘gmail’.
select emp_name, email from employee
where email like '%gmail%';

--  IN / BETWEEN
-- Q31.	Write a query to display employees from Pune and Mumbai using IN.
select* from employee
where city in ('Pune','Mumbai');

-- Q32.	Write a query to display employees whose department id is in 101, 102, and 103.
select* from employee
where dept_id in (101, 102,103);

-- Q33.	Write a query to display employees whose salary is between 30000 and 40000.
select* from employee
where salary between 30000 and 40000; 

-- Q34.	Write a query to display employees whose salary is not between 25000 and 35000.
select* from employee
where salary not between 25000 and 35000;

-- IS NULL / IS NOT NULL
-- Q35.	Write a query to display employees whose email is NULL.
select* from employee
where email is null ;

-- Q36.	Write a query to display employees whose email is not NULL.
select* from employee
where email is not null ;

-- INSERT
-- Q37.	Write a query to insert a new employee record.
INSERT INTO employee (emp_name, email, salary, city, dept_id) VALUES('Rehhna','reh@gmail.com',38000,'Pune',101);

-- Q38.	Write a query to insert an employee without email value.
INSERT INTO employee (emp_name, salary, city, dept_id) VALUES('Rehhna',38000,'Pune',101);

-- Q39.	Write a query to insert multiple employee records in a single query.
INSERT INTO employee (emp_name, email, salary, city, dept_id)
VALUES
('Ayaan','ayaan@gmail.com',42000,'Mumbai',102),
('Ritika','ritika@gmail.com',35000,'Pune',101),
('Samar','samar@gmail.com',39000,'Delhi',103);

-- UPDATE
-- Q40.	Write a query to update salary of a specific employee.
update employee
set salary = 600000
where emp_id= 39;

-- Q41.	Write a query to increase salary by 5000 for all employees of department 101.
SET SQL_SAFE_UPDATES = 0;
update employee
set salary = salary+5000
where dept_id=101;

-- Q42.	Write a query to update city of an employee based on name.
UPDATE employee
SET city = 'Mumbai'
WHERE emp_name = 'Rehhna';

-- Q43.	Write a query to update department id for employees from Pune.
update employee
set dept_id=106
where city ='Pune';

-- DELETE
-- Q44.	Write a query to delete an employee using employee id.
delete from employee
where emp_id=6;

-- Q45.	Write a query to delete all employees from Nagpur city.
delete from employee
where city='Nagpur';

-- Q46.	Write a query to delete employees whose salary is less than 25000.
delete from employee where salary<25000;

-- Q47.	Write a query to delete employees whose email is NULL.
delete from employee where email is NULL;

-- MIXED / INTERVIEW FAVORITE
-- Q48.	Write a query to display employees from Pune ordered by salary in descending order.
select*from employee
where city='Pune'
order by salary desc;

-- Q49.	Write a query to display top 3 salaries.
select*from employee
order by salary desc
limit 3;

-- Q50.	Write a query to display employees whose salary is greater than average salary (basic logic).
SELECT *FROM employee
WHERE salary > (SELECT AVG(salary) FROM employee);

 
-- Q51.	Write a query to count total number of employees.
SELECT COUNT(*) AS total_employees
FROM employee;

-- Q52.	Write a query to display employees whose name length is greater than 5.
SELECT * from employee
where length(emp_name)>5;

-- Q53.	Write a query to display employees not belonging to department 101.
select* from employee
where dept_id !=101;

-- Q54.	Write a query to update salary where city is Delhi.
 update employee
 set salary=80000
 where city= 'Delhi';
 
-- Q55.	Write a query to delete the last inserted record.
DELETE FROM employee
ORDER BY emp_id DESC
LIMIT 1;

-- Q56.	Write a query to display employees whose name contains ‘an’.
select* from employee
where emp_name like '%an%';

-- Q57.	Write a query to display employees with duplicate city values.
SELECT *FROM employee
WHERE city IN (
    SELECT city
    FROM employee
    GROUP BY city
    HAVING COUNT(*) > 1
);

-- Q58.	Write a query to display employees whose salary is greater than or equal to 40000.
select * from employee
where salary >=40000;

-- Q59.	Write a query to insert today’s date while inserting employee record.
INSERT INTO employee (emp_name, city, salary, joining_date)
VALUES ('Rahul', 'Mumbai', 50000, CURDATE());

-- Q60.	Write a query to delete all records from the table without dropping it.
delete from employee;

CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE employee2 (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50),
    salary INT,
    city VARCHAR(50),
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE project (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE emp_project (
    emp_id INT,
    project_id INT,
    PRIMARY KEY (emp_id, project_id),
    FOREIGN KEY (emp_id) REFERENCES employee2(emp_id),
    FOREIGN KEY (project_id) REFERENCES project(project_id)
);


INSERT INTO department VALUES
(101,'IT','Pune'),
(102,'HR','Mumbai'),
(103,'Finance','Delhi'),
(104,'Sales','Pune'),
(105,'Admin','Mumbai'),
(106,'Support','Delhi');

INSERT INTO employee2 (emp_name, salary, city, dept_id, manager_id) VALUES
('Amit',45000,'Pune',101,NULL),
('Riya',52000,'Mumbai',102,1),
('Rahul',30000,'Delhi',103,1),
('Neha',60000,'Pune',101,1),
('Karan',28000,'Mumbai',104,2),
('Sneha',75000,'Delhi',101,1),
('Vikas',40000,'Pune',104,4),
('Anita',35000,'Mumbai',102,2),
('Rohit',50000,'Delhi',103,3),
('Pooja',62000,'Pune',101,4),
('Arjun',27000,'Mumbai',NULL,2),
('Meena',33000,'Delhi',105,NULL);

INSERT INTO project VALUES
(201,'Payroll System',101),
(202,'HR Portal',102),
(203,'Sales Tracker',104),
(204,'Finance Audit',103),
(205,'Customer Support',106);

INSERT INTO emp_project VALUES
(1,201),
(4,201),
(6,201),
(2,202),
(8,202),
(5,203),
(7,203),
(3,204),
(9,204);

-- 🔹 Aggregate Functions (COUNT, SUM, AVG, MIN, MAX)
-- Q61. Write a query to count total employees.
SELECT COUNT(*) AS total_employees
FROM employee2;

-- Q62. Write a query to find total salary of all employees.
select sum(salary) as total_salary
from employee2;

-- Q63. Write a query to find average salary of employees.
select avg(salary) as average_salary
from employee2;

-- Q64. Write a query to find minimum salary.
select min(salary) as minimum_salary
from employee2;

-- Q65. Write a query to find maximum salary.
select max(salary) as maximum_salary
from employee2;

-- Q66. Write a query to count employees in each department.
select dept_id, count(*) as total_employee
from employee2
group by dept_id;

-- Q67. Write a query to find total salary department-wise.
select dept_id, sum(salary) as total_salary
from employee2
group by dept_id;

-- Q68. Write a query to find average salary city-wise.
select city, avg(salary) as average_salary
from employee2
group by city;

-- Q69. Write a query to find highest salary in each department.
select dept_id, max(salary) as Highest_salary
from employee2
group by dept_id;

-- Q70. Write a query to find lowest salary in each city.
select city, min(salary) as lowest_salary
from employee2
group by city;

-- GROUP BY
-- Q71. Write a query to display department id and number of employees in each department.
select dept_id, count(*) totel_employee from employee2
group by dept_id;

-- Q72. Write a query to display city and total employees from each city.
select city, count(*) as totel_employee from employee2
group by city;

-- Q73. Write a query to display department id and average salary.
select dept_id, avg(salary) averge_salary from employee2
group by dept_id;

-- Q74. Write a query to display city and maximum salary.
select city, max(salary) as maximum_salary from employee2
group by city;

-- Q75. Write a query to display department id and minimum salary.
select dept_id, min(salary) as minimum_salary from employee2
group by dept_id;

-- Q76. Write a query to display city and total salary.
select city, sum(salary) as total_salary from employee2
group by city;

-- Q77. Write a query to display department id where total employees are more than 3.
SELECT dept_id, COUNT(*) AS total_employee
FROM employee2
GROUP BY dept_id
HAVING COUNT(*) > 3;


-- Q78. Write a query to display departments having average salary above 40000.
SELECT dept_id, AVG(salary) AS average_salary
FROM employee2
GROUP BY dept_id
HAVING AVG(salary) > 40000;

-- HAVING (VERY IMPORTANT)
-- Q79. Write a query to find departments having more than 2 employees.
SELECT dept_id, count(emp_id) AS totel_employee
FROM employee2
GROUP BY dept_id
HAVING count(emp_id)  > 2;

-- Q80. Write a query to find cities having total salary greater than 1,00,000.
SELECT city, sum(salary) AS totel_salary
FROM employee2
GROUP BY city
HAVING sum(salary) > 100000;

-- Q81. Write a query to find departments whose average salary is greater than 35000.
SELECT dept_id, avg(salary) AS average_salary
FROM employee2
GROUP BY dept_id
HAVING avg(salary)  > 35000;

-- Q82. Write a query to display city-wise employee count only for cities having more than 1 employee.
SELECT city, count(emp_id) AS total_employee
FROM employee2
GROUP BY city
HAVING count(emp_id) >1;

-- Q83. Write a query to display department-wise max salary where max salary > 50000.
SELECT dept_id, max(salary) AS maximum_salary
FROM employee2
GROUP BY dept_id
HAVING max(salary)  > 50000;

-- 🔹 INNER JOIN
-- Q84. Write a query to display employee name and department name.
SELECT e.emp_name, d.dept_name
FROM employee2 AS e
INNER JOIN department AS d
ON e.dept_id = d.dept_id;

-- Q85. Write a query to display employee name, city, and department name.
SELECT e.emp_name,e.city, d.dept_name
FROM employee2 AS e
INNER JOIN department AS d
ON e.dept_id = d.dept_id;

-- Q86. Write a query to display all employees working in IT department.
SELECT e.emp_name, d.dept_name
FROM employee2 AS e
INNER JOIN department AS d
ON e.dept_id = d.dept_id
where dept_name='IT';

-- Q87. Write a query to display employee name and project name.
SELECT e.emp_name, m.project_name
FROM employee2 AS e
INNER JOIN project AS m
ON e.dept_id = m.dept_id;

-- Q88. Write a query to display employees whose department city is same as employee city.
SELECT e.emp_name, e.city, d.city
FROM employee2 AS e
INNER JOIN department AS d
ON e.dept_id = d.dept_id
where e.city= d.city;

--  LEFT JOIN
-- Q89. Write a query to display all employees and their departments (including employees without department).
SELECT e.emp_name, d.dept_name
FROM employee2 AS e
left join department AS d
ON e.dept_id = d.dept_id;

-- Q90. Write a query to find employees who are not assigned to any department.
SELECT e.emp_name, d.dept_name
FROM employee2 AS e
left join department AS d
ON e.dept_id = d.dept_id
where d.dept_name is null ;

-- Q91. Write a query to display all departments and employees working in them.
SELECT e.emp_name, d.dept_name
FROM department AS d
LEFT JOIN employee2 AS e
ON e.dept_id = d.dept_id;

-- RIGHT JOIN
-- Q92. Write a query to display all departments and employees (including departments without employees).
SELECT e.emp_name, d.dept_name
FROM employee2 AS e
right join  department AS d
ON e.dept_id = d.dept_id;

-- Q93. Write a query to find departments that have no employees.
SELECT e.emp_name, d.dept_name
FROM employee2 AS e
right join  department AS d
ON e.dept_id = d.dept_id
where e.emp_name is null;

-- FULL JOIN (Using UNION)
-- Q94. Write a query to display all employees and all departments (matched and unmatched).
SELECT e.emp_name, d.dept_name
FROM employee2 e
LEFT JOIN department d
ON e.dept_id = d.dept_id
UNION
SELECT e.emp_name, d.dept_name
FROM employee2 e
RIGHT JOIN department d
ON e.dept_id = d.dept_id;

-- Q95. Write a query to find employees without department and departments without employees.
SELECT e.emp_name, d.dept_name
FROM employee2 e
LEFT JOIN department d
ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL
UNION
SELECT e.emp_name, d.dept_name
FROM employee2 e
RIGHT JOIN department d
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;

--  JOIN with WHERE vs ON
-- Q96. Write a query to display employees from Pune using JOIN and WHERE.
SELECT e.emp_name, e.city, d.dept_name
FROM employee2 e
INNER JOIN department d
ON e.dept_id = d.dept_id
WHERE e.city = 'Pune';

-- Q97. Write a query to display employees from Pune using JOIN and ON condition.
SELECT e.emp_name, e.city, d.dept_name
FROM employee2 e
INNER JOIN department d
ON e.dept_id = d.dept_id
AND e.city = 'Pune';

-- Q98. Write a query to show difference between filtering in ON and WHERE.
-- Filter affects only the join, not the final rows.
SELECT e.emp_name, e.city, d.dept_name
FROM employee2 e
LEFT JOIN department d
ON e.dept_id = d.dept_id
AND e.city = 'Pune';
-- WHERE turns LEFT JOIN into INNER JOIN–like behavior
SELECT e.emp_name, e.city, d.dept_name
FROM employee2 e
LEFT JOIN department d
ON e.dept_id = d.dept_id
WHERE e.city = 'Pune';

-- Multiple Table JOIN
-- Q99. Write a query to display employee name, department name, and project name.
SELECT e.emp_name, d.dept_name, p.project_name
FROM employee2 e
INNER JOIN department d
ON e.dept_id = d.dept_id
INNER JOIN project p
ON d.dept_id = p.dept_id;

-- Q100. Write a query to display employees working on multiple projects.
SELECT e.emp_name, COUNT(p.project_id) AS project_count
FROM employee2 e
INNER JOIN project p
ON e.dept_id = p.dept_id
GROUP BY e.emp_name
HAVING COUNT(p.project_id) > 1;

-- Q101. Write a query to display department-wise project count.
SELECT d.dept_name, COUNT(p.project_id) AS total_projects
FROM department d
LEFT JOIN project p
ON d.dept_id = p.dept_id
GROUP BY d.dept_name;

-- SELF JOIN
-- Q102. Write a query to display employee name and their manager name.
SELECT e.emp_name AS employee_name,
       m.emp_name AS manager_name
FROM employee2 e
LEFT JOIN employee2 m
ON e.manager_id = m.emp_id;

-- Q103. Write a query to display employees who report to same manager.
SELECT m.emp_name AS manager_name,
       GROUP_CONCAT(e.emp_name) AS employees
FROM employee2 e
INNER JOIN employee2 m
ON e.manager_id = m.emp_id
GROUP BY m.emp_name
HAVING COUNT(e.emp_id) > 1;

-- Q104. Write a query to find senior-junior employee pairs.
SELECT m.emp_name AS senior_employee,
       e.emp_name AS junior_employee
FROM employee2 e
INNER JOIN employee2 m
ON e.manager_id = m.emp_id;

-- Non-Matching Records using JOIN
-- Q105. Write a query to find employees not assigned to any department.
select e.emp_name, d.dept_name
from employee2 as e
left join department as d
on e.dept_id = d.dept_id
where d.dept_name is null ;

-- Q106. Write a query to find departments with no employees.
select e.emp_name, d.dept_name
from employee2 as e
right join department as d
on e.dept_id = d.dept_id
where e.emp_name is null;

-- Q107. Write a query to find projects not assigned to any employee.
SELECT p.project_name
FROM project p
LEFT JOIN employee2 e
ON p.dept_id = e.dept_id
WHERE e.emp_id IS NULL;

-- Real Interview Logic Questions
-- Q108. Write a query to find department with highest number of employees.
SELECT d.dept_name, COUNT(e.emp_id) AS total_employees
FROM department d
INNER JOIN employee2 e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY total_employees DESC
LIMIT 1;

-- Q109. Write a query to find city having highest total salary.
SELECT e.city, SUM(e.salary) AS total_salary
FROM employee2 e
GROUP BY e.city
ORDER BY total_salary DESC
LIMIT 1;


-- Q110. Write a query to find department having lowest average salary.
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM department d
INNER JOIN employee2 e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY avg_salary ASC
LIMIT 1;

-- Q111. Write a query to display employees earning more than department average salary.
SELECT e.emp_name, e.salary, d.dept_name
FROM employee2 e
INNER JOIN department d
ON e.dept_id = d.dept_id
WHERE e.salary > (
    SELECT AVG(salary)
    FROM employee2
    WHERE dept_id = e.dept_id
);

-- Q112. Write a query to find duplicate department assignments.
SELECT dept_id, COUNT(*) AS employee_count
FROM employee2
GROUP BY dept_id
HAVING COUNT(*) > 1;

-- Advanced JOIN + GROUP BY
-- Q113. Write a query to display department name and total salary using JOIN.
select d.dept_name, sum(salary) as totel_salary
from department as d
inner join employee2 as e
on d.dept_id=e.dept_id
group by d.dept_name ;

-- Q114. Write a query to display department name and employee count.
select d.dept_name, count(e.emp_id) as totel_employee
from department as d
inner join employee2 as e
on d.dept_id=e.dept_id
group by d.dept_name ;

-- Q115. Write a query to display city-wise employee count using JOIN.
select d.city, count(e.emp_id) as totel_employee
from department as d
inner join employee2 as e
on d.dept_id=e.dept_id
group by d.city;

-- Q116. Write a query to display department name having more than 3 employees.
select d.dept_name, count(e.emp_id) as totel_employee
from department as d
inner join employee2 as e
on d.dept_id=e.dept_id
group by d.dept_name 
having count(e.emp_id) >3 ;

-- Tricky Interview Questions
-- Q117. Write a query to find employees whose salary is same as someone else.
SELECT salary, GROUP_CONCAT(emp_name) AS employees
FROM employee2
GROUP BY salary
HAVING COUNT(*) > 1;

-- Q118. Write a query to find employees working in same city as their department.
SELECT e.emp_name, e.city, d.dept_name, d.city AS dept_city
FROM employee2 e
INNER JOIN department d
ON e.dept_id = d.dept_id
WHERE e.city = d.city;

-- Q119. Write a query to display employees not working in HR department.
SELECT e.emp_name, e.city, d.dept_name
FROM employee2 e
INNER JOIN department d
ON e.dept_id = d.dept_id
WHERE  d.dept_name != 'HR';

-- Q120. Write a query to display departments where no employee earns more than 60000.
SELECT d.dept_name
FROM department d
LEFT JOIN employee2 e
ON d.dept_id = e.dept_id AND e.salary > 60000
WHERE e.emp_id IS NULL;

-- Case-Based JOIN Questions
-- Q121. Write a query to find department with maximum total salary.
SELECT d.dept_name, SUM(e.salary) AS total_salary
FROM department d
INNER JOIN employee2 e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY total_salary DESC
LIMIT 1;

-- Q122. Write a query to find city with minimum employee count.
SELECT e.city, COUNT(e.emp_id) AS employee_count
FROM employee2 e
GROUP BY e.city
ORDER BY employee_count ASC
LIMIT 1;

-- Q123. Write a query to display top 2 departments by employee count.
SELECT d.dept_name, COUNT(e.emp_id) AS employee_count
FROM department d
INNER JOIN employee2 e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY employee_count DESC
LIMIT 2;

-- Q124. Write a query to display employees belonging to top-paying department.
SELECT d.dept_id
FROM department d
INNER JOIN employee2 e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id
ORDER BY SUM(e.salary) DESC
LIMIT 1;

--  Wrap-Up (Interview Favorites)
-- Q125. Write a query to display department-wise highest salary employee.
SELECT e.emp_name, e.salary, d.dept_name
FROM employee2 e
INNER JOIN department d
ON e.dept_id = d.dept_id
WHERE (d.dept_id, e.salary) IN (
    SELECT dept_id, MAX(salary)
    FROM employee2
    GROUP BY dept_id
);

-- Q126. Write a query to display department-wise lowest salary employee.
SELECT e.emp_name, e.salary, d.dept_name
FROM employee2 e
INNER JOIN department d
ON e.dept_id = d.dept_id
WHERE (d.dept_id, e.salary) IN (
    SELECT dept_id, MIN(salary)
    FROM employee2
    GROUP BY dept_id
);

-- Q127. Write a query to find employees working in multiple departments.
SELECT e.emp_name, COUNT(DISTINCT e.dept_id) AS dept_count
FROM employee2 e
GROUP BY e.emp_name
HAVING COUNT(DISTINCT e.dept_id) > 1;

-- Q128. Write a query to find departments having only one employee.
SELECT d.dept_name, COUNT(e.emp_id) AS employee_count
FROM department d
LEFT JOIN employee2 e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name
HAVING COUNT(e.emp_id) = 1;

-- Q129. Write a query to find cities having employees from more than one department.
SELECT e.city, COUNT(DISTINCT e.dept_id) AS dept_count
FROM employee2 e
GROUP BY e.city
HAVING COUNT(DISTINCT e.dept_id) > 1;

-- Q130. Write a query to display employee count, total salary, and average salary department-wise.
SELECT d.dept_name,
       COUNT(e.emp_id) AS employee_count,
       SUM(e.salary) AS total_salary,
       AVG(e.salary) AS average_salary
FROM department d
LEFT JOIN employee2 e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Subqueries (Single-Row)
-- Q131. Find employees whose salary is greater than the average salary.
SELECT emp_name, salary FROM employee2
WHERE salary > ( SELECT AVG(salary) FROM employee2);

-- Q132. Find employee(s) earning the maximum salary.
SELECT emp_name, salary FROM employee2
WHERE salary = ( SELECT MAX(salary) FROM employee2);

-- Q133. Find employee(s) earning the minimum salary.
SELECT emp_name, salary FROM employee2
WHERE salary = ( SELECT min(salary) FROM employee2);

-- Q134. Find employees working in the department named ‘IT’.
SELECT e.emp_name, d.dept_name 
FROM employee2 as e
inner join department as d
on e.dept_id=d.dept_id
WHERE dept_name ='IT';

-- or
SELECT emp_name
FROM employee2
WHERE dept_id = (
    SELECT dept_id
    FROM department
    WHERE dept_name = 'IT'
);

-- Q135. Find employees whose salary is equal to the highest salary in Pune.
SELECT emp_name, salary FROM employee2
WHERE salary = ( SELECT max(salary) FROM employee2 where city='Pune');

-- Subqueries (Multi-Row)
-- Q136. Find employees whose salary is greater than all salaries of HR department.
SELECT emp_name, salary
FROM employee2
WHERE salary > ALL (
    SELECT e.salary
    FROM employee2 e
    INNER JOIN department d
    ON e.dept_id = d.dept_id
    WHERE d.dept_name = 'HR'
);

-- Q137. Find employees whose salary is less than any salary in Finance department.
SELECT emp_name, salary
FROM employee2
WHERE salary < any (
    SELECT e.salary
    FROM employee2 e
    INNER JOIN department d
    ON e.dept_id = d.dept_id
    WHERE d.dept_name = 'Finance'
);

-- Q138. Find employees working in departments located in Mumbai or Delhi.
SELECT emp_name
FROM employee2
WHERE dept_id IN (
    SELECT dept_id
    FROM department
    WHERE city IN ('Mumbai', 'Delhi')
);

-- Q139. Find employees whose department has more than 3 employees.
SELECT emp_name
FROM employee2
WHERE dept_id IN (
    SELECT dept_id
    FROM employee2
    GROUP BY dept_id
    HAVING COUNT(emp_id) > 3
);

-- Q140. Find employees whose salary is in the top 3 distinct salaries.
SELECT emp_name, salary
FROM employee2
WHERE salary IN (
    SELECT DISTINCT salary
    FROM employee2
    ORDER BY salary DESC
    LIMIT 3
);

-- Correlated Subqueries (Very Important)
-- Q141. Find employees earning more than their department’s average salary.
SELECT emp_name, salary
FROM employee2 e
WHERE salary > (
    SELECT AVG(salary)
    FROM employee2
    WHERE dept_id = e.dept_id
);

-- Q142. Find the highest paid employee in each department.
SELECT emp_name, salary
FROM employee2 e
WHERE salary = (
    SELECT max(salary)
    FROM employee2
    WHERE dept_id = e.dept_id
);

-- Q143. Find the lowest paid employee in each city.
SELECT emp_name, salary, city
FROM employee2 e
WHERE salary = (
    SELECT MIN(salary)
    FROM employee2
    WHERE city = e.city
);

-- Q144. Find employees whose salary is greater than their manager’s salary.
SELECT emp_name, salary
FROM employee2 e
WHERE salary > (
    SELECT salary
    FROM employee2 m
    WHERE m.emp_id = e.manager_id
);

-- Q145. Find employees who earn the maximum salary in their department.
SELECT emp_name, salary, dept_id
FROM employee2 e
WHERE salary = (
    SELECT MAX(salary)
    FROM employee2
    WHERE dept_id = e.dept_id
);

-- EXISTS / NOT EXISTS
-- Q146. Find employees who are assigned to at least one project.
SELECT e.emp_name, e.emp_id
FROM employee2 e
WHERE EXISTS (
    SELECT 1
    FROM emp_project ep
    WHERE ep.emp_id = e.emp_id
);

-- Q147. Find employees who are not assigned to any project.
SELECT e.emp_name, e.emp_id
FROM employee2 e
WHERE NOT EXISTS (
    SELECT 1
    FROM emp_project ep
    WHERE ep.emp_id = e.emp_id
);

-- Q148. Find departments that have employees.
SELECT d.dept_name, d.dept_id
FROM department d
WHERE EXISTS (
    SELECT 1
    FROM employee2 e
    WHERE e.dept_id = d.dept_id
);

-- Q149. Find departments that do not have any employees.
SELECT d.dept_name, d.dept_id
FROM department d
WHERE NOT EXISTS (
    SELECT 1
    FROM employee2 e
    WHERE e.dept_id = d.dept_id
);

-- Q150. Find projects that have no employees assigned.
SELECT p.project_name, p.project_id
FROM project p
WHERE NOT EXISTS (
    SELECT 1
    FROM emp_project ep
    WHERE ep.project_id = p.project_id
);

-- Nth Highest Salary (Classic Interview)
-- Q151. Find the 2nd highest salary.
select emp_name , salary from employee2
order by salary desc
limit 1 offset 1;
-- Q152. Find the 3rd highest salary without LIMIT.
SELECT MAX(salary) AS third_highest_salary
FROM employee2
WHERE salary < (
    SELECT MAX(salary) 
    FROM employee2
    WHERE salary < (
        SELECT MAX(salary) 
        FROM employee2
    )
);

-- Q153. Find the Nth highest salary (generic logic).
SELECT MAX(salary) AS nth_highest_salary
FROM employee2
WHERE salary < (
    SELECT MAX(salary) 
    FROM employee2
    WHERE salary < (
        SELECT MAX(salary)
        FROM employee2
        -- repeat N-1 times for Nth highest
    )
);

-- Q154. Find the highest salary department-wise.
SELECT e.emp_name, e.salary, d.dept_name
FROM employee2 e
JOIN department d ON e.dept_id = d.dept_id
WHERE e.salary = (
    SELECT MAX(salary)
    FROM employee2
    WHERE dept_id = e.dept_id
);

-- Q155. Find the 2nd highest salary in each department.
SELECT e1.emp_name, e1.salary, d.dept_name
FROM employee2 e1
JOIN department d ON e1.dept_id = d.dept_id
WHERE e1.salary = (
    SELECT MAX(e2.salary)
    FROM employee2 e2
    WHERE e2.dept_id = e1.dept_id
      AND e2.salary < (
          SELECT MAX(salary)
          FROM employee2
          WHERE dept_id = e1.dept_id
      )
);

-- Duplicate Records (Find & Delete)
-- Q156. Find employees having same salary.
SELECT emp_name, salary
FROM employee2
WHERE salary IN (
    SELECT salary
    FROM employee2
    GROUP BY salary
    HAVING COUNT(*) > 1
);

-- Q157. Find duplicate employees based on name + city.
SELECT emp_name, city, COUNT(*) AS duplicate_count
FROM employee2
GROUP BY emp_name, city
HAVING COUNT(*) > 1;

-- Q158. Delete duplicate employee records keeping one record.
DELETE e1
FROM employee2 e1
INNER JOIN employee2 e2
ON e1.emp_name = e2.emp_name
AND e1.city = e2.city
AND e1.emp_id > e2.emp_id;

-- Q159. Find departments assigned multiple times to same employee
SELECT emp_id, dept_id, COUNT(*) AS duplicate_count
FROM employee2
GROUP BY emp_id, dept_id
HAVING COUNT(*) > 1;

-- Q160. Remove duplicate rows from emp_project.
DELETE ep1
FROM emp_project ep1
INNER JOIN emp_project ep2
ON ep1.emp_id = ep2.emp_id
AND ep1.project_id = ep2.project_id
AND ep1.rowid > ep2.rowid;  -- or emp_project_id if auto-increment

-- Window Functions – ROW_NUMBER
-- Q161. Assign row numbers to employees based on salary descending.
SELECT emp_name, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS rn
FROM employee2;

-- Q162. Assign row numbers department-wise based on salary.
SELECT emp_name, dept_id, salary,
       ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn
FROM employee2;

-- Q163. Find the top 1 employee per department using ROW_NUMBER().
SELECT emp_name, dept_id, salary
FROM (
    SELECT emp_name, dept_id, salary,
           ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn
    FROM employee2
) AS t
WHERE rn = 1;

-- Q164. Delete duplicate employees using ROW_NUMBER().
WITH cte AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY emp_name, city ORDER BY emp_id) AS rn
    FROM employee2
)
DELETE FROM employee2
WHERE emp_id IN (
    SELECT emp_id
    FROM cte
    WHERE rn > 1
);

-- Q165. Fetch the latest joined employee (assume emp_id as order).
SELECT emp_name, emp_id, salary
FROM employee2
ORDER BY emp_id DESC
LIMIT 1;

-- RANK & DENSE_RANK (Very High Frequency)
-- Q166. Rank employees based on salary.
SELECT emp_name, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employee2;

-- Q167. Rank employees within each department.
SELECT emp_name, dept_id, salary,
       RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS dept_rank
FROM employee2;

-- Q168. Find employees having same rank in salary.
SELECT emp_name, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employee2
WHERE salary IN (
    SELECT salary
    FROM employee2
    GROUP BY salary
    HAVING COUNT(*) > 1
);

-- Q169. Find the 2nd highest salary using RANK().
SELECT emp_name, salary
FROM (
    SELECT emp_name, salary,
           RANK() OVER (ORDER BY salary DESC) AS rnk
    FROM employee2
) AS t
WHERE rnk = 2;

-- Q170. Find the 2nd highest salary using DENSE_RANK().
SELECT emp_name, salary
FROM (
    SELECT emp_name, salary,
           DENSE_RANK() OVER (ORDER BY salary DESC) AS drnk
    FROM employee2
) AS t
WHERE drnk = 2;

-- PARTITION BY (Product Company Favorite)
-- Q171. Display employee salary along with department-wise average salary.
SELECT emp_name, dept_id, salary,
       AVG(salary) OVER (PARTITION BY dept_id) AS dept_avg_salary
FROM employee2;

-- Q172. Display employee salary and department max salary.
SELECT emp_name, dept_id, salary,
       MAX(salary) OVER (PARTITION BY dept_id) AS dept_max_salary
FROM employee2;

-- Q173. Display employees whose salary is greater than department average using window function.
SELECT emp_name, dept_id, salary
FROM (
    SELECT emp_name, dept_id, salary,
           AVG(salary) OVER (PARTITION BY dept_id) AS dept_avg_salary
    FROM employee2
) AS t
WHERE salary > dept_avg_salary;

-- Q174. Find top 2 salaries per department.
SELECT emp_name, dept_id, salary
FROM (
    SELECT emp_name, dept_id, salary,
           ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn
    FROM employee2
) AS t
WHERE rn <= 2;

-- Q175. Find lowest salary per city using window function.
SELECT emp_name, city, salary,
       MIN(salary) OVER (PARTITION BY city) AS min_salary_city
FROM employee2;

-- Advanced Logic + Optimization
-- Q176. Find employees earning more than company average but less than department max.
SELECT emp_name, dept_id, salary
FROM (
    SELECT emp_name, dept_id, salary,
           AVG(salary) OVER () AS company_avg,
           MAX(salary) OVER (PARTITION BY dept_id) AS dept_max
    FROM employee2
) AS t
WHERE salary > company_avg
  AND salary < dept_max;

-- Q177. Find department where salary variance is highest.
SELECT dept_id, 
       MAX(salary) - MIN(salary) AS salary_variance
FROM employee2
GROUP BY dept_id
ORDER BY salary_variance DESC
LIMIT 1;

-- Q178. Find city where salary growth opportunity is highest (max − min).
SELECT city,
       MAX(salary) - MIN(salary) AS growth_opportunity
FROM employee2
GROUP BY city
ORDER BY growth_opportunity DESC
LIMIT 1;

-- Q179. Find employees who are top earners but not managers.
SELECT emp_name, salary
FROM employee2
WHERE salary = (SELECT MAX(salary) FROM employee2)
  AND emp_id NOT IN (SELECT DISTINCT manager_id FROM employee2 WHERE manager_id IS NOT NULL);

-- Q180. Find employees who report to managers earning less than them.
SELECT e.emp_name AS employee, e.salary AS emp_salary,
       m.emp_name AS manager, m.salary AS mgr_salary
FROM employee2 e
JOIN employee2 m
ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;

-- Case-Based (Real Interview)
-- Q181. Find department contributing maximum salary cost.
SELECT d.dept_name, SUM(e.salary) AS total_salary
FROM department d
JOIN employee2 e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY total_salary DESC
LIMIT 1;

-- Q182. Find employees belonging to top 10% salary bracket.
SELECT emp_name, salary
FROM (
    SELECT emp_name, salary,
           NTILE(10) OVER (ORDER BY salary DESC) AS percentile_rank
    FROM employee2
) AS t
WHERE percentile_rank = 1;

-- Q183. Find departments where all employees earn more than 30,000.
SELECT dept_name
FROM department d
JOIN employee2 e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
HAVING MIN(e.salary) > 30000;

-- Q184. Find employees who work in same department as their manager.
SELECT e.emp_name AS employee, m.emp_name AS manager, e.dept_id
FROM employee2 e
JOIN employee2 m ON e.manager_id = m.emp_id
WHERE e.dept_id = m.dept_id;

-- Q185. Find departments where employee count is increasing risk-wise (high avg salary).
SELECT dept_name, COUNT(emp_id) AS emp_count, AVG(salary) AS avg_salary
FROM employee2 e
JOIN department d ON e.dept_id = d.dept_id
GROUP BY dept_name
ORDER BY avg_salary DESC;

--  Wrap-Up (Product Company Level)
-- Q186. Find department-wise salary distribution rank.
SELECT emp_name, dept_id, salary,
       RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS dept_salary_rank
FROM employee2;

-- Q188. Find employee with maximum projects assigned.
SELECT e.emp_name, COUNT(ep.project_id) AS project_count
FROM employee2 e
JOIN emp_project ep ON e.emp_id = ep.emp_id
GROUP BY e.emp_name
ORDER BY project_count DESC
LIMIT 1;

-- Q189. Find departments having employees in more than 2 cities.
SELECT dept_id, COUNT(DISTINCT city) AS city_count
FROM employee2
GROUP BY dept_id
HAVING COUNT(DISTINCT city) > 2;

-- Q190. Find employees who are top earners across entire company.
SELECT emp_name, salary
FROM employee2
WHERE salary = (SELECT MAX(salary) FROM employee2);

-- Stored Procedures
-- Q191. Create a stored procedure to increase salary by 10% for a given department.
CALL IncreaseSalaryByDept(105); -- 2 = dept_id

-- Q192. Create a procedure to fetch employees with salary greater than a given amount.
CALL GetHighSalaryEmployees(50000);

-- Q193. Create a procedure to delete employees from a specific city.
CALL DeleteEmployeesByCity('Pune');

-- Q194. Procedure to count employees department-wise.
CALL CountEmployeesByDept();

-- Q195. Procedure to display employee details by project id.
CALL GetEmployeesByProject(101);

--  User Defined Functions (UDF)
-- Q196. Create a function to calculate annual salary from monthly salary.
SELECT emp_name, AnnualSalary(salary) AS annual_salary
FROM employee2;

-- Q197. Function to return department name based on dept_id.
SELECT emp_name, GetDeptName(dept_id) AS department
FROM employee2;

-- Q198. Function to check if employee is manager (return TRUE/FALSE).
SELECT emp_name, IsManager(emp_id) AS is_manager
FROM employee2;

-- Q199. Function to return total projects assigned to an employee.
SELECT emp_name, TotalProjects(emp_id) AS project_count
FROM employee2;

-- Q200. Function to calculate bonus as 5% of salary.
SELECT emp_name, salary, CalculateBonus(salary) AS bonus
FROM employee2;

-- Triggers (BEFORE / AFTER)
-- Q201. BEFORE INSERT trigger to check salary > 0.
DELIMITER $$

CREATE TRIGGER before_employee_insert
BEFORE INSERT ON employee2
FOR EACH ROW
BEGIN
    IF NEW.salary <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary must be greater than 0';
    END IF;
END$$

DELIMITER ;



-- Q202. AFTER INSERT trigger to log new employee into audit table.
CREATE TABLE IF NOT EXISTS employee_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    emp_name VARCHAR(50),
    action_time DATETIME
);

DELIMITER $$

CREATE TRIGGER after_employee_insert
AFTER INSERT ON employee2
FOR EACH ROW
BEGIN
    INSERT INTO employee_audit(emp_id, emp_name, action_time)
    VALUES (NEW.emp_id, NEW.emp_name, NOW());
END$$

DELIMITER ;

-- Q203. BEFORE UPDATE trigger to prevent salary decrease.
DELIMITER $$

CREATE TRIGGER before_salary_update
BEFORE UPDATE ON employee2
FOR EACH ROW
BEGIN
    IF NEW.salary < OLD.salary THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary cannot be decreased!';
    END IF;
END$$

DELIMITER ;

-- Q204. AFTER DELETE trigger to remove employee from project table.
DELIMITER $$

CREATE TRIGGER after_employee_delete
AFTER DELETE ON employee2
FOR EACH ROW
BEGIN
    DELETE FROM emp_project
    WHERE emp_id = OLD.emp_id;
END$$

DELIMITER ;

-- Q205. BEFORE INSERT trigger to auto-fill employee city based on department.
DELIMITER $$

CREATE TRIGGER before_employee_city_insert
BEFORE INSERT ON employee2
FOR EACH ROW
BEGIN
    DECLARE deptCity VARCHAR(50);
    SELECT city INTO deptCity
    FROM department
    WHERE dept_id = NEW.dept_id;
    SET NEW.city = deptCity;
END$$

DELIMITER ;

-- Views
-- Q206. Create a view to display employee name, department, and salary.
create view emp as SELECT e.emp_name, d.dept_name, e.salary
from employee2 as e
inner join department as d
on e.dept_id=d.dept_id;

select * from emp;

-- Q207. View to show top 5 highest salaries.
create view top_salary as
select emp_name, salary from employee2
order by salary desc
limit 5;

select * from top_salary;

-- Q208. View to display employee count per city.
CREATE VIEW vw_employee_count_city AS
SELECT city, COUNT(emp_id) AS employee_count
FROM employee2
GROUP BY city;


-- Q209. View to display employees without any project assigned.
CREATE VIEW vw_employees_no_project AS
SELECT e.emp_id, e.emp_name
FROM employee2 e
LEFT JOIN emp_project ep
ON e.emp_id = ep.emp_id
WHERE ep.emp_id IS NULL;

-- Q210. View for department-wise average salary.
CREATE VIEW vw_dept_avg_salary AS
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM employee2 e
INNER JOIN department d
ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- Indexes
-- Q211. Create an index on employee salary.
CREATE INDEX idx_employee_salary
ON employee2(salary);

-- Q212. Create a composite index on department(city, dept_name).
create index idx_dept
on department(city, dept_name);

SHOW INDEX FROM emp_project;

-- Q213. Drop an existing index on emp_project.emp_id.
DROP INDEX idx_employee_salary ON employee2;

-- Q214. Explain why index improves employee salary search.
-- answer:- An index improves search performance by allowing MySQL to locate rows faster without scanning the entire table.

-- Q215. Create an index to optimize JOIN between employee2 and department.
CREATE INDEX idx_employee_dept
ON employee2(dept_id);

CREATE INDEX idx_department_dept
ON department(dept_id);

-- DELETE vs TRUNCATE vs DROP (Query-based)
-- Q216. Delete all employees from Nagpur.
DELETE FROM employee2
WHERE city = 'Nagpur'
AND emp_id IS NOT NULL;

-- Q217. Truncate emp_project table.
TRUNCATE TABLE emp_project;

-- Q218. Drop project table.
DROP TABLE project;

-- Q219. Difference: Delete vs Truncate (write queries showing effect).
DELETE FROM employee2
WHERE dept_id = 101;

TRUNCATE TABLE employee2;

-- Q220. Drop and recreate department table safely.
CREATE TABLE department_backup AS
SELECT * FROM department;

DROP TABLE department;

-- Data Cleaning Queries
-- Q221. Update all NULL emails to 'unknown@gmail.com'.
SET SQL_SAFE_UPDATES = 0;

UPDATE employee2
SET email = 'unknown@gmail.com'
WHERE email IS NULL;

-- Q222. Remove duplicate employee records keeping latest emp_id.

DELETE e1
FROM employee2 e1
JOIN employee2 e2
ON e1.emp_name = e2.emp_name
AND e1.city = e2.city
AND e1.emp_id < e2.emp_id;

-- Q223. Standardize city names (e.g., 'mumbai' → 'Mumbai').
UPDATE employee2
SET city = CONCAT(
    UPPER(LEFT(city, 1)),
    LOWER(SUBSTRING(city, 2))
);

-- Q224. Convert negative salary values to 0.
UPDATE employee2
SET salary = 0
WHERE salary < 0;

-- Q225. Replace empty department IDs with 101 (default).
UPDATE employee2
SET dept_id = 101
WHERE dept_id IS NULL
   OR dept_id = '';

-- Safe Update Mode Handling
-- Q226. Update salary for dept_id=101 without safe update error.
UPDATE employee2
SET salary = salary + 5000
WHERE dept_id = 101
AND emp_id IS NOT NULL;

-- Q227. Delete employees from Pune without safe update error.
DELETE FROM employee2
WHERE city = 'Pune'
AND emp_id IS NOT NULL;

-- Q228. Explain SQL_SAFE_UPDATES=0 usage in queries (write sample).
SET SQL_SAFE_UPDATES = 0;

UPDATE employee
SET email = 'unknown@gmail.com'
WHERE email IS NULL;

SET SQL_SAFE_UPDATES = 1;

-- Q229. Update multiple rows conditionally in safe mode.
UPDATE employee2
SET salary = salary * 1.10
WHERE salary < 30000
AND emp_id IS NOT NULL;

-- Q230. Delete duplicate records safely using key column.
DELETE e1
FROM employee2 e1
INNER JOIN employee2 e2
ON e1.emp_name = e2.emp_name
AND e1.city = e2.city
AND e1.emp_id > e2.emp_id;

-- Case-Based Scenarios
-- Q231. Find employees earning above department average but below city average.
SELECT e.emp_name, e.salary
FROM employee2 e
WHERE e.salary > (
    SELECT AVG(salary)
    FROM employee2
    WHERE dept_id = e.dept_id
)
AND e.salary < (
    SELECT AVG(salary)
    FROM employee2
    WHERE city = e.city
);

-- Q232. Find employees who are top 2 in their department salary.
SELECT emp_name, dept_id, salary
FROM (
    SELECT emp_name, dept_id, salary,
           DENSE_RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rnk
    FROM employee2
) t
WHERE rnk <= 2;

-- Q233. Find department with highest salary expense.
SELECT d.dept_name, SUM(e.salary) AS total_salary
FROM department d
JOIN employee2 e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY total_salary DESC
LIMIT 1;

-- Q234. Find city where average salary > 40000.
SELECT city, AVG(salary) AS avg_salary
FROM employee2
GROUP BY city
HAVING AVG(salary) > 40000;

-- Q235. Find employees whose name starts with ‘A’ and salary > 30000.
SELECT emp_name, salary
FROM employee2
WHERE emp_name LIKE 'A%'
AND salary > 30000;


-- Real Business Problems
-- Q236. Find employees working on more than 2 projects.
SELECT e.emp_name, COUNT(ep.project_id) AS project_count
FROM employee2 e
JOIN emp_project ep ON e.emp_id = ep.emp_id
GROUP BY e.emp_name
HAVING COUNT(ep.project_id) > 2;

-- Q237. Find projects with no employees assigned.
SELECT p.project_id
FROM project p
LEFT JOIN emp_project ep ON p.project_id = ep.project_id
WHERE ep.emp_id IS NULL;

-- Q238. Display department-wise salary distribution.
SELECT d.dept_name,
       MIN(e.salary) AS min_salary,
       MAX(e.salary) AS max_salary,
       AVG(e.salary) AS avg_salary
FROM department d
JOIN employee2 e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Q239. Find managers whose all subordinates earn < 40000.
SELECT m.emp_name AS manager_name
FROM employee2 m
WHERE NOT EXISTS (
    SELECT 1
    FROM employee2 e
    WHERE e.manager_id = m.emp_id
    AND e.salary >= 40000
);

-- Q240. Find employees eligible for promotion (salary < dept avg).
SELECT e.emp_name, e.salary
FROM employee2 e
WHERE e.salary < (
    SELECT AVG(salary)
    FROM employee2
    WHERE dept_id = e.dept_id
);

-- Advanced/Expert
-- Q241. Find employees who are not managers but earning more than manager.
SELECT e.emp_name, e.salary, m.emp_name AS manager_name, m.salary AS manager_salary
FROM employee2 e
JOIN employee2 m
ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;

-- Q242. Find departments where average project count per employee > 2.
SELECT d.dept_name
FROM department d
JOIN employee2 e ON d.dept_id = e.dept_id
JOIN emp_project ep ON e.emp_id = ep.emp_id
GROUP BY d.dept_name
HAVING COUNT(ep.project_id) / COUNT(DISTINCT e.emp_id) > 2;

-- Q243. Find employees whose salary is closest to top 10% of their department.
SELECT emp_name, dept_id, salary
FROM (
    SELECT emp_name, dept_id, salary,
           PERCENT_RANK() OVER (PARTITION BY dept_id ORDER BY salary) AS pr
    FROM employee2
) t
WHERE pr >= 0.90;

-- Q244. Find employees who changed department more than once (simulate using audit).
SELECT emp_id, COUNT(*) AS change_count
FROM emp_audit
GROUP BY emp_id
HAVING COUNT(*) > 1;

-- Q245. Find city-wise highest salary per project.
SELECT e.city, p.project_name, MAX(e.salary) AS max_salary
FROM employee2 e
JOIN emp_project ep ON e.emp_id = ep.emp_id
JOIN project p ON ep.project_id = p.project_id
GROUP BY e.city, p.project_name;

-- Wrap-Up / Speed Practice
-- Q246. Display top 3 highest paid employees per city.
SELECT emp_name, city, salary
FROM (
    SELECT emp_name, city, salary,
           DENSE_RANK() OVER (PARTITION BY city ORDER BY salary DESC) AS rnk
    FROM employee2
) t
WHERE rnk <= 3;

-- Q247. Display department-wise count of employees earning > 40000.
SELECT d.dept_name, COUNT(e.emp_id) AS high_earners
FROM department d
JOIN employee2 e ON d.dept_id = e.dept_id
WHERE e.salary > 40000
GROUP BY d.dept_name;

-- Q248. Display employees working in multiple departments.
SELECT emp_id, COUNT(DISTINCT dept_id) AS dept_count
FROM emp_audit
GROUP BY emp_id
HAVING COUNT(DISTINCT dept_id) > 1;

-- Q249. Display employee + department + project for all assignments.
SELECT e.emp_name, d.dept_name, p.project_name
FROM employee2 e
JOIN department d ON e.dept_id = d.dept_id
LEFT JOIN emp_project ep ON e.emp_id = ep.emp_id
LEFT JOIN project p ON ep.project_id = p.project_id;

-- Q250. Display salary percentile rank of employees using window functions.
SELECT emp_name, salary,
       PERCENT_RANK() OVER (ORDER BY salary) AS salary_percentile
FROM employee2;











