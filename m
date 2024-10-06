From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postgres service module blocks WAL restoration
Date: Sun, 06 Oct 2024 14:25:57 +0000
Message-ID: <346886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346886
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When restoring from backup using WAL archive logs the ExecStartPost in systemd (used for EnsureClauses) tries to write using alter user while the databases are read only causing systemd to kill the service instead of letting the database recover.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure a simple postgres with a user, set that user to superuser in services.postgresql.EnsureUsers
2. configure wal archive backups (I used wal-g)
3. Attempt a restore with removing the data folder and restoring basebackup replaying wal

### Expected behavior
The service starts and restores the wal, before EnsureClauses are run the recovery should finish and promote so write access is restored prior to EnsureClauses being executed.

### Additional context
ExecStartPost runs right after read-only connections are acceptable

```log
Oct 06 09:57:03 discourse-data postgres[32806]: [32806] LOG:  starting PostgreSQL 15.8 on x86_64-pc-linux-gnu, compiled by gcc (GCC) 13.3.0, 64-bit
Oct 06 09:57:03 discourse-data postgres[32806]: [32806] LOG:  listening on IPv4 address "0.0.0.0", port 5432
Oct 06 09:57:03 discourse-data postgres[32806]: [32806] LOG:  listening on IPv6 address "::", port 5432
Oct 06 09:57:03 discourse-data postgres[32806]: [32806] LOG:  listening on Unix socket "/run/postgresql/.s.PGSQL.5432"
Oct 06 09:57:03 discourse-data postgres[32810]: [32810] LOG:  database system was interrupted; last known up at 2024-10-06 12:02:46 GMT
Oct 06 09:57:03 discourse-data postgres[32810]: [32810] LOG:  creating missing WAL directory "pg_wal/archive_status"
Oct 06 09:57:03 discourse-data postgres[32811]: ERROR: 2024/10/06 09:57:03.892925 Archive '00000002.history' does not exist.
Oct 06 09:57:03 discourse-data postgres[32810]: [32810] LOG:  starting point-in-time recovery to earliest consistent point
Oct 06 09:57:03 discourse-data postgres[32810]: [32810] LOG:  starting backup recovery with redo LSN 0/40000D8, checkpoint LSN 0/4000110, on timeline ID 1
Oct 06 09:57:03 discourse-data postgres[32810]: [32810] LOG:  restored log file "000000010000000000000004" from archive
Oct 06 09:57:04 discourse-data postgres[32810]: [32810] LOG:  redo starts at 0/40000D8
Oct 06 09:57:04 discourse-data postgres[32810]: [32810] LOG:  restored log file "000000010000000000000005" from archive
Oct 06 09:57:04 discourse-data postgres[32810]: [32810] LOG:  completed backup recovery with redo LSN 0/40000D8 and end LSN 0/40001B0
Oct 06 09:57:04 discourse-data postgres[32810]: [32810] LOG:  consistent recovery state reached at 0/40001B0
Oct 06 09:57:04 discourse-data postgres[32810]: [32810] LOG:  recovery stopping after reaching consistency
Oct 06 09:57:04 discourse-data postgres[32810]: [32810] LOG:  redo done at 0/40001B0 system usage: CPU: user: 0.00 s, system: 0.00 s, elapsed: 0.08 s
Oct 06 09:57:04 discourse-data postgres[32806]: [32806] LOG:  database system is ready to accept read-only connections
Oct 06 09:57:04 discourse-data postgres[32871]: [32871] ERROR:  cannot execute ALTER ROLE in a read-only transaction
Oct 06 09:57:04 discourse-data postgres[32871]: [32871] STATEMENT:  ALTER ROLE "discourse" login superuser
Oct 06 09:57:04 discourse-data postgresql-post-start[32870]: ERROR:  cannot execute ALTER ROLE in a read-only transaction
Oct 06 09:57:04 discourse-data systemd[1]: postgresql.service: Control process exited, code=exited, status=1/FAILURE
```
### Notify maintainers

@thoughtpolice 

### Metadata


```console
kyle@discourse-data  /var/lib  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7, NixOS, 24.11 (Vicuna), 24.11.20240831.12228ff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/bd4fmzws6n5542khxbifbkr6nrygi232-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346886
