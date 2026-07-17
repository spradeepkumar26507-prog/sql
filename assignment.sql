-- ===========================================
-- SQL Assignment
-- Student Name: Pradeep Kumar
-- ===========================================

-- Create Database
CREATE DATABASE Company;

-- Use Database
USE Company;

-- Create Employees Table
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary INT,
    city VARCHAR(30)
);

-- Insert Employee Records
INSERT INTO Employees VALUES
(1,'Alice','HR',50000,'Chennai'),
(2,'Bob','IT',65000,'Bangalore'),
(3,'Charlie','Finance',70000,'Mumbai'),
(4,'David','IT',80000,'Hyderabad'),
(5,'Eva','HR',55000,'Chennai');

-- Create Departments Table
CREATE TABLE Departments (
    department VARCHAR(30),
    manager VARCHAR(30)
);

-- Insert Department Records
INSERT INTO Departments VALUES
('HR','John'),
('IT','Sarah'),
('Finance','James');

-- ===========================================
-- SQL Queries
-- ===========================================

-- Query 1
SELECT * FROM Employees;

-- Query 2
SELECT emp_name, salary
FROM Employees;

-- Query 3
SELECT *
FROM Employees
WHERE salary > 60000;

-- Query 4
SELECT *
FROM Employees
ORDER BY salary DESC;

-- Query 5
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- Query 6
SELECT SUM(salary) AS TotalSalary
FROM Employees;

-- Query 7
SELECT AVG(salary) AS AverageSalary
FROM Employees;

-- Query 8
SELECT department,
AVG(salary) AS AverageSalary
FROM Employees
GROUP BY department;

-- Query 9
SELECT department,
AVG(salary) AS AverageSalary
FROM Employees
GROUP BY department
HAVING AVG(salary) > 60000;

-- Query 10
SELECT
e.emp_name,
e.department,
d.manager
FROM Employees e
INNER JOIN Departments d
ON e.department = d.department;

-- Query 11
SELECT
e.emp_name,
e.department,
d.manager
FROM Employees e
LEFT JOIN Departments d
ON e.department = d.department;

-- Query 12
SELECT *
FROM Employees
WHERE salary >
(
SELECT AVG(salary)
FROM Employees
);

-- Query 13
SELECT
emp_name,
salary,
CASE
WHEN salary >= 75000 THEN 'High'
WHEN salary >= 60000 THEN 'Medium'
ELSE 'Low'
END AS SalaryLevel
FROM Employees;