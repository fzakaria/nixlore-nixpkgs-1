From: "osv" <osv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysqlBackup cannot backup database where the name contains a dot
Date: Tue, 09 Jan 2024 20:12:40 +0000
Message-ID: <279825.c1883712378@nixpkgs.nixlore.dev>
In-Reply-To: <279825@nixpkgs.nixlore.dev>
References: <279825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279825#issuecomment-1883712378
X-GitHub-Login: osv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@caplod 
This is mysql feature, try to enclose db name "`":
```
ensureDatabases = [ "`test.de`" ];
```
Another example of db name + table:
```sql
select * from `test.de`.`table_www.example.com`
```
