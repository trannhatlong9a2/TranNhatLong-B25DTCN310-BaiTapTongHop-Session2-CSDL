create table BOOK (
	idBook char(5) check (length(idBook) = 5) primary key,
    nameBOOK varchar(200) not null,
    quantityBook int check (quantityBook > 0),
    rentBook decimal(10,2) default 5000
);
alter table BOOK 
	add dateEntry Date;
select * from BOOK;
create table Borrow_book (
	loanCode int auto_increment primary key ,
    idBook char(5),
    borrowDate datetime default CURRENT_TIMESTAMP,
    foreign key (idBook) REFERENCES BOOK(idBook)
);
select * from Borrow_book;