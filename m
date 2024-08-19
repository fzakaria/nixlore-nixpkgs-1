From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Mon, 19 Aug 2024 20:41:21 +0000
Message-ID: <334715.c2297415735@nixpkgs.nixlore.dev>
In-Reply-To: <334715@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#issuecomment-2297415735
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin failure happens when testing the Postgres checkpointer:

```sh
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
install: skipping file '/dev/fd/63', as it was replaced while being copied
Executing pytestCheckPhase
initializing postgresql
The files belonging to this database system will be owned by user "_nixbld2".
This user must also own the server process.

The database cluster will be initialized with locale "en_US.UTF-8".
The default database encoding has accordingly been set to "UTF8".
The default text search configuration will be set to "english".

Data page checksums are disabled.

creating directory /private/tmp/nix-build-python3.12-langgraph-checkpoint-postgres-1.0.3.drv-0/postgresql ... ok
creating subdirectories ... ok
selecting dynamic shared memory implementation ... posix
selecting default max_connections ... 100
selecting default shared_buffers ... 128MB
selecting default time zone ... UTC
creating configuration files ... ok
running bootstrap script ... ok
performing post-bootstrap initialization ... ok
syncing data to disk ... ok

initdb: warning: enabling "trust" authentication for local connections
initdb: hint: You can change this by editing pg_hba.conf or using the option -A, or --auth-local and --auth-host, the next time you run initdb.

Success. You can now start the database server using:

    pg_ctl -D /private/tmp/nix-build-python3.12-langgraph-checkpoint-postgres-1.0.3.drv-0/postgresql -l logfile start

starting postgresql
waiting for server to start....2024-08-19 20:36:48.750 UTC [56994] LOG:  starting PostgreSQL 16.4 on aarch64-apple-darwin23.6.0, compiled by clang version 1
6.0.6, 64-bit
2024-08-19 20:36:48.750 UTC [56994] LOG:  Unix-domain socket path "/private/tmp/nix-build-python3.12-langgraph-checkpoint-postgres-1.0.3.drv-0/run/postgresq
l/.s.PGSQL.5432" is too long (maximum 103 bytes)
2024-08-19 20:36:48.750 UTC [56994] WARNING:  could not create Unix-domain socket in directory "/private/tmp/nix-build-python3.12-langgraph-checkpoint-postg
res-1.0.3.drv-0/run/postgresql"
2024-08-19 20:36:48.750 UTC [56994] FATAL:  could not create any Unix-domain sockets
2024-08-19 20:36:48.750 UTC [56994] LOG:  database system is shut down
 stopped waiting
pg_ctl: could not start server
```
