CREATE DATABASE day1; -- creating database naming day1
USE day1; -- using database by command USE

-- creating a table named employees using CREATE COMMAND with records empid,empname,deptid,salary,hiredate
CREATE TABLE Employees(EmpID INT,Empname VARCHAR(20),DeptID INT,salary INT,Hiredate DATE);

-- inserting values into the employees table using INSERT COMMAND
INSERT INTO Employees VALUES
(101,'John',1,50000,'2018-02-12'),
(102,'Alice',2,60000,'2019-07-10'),
(103,'Bob',1,55000,'2020-05-05'),
(104,'Carol',3,45000,'2017-09-20');

-- another table creating using create command named department and the records are deptid , deptname
CREATE TABLE department(DeptID INT,Deptname VARCHAR(20));

-- values inesrting into department using INSERT command
INSERT INTO department VALUES(1,'HR'),(2,'IT'),(3,'sales');

-- displaying all the records from the department table
SELECT * FROM department;

-- [1]SELECT command used to display all the records from employees table , * means all 
SELECT * FROM Employees;

-- [2] display only empname and salary from employees
SELECT Empname,salary FROM Employees;

-- [3] finding all the employees who belong to IT department
SELECT E.* FROM Employees E JOIN department D ON E.deptID = D.DeptID WHERE D.Deptname='IT';

-- [4] list employees whose salary is greater than 50000
SELECT salary FROM Employees WHERE salary > 50000;

-- [5] find employees hired before 2020-01-01
SELECT * FROM Employees WHERE Hiredate < '2020-05-05';

-- [6] display employees in desc order by salary
SELECT salary FROM employees ORDER BY salary DESC;

-- [7] count total number of employees
SELECT count(*) AS TotalEmployees FROM employees;

-- [8] find the average salary of all employees
SELECT AVG(salary) FROM employees;

-- [9] finding max salary in each department
SELECT DeptID, MAX(salary) AS maxsalary FROM employees GROUP BY DeptID;

-- [10] find departments having more than 1 employee
SELECT DeptID, COUNT(*) AS EmployeeCount FROM Employees GROUP BY DeptID HAVING COUNT(*) > 1;