create database bank;
use bank;
create table customer(CustomerID int, CustomerName varchar(50), Gender varchar(10), Age int, PhoneNumber varchar(15), Email varchar(50), City varchar(20), AccountType varchar(20), Balance decimal(12,2), JoinDate date);
insert into customer values
(101, 'Arun Kumar', 'Male', 25, '9876543210', 'arun@gmail.com', 'Chennai', 'Savings', 25000.00, '2023-01-15'),
(102, 'Priya S', 'Female', 28, '9876543211', 'priya@gmail.com', 'Coimbatore', 'Current', 50000.00, '2023-02-10'),
(103, 'Karthik R', 'Male', 30, '9876543212', 'karthik@gmail.com', 'Madurai', 'Savings', 75000.00, '2023-03-05'),
(104, 'Divya P', 'Female', 26, '9876543213', 'divya@gmail.com', 'Salem', 'Savings', 30000.00, '2023-04-12'),
(105, 'Vignesh M', 'Male', 35, '9876543214', 'vignesh@gmail.com', 'Trichy', 'Current', 120000.00, '2023-05-08'),
(106, 'Anitha K', 'Female', 29, '9876543215', 'anitha@gmail.com', 'Chennai', 'Savings', 45000.00, '2023-06-20'),
(107, 'Suresh B', 'Male', 40, '9876543216', 'suresh@gmail.com', 'Erode', 'Current', 98000.00, '2023-07-11'),
(108, 'Meena R', 'Female', 24, '9876543217', 'meena@gmail.com', 'Vellore', 'Savings', 22000.00, '2023-08-16'),
(109, 'Rahul T', 'Male', 31, '9876543218', 'rahul@gmail.com', 'Tirunelveli', 'Current', 67000.00, '2023-09-02'),
(110, 'Lakshmi N', 'Female', 27, '9876543219', 'lakshmi@gmail.com', 'Chennai', 'Savings', 41000.00, '2023-10-18'),
(111, 'Manoj K', 'Male', 33, '9876543220', 'manoj@gmail.com', 'Madurai', 'Current', 89000.00, '2023-11-05'),
(112, 'Keerthana S', 'Female', 22, '9876543221', 'keerthana@gmail.com', 'Coimbatore', 'Savings', 18000.00, '2023-12-01'),
(113, 'Prakash D', 'Male', 37, '9876543222', 'prakash@gmail.com', 'Salem', 'Current', 150000.00, '2024-01-10'),
(114, 'Nisha V', 'Female', 25, '9876543223', 'nisha@gmail.com', 'Trichy', 'Savings', 27000.00, '2024-02-14'),
(115, 'Ajith P', 'Male', 29, '9876543224', 'ajith@gmail.com', 'Chennai', 'Current', 64000.00, '2024-03-20'),
(116, 'Revathi M', 'Female', 32, '9876543225', 'revathi@gmail.com', 'Erode', 'Savings', 52000.00, '2024-04-08'),
(117, 'Gokul R', 'Male', 26, '9876543226', 'gokul@gmail.com', 'Vellore', 'Savings', 34000.00, '2024-05-17'),
(118, 'Sneha T', 'Female', 30, '9876543227', 'sneha@gmail.com', 'Tirunelveli', 'Current', 81000.00, '2024-06-22'),
(119, 'Harish K', 'Male', 34, '9876543228', 'harish@gmail.com', 'Madurai', 'Savings', 47000.00, '2024-07-15'),
(120, 'Pooja R', 'Female', 28, '9876543229', 'pooja@gmail.com', 'Coimbatore', 'Current', 93000.00, '2024-08-09');

select * from customer;
select CustomerName,City from customer;
select * from customer where city='chennai';
select * from customer where gender='female';
select * from customer where balance>50000;
select sum(balance) as TotalBalance from customer;
select avg(balance) as AvgBalance from customer;
select max(balance) as MaxBalance from customer;
select min(balance) as MinBalance from customer;
select count(*) as TotalCustomer from customer;
select * from customer order by balance asc;
select * from customer order by balance desc;
select * from customer order by balance desc limit 5;
select * from customer where customername like "A%";
select * from customer where city like "%i";
select * from customer where email like "%gmail%";
select * from customer where age between 25 and 30;
select * from customer where balance between 30000 and 80000;
select * from customer where city in('chennai','madurai','salem');
select city,count(*) from customer group by city;
select city,sum(balance) from customer group by city;
select accounttype,avg(balance) from customer group by accounttype;
select city,count(*) as countcities from customer group by city having countcities > 2;
select accounttype,avg(balance) as Avgbalance from customer group by accounttype having avgbalance>50000;
select * from customer where balance=(select max(balance) from customer);
select * from customer where balance=(select min(balance) from customer);
select * from customer where balance>(select avg(balance) from customer);
select * from customer where year(joindate)=2024;
select year(joindate),count(*) from customer group by year(joindate);
select CustomerName,Balance, 
case when balance>=100000 then 'Premium' 
when balance>=50000 then 'Gold' 
else 'Regular' end as CustomerCategory from customer;

create table accounts(AccountID int primary key, CustomerID int,AccountNumber bigint,BranchName varchar(50),IFSCCode varchar(20),OpeningDate date,CurrentBalance decimal(12,2),Status varchar(50),nomineeName varchar(50),AccountManager varchar(50));
insert into accounts values
(1,101,100001,'Chennai Main','SBIN001','2023-01-15',25000,'Active','Ravi','Manager A'),
(2,102,100002,'Coimbatore','SBIN002','2023-02-10',50000,'Active','Kumar','Manager B'),
(3,103,100003,'Madurai','SBIN003','2023-03-05',75000,'Active','Priya','Manager C'),
(4,104,100004,'Salem','SBIN004','2023-04-12',30000,'Active','Anu','Manager D'),
(5,105,100005,'Trichy','SBIN005','2023-05-08',120000,'Active','Vicky','Manager E'),
(6,106,100006,'Chennai Main','SBIN001','2023-06-20',45000,'Active','Deepa','Manager A'),
(7,107,100007,'Erode','SBIN006','2023-07-11',98000,'Inactive','Raj','Manager F'),
(8,108,100008,'Vellore','SBIN007','2023-08-16',22000,'Active','Siva','Manager G'),
(9,109,100009,'Tirunelveli','SBIN008','2023-09-02',67000,'Active','Mala','Manager H'),
(10,110,100010,'Chennai Main','SBIN001','2023-10-18',41000,'Active','Arun','Manager A'),
(11,111,100011,'Madurai','SBIN003','2023-11-05',89000,'Active','Hari','Manager C'),
(12,112,100012,'Coimbatore','SBIN002','2023-12-01',18000,'Inactive','Nila','Manager B'),
(13,113,100013,'Salem','SBIN004','2024-01-10',150000,'Active','Karthi','Manager D'),
(14,114,100014,'Trichy','SBIN005','2024-02-14',27000,'Active','Keerthi','Manager E'),
(15,115,100015,'Chennai Main','SBIN001','2024-03-20',64000,'Active','Vani','Manager A');

select * from accounts;
select c.CustomerName,a.AccountNumber
from customer c
inner join accounts a on c.customerid=a.customerid;
select c.CustomerName,c.City,a.BranchName
from customer c 
inner join accounts a on c.customerid=a.customerid;
select c.CustomerName,a.AccountNumber,a.Status
from customer c
inner join accounts a on c.customerid=a.customerid where a.status="Active";
select c.CustomerName,a.CurrentBalance
from customer c
inner join accounts a on c.customerid=a.customerid where a.currentbalance>50000;
select a.BranchName,count(*) as TotalAccounts
from customer c
inner join accounts a on c.customerid=a.customerid group by a.branchname;
select c.CustomerName,a.AccountNumber
from customer c
left join accounts a on c.customerid=a.customerid;
select c.*
from customer c
left join accounts a on c.customerid=a.customerid where a.customerid is null;
select c.*,a.*
from customer c
right join accounts a on c.customerid=a.customerid;
select a.CustomerName,b.CustomerName,a.City
from customer a
join customer b on a.City=b.City and a.customerid<>b.customerid;
select BranchName,sum(currentbalance) as TotalBalance
from accounts 
group by BranchName order by TotalBalance desc limit 1;
select BranchName,avg(currentbalance) as AvgBalance
from accounts 
group by BranchName;
select c.CustomerName,a.CurrentBalance
from customer c
join accounts a on c.customerid=a.customerid 
where a.currentbalance=(select max(currentbalance) from accounts);
select c.CustomerName,a.CurrentBalance
from customer c
join accounts a on c.customerid=a.customerid
order by a.currentbalance desc limit 5;
select BranchName,count(*) as ActiveAccounts
from accounts
where status="Active" group by BranchName;
select c.CustomerName,a.NomineeName
from customer c
join accounts a on c.customerid=a.customerid;

create table transaction(TransactionID int primary key, AccountID int, TransactionType varchar(20), Amount decimal(12,2),TransactionDate date, TransactionMode varchar(20), Description varchar(100), BalanceAfterTransaction decimal(12,2), Status varchar(20), BranchName varchar(50));
insert into transaction values
(1001,1,'Deposit',5000,'2024-08-01','UPI','Salary Credit',30000,'Success','Chennai Main'),
(1002,2,'Withdrawal',3000,'2024-08-02','ATM','Cash Withdrawal',47000,'Success','Coimbatore'),
(1003,3,'Deposit',10000,'2024-08-03','NEFT','Business Income',85000,'Success','Madurai'),
(1004,4,'Withdrawal',2000,'2024-08-04','ATM','Cash Withdrawal',28000,'Success','Salem'),
(1005,5,'Deposit',15000,'2024-08-05','UPI','Project Payment',135000,'Success','Trichy'),
(1006,6,'Withdrawal',5000,'2024-08-06','ATM','Shopping',40000,'Success','Chennai Main'),
(1007,7,'Deposit',7000,'2024-08-07','NEFT','Bonus',105000,'Success','Erode'),
(1008,8,'Withdrawal',1000,'2024-08-08','ATM','Recharge',21000,'Success','Vellore'),
(1009,9,'Deposit',12000,'2024-08-09','UPI','Freelance Income',79000,'Success','Tirunelveli'),
(1010,10,'Withdrawal',4000,'2024-08-10','ATM','Bill Payment',37000,'Success','Chennai Main'),
(1011,11,'Deposit',9000,'2024-08-11','NEFT','Salary',98000,'Success','Madurai'),
(1012,12,'Withdrawal',2000,'2024-08-12','ATM','Food Expense',16000,'Success','Coimbatore'),
(1013,13,'Deposit',20000,'2024-08-13','UPI','Investment Return',170000,'Success','Salem'),
(1014,14,'Withdrawal',3000,'2024-08-14','ATM','Travel Expense',24000,'Success','Trichy'),
(1015,15,'Deposit',8000,'2024-08-15','NEFT','Consulting Fee',72000,'Success','Chennai Main');

select * from transaction;
select c.CustomerName,a.AccountNumber,t.Amount
from customer c 
join accounts a on c.customerid=a.customerid
join transaction t on a.accountid=t.accountid;
select c.CustomerName,t.TransactionType,t.Amount
from customer c 
join accounts a on c.customerid=a.customerid
join transaction t on a.accountid=t.accountid;
select c.CustomerName,a.AccountNumber,t.Amount,t.TransactionType
from customer c 
join accounts a on c.customerid=a.customerid
join transaction t on a.accountid=t.accountid where t.transactionType="Deposit";
select c.CustomerName,a.AccountNumber,t.Amount,t.TransactionType
from customer c 
join accounts a on c.customerid=a.customerid
join transaction t on a.accountid=t.accountid where t.transactionType="Withdrawal";
select c.CustomerName,sum(t.Amount) as TotalAmount
from customer c 
join accounts a on c.customerid=a.customerid
join transaction t on a.accountid=t.accountid
group by c.customername;
select c.CustomerName,t.Amount
from customer c 
join accounts a on c.customerid=a.customerid
join transaction t on a.accountid=t.accountid
order by t.amount desc limit 1;
select avg(amount) as AvgAmount from transaction;
select BranchName,count(*) as TransactionCount from transaction group by Branchname;
select c.CustomerName,t.Amount,t.TransactionType
from customer c 
join accounts a on c.customerid=a.customerid
join transaction t on a.accountid=t.accountid where t.transactionType="Deposit"
order by t.amount desc limit 1;
select c.CustomerName,t.TransactionMode
from customer c 
join accounts a on c.customerid=a.customerid
join transaction t on a.accountid=t.accountid where t.transactionMode="ATM";
select * from transaction where amount>(select avg(amount) from transaction);
select c.CustomerName,t.Amount 
from customer c 
join accounts a on c.customerid=a.customerid
join transaction t on a.accountid=t.accountid 
where t.amount=(select max(Amount) from transaction);
select sum(Amount) as TotalDeposit from transaction where TransactionType="deposit";
select sum(Amount) as TotalWithdrawal from transaction where TransactionType="Withdrawal";
select month(TransactionDate) as MonthlyCount,sum(Amount) as TotalAmount
from transaction group by month(TransactionDate);

select CustomerID,CustomerName,City,AccountType,Balance,
row_number() over(order by Balance desc) as RomNum from customer;
select CustomerId,CustomerName,City,Balance,
rank() over(order by balance desc) as CustomerRank from customer; 
select CustomerId,CustomerName,City,Balance,
dense_rank() over(order by balance desc) as DenseRank from customer;
select CustomerId,CustomerName,City,Balance,
rank() over(partition by city order by balance desc) as CityRank from customer;
select CustomerId,CustomerName,AccountType,Balance,
row_number() over(partition by accounttype order by balance desc) as RowNum from customer;
select CustomerId,CustomerName,AccountType,Balance,
dense_rank() over(partition by accounttype order by balance desc) as DenseRank from customer;
select * from(select CustomerID,CustomerName,City,Balance,
row_number() over(partition by city order by balance desc) as RowNum from customer) x where RowNum=1;
select CustomerID,CustomerName,Balance,
lag(balance) over(order by balance) as PerviousBalance from customer;
select CustomerID,CustomerName,Balance,
lead(balance) over(order by balance) as NextBalance from customer;
select CustomerID,CustomerName,Balance,
sum(Balance) over(order by CustomerID) as RunningTotal from customer;
select CustomerID,CustomerName,AccountType,Balance,
max(Balance) over(partition by AccountType) as HighestBalance from customer;
select CustomerID,CustomerName,City,Balance,
min(Balance) over(partition by City) as LowestBalance from customer;
select CustomerID,CustomerName,Balance,
round(Balance * 100.0 /sum(Balance) over(),2) as PercentageContribution from customer;