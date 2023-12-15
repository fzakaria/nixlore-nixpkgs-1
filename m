From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install postgreSQL extension pgTAP 1.3.1
Date: Fri, 15 Dec 2023 09:10:47 +0000
Message-ID: <272232.c1857531611@nixpkgs.nixlore.dev>
In-Reply-To: <272232@nixpkgs.nixlore.dev>
References: <272232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272232#issuecomment-1857531611
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please try the services.postgresql.extraPlugins option. It could be ondoing your override.

I do not need to use the NixOS service. I just need the PostgreSQL binaries to set-up a project-specific dev env.

By the way, the extension is correctly listed:

```bash
[me@mymachine:~/dev/postgresql-cluster]$ nix# psql -U postgres -h localhost
psql (15.4)
Type "help" for help.

postgres=# SELECT * FROM version();
                                   version                                    
------------------------------------------------------------------------------
 PostgreSQL 15.4 on x86_64-pc-linux-gnu, compiled by gcc (GCC) 12.3.0, 64-bit
(1 row)

postgres=# SELECT * FROM pg_available_extensions WHERE name = 'pgtap';
 name  | default_version | installed_version |           comment           
-------+-----------------+-------------------+-----------------------------
 pgtap | 1.3.1           |                   | Unit testing for PostgreSQL
(1 row)

postgres=# CREATE EXTENSION pgtap;
ERROR:  could not access file "$libdir/pgtap": No such file or directory
```
