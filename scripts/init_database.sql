/*
******************************
Create Database & Schema
******************************
Script Purpose:
	This creates a new database named 'DataWarehouse' after cheching if it
	already exists. If the database exists, it is dropped and recreated.
	Additionally, the script sets up three schemas within the database
	'bronze', 'silver' and 'gold'.

WARNING:
	Running this scrip will drop the entire 'DataWarehouse' databsae if it
	exists. All data in the database will be permanently deleted. Proceed
	with caution and ensure you have proper backup running  this script.
	
*/

--============================================
--Create Database 'DataWarehouse'
--============================================
USE master;
IF EXISTs(SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
	ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
	END;
	
CREATE DATABASE DataWarehouse

USE DataWarehouse
--==================
--Create Schema 
--==================
CREATE SCHEMA bronze
CREATE SCHEMA silver
CREATE SCHEMA gold
