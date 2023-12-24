From: "Samyak2" <Samyak2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segfault in postgresql_jit on aarch64-darwin
Date: Sun, 24 Dec 2023 14:41:16 +0000
Message-ID: <276481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276481
X-GitHub-Login: Samyak2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`postgresql_jit` segfaults when executing `pg_jit_available()` on `aarch64-darwin` (did not test on other systems)

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix shell nixpkgs#postgresql_jit`
1. `cd` into a temporary/throwaway directory
1. `initdb data-jit` to initialize a database in the `data-jit` directory
1. `postgres -D data-jit` to start the server
1. In another shell, `psql postgres -c 'select pg_jit_available();'`. An error `server closed the connection unexpectedly` should appear on this shell and the logs of the first shell should show a segfault.

### Expected behavior

Not segfault and the statement `select pg_jit_available();` should return a row with `true`.

### Additional context

Server logs:
```
2023-12-24 20:03:31.127 IST [46799] LOG:  starting PostgreSQL 15.5 on aarch64-apple-darwin22.6.0, compiled by clang version 16.0.6, 64-bit
2023-12-24 20:03:31.130 IST [46799] LOG:  listening on IPv6 address "::1", port 5432
2023-12-24 20:03:31.130 IST [46799] LOG:  listening on IPv4 address "127.0.0.1", port 5432
2023-12-24 20:03:31.131 IST [46799] LOG:  listening on Unix socket "/tmp/.s.PGSQL.5432"
2023-12-24 20:03:31.133 IST [46802] LOG:  database system was shut down at 2023-12-24 19:43:31 IST
2023-12-24 20:03:31.136 IST [46799] LOG:  database system is ready to accept connections
2023-12-24 20:03:51.703 IST [46799] LOG:  server process (PID 47429) was terminated by signal 11: Segmentation fault: 11
2023-12-24 20:03:51.703 IST [46799] DETAIL:  Failed process was running: select pg_jit_available();
2023-12-24 20:03:51.703 IST [46799] LOG:  terminating any other active server processes
2023-12-24 20:03:51.703 IST [46799] LOG:  all server processes terminated; reinitializing
2023-12-24 20:03:51.707 IST [47431] LOG:  database system was interrupted; last known up at 2023-12-24 20:03:31 IST
2023-12-24 20:03:51.733 IST [47431] LOG:  database system was not properly shut down; automatic recovery in progress
2023-12-24 20:03:51.734 IST [47431] LOG:  redo starts at 0/151E5E0
2023-12-24 20:03:51.734 IST [47431] LOG:  invalid record length at 0/151E618: wanted 24, got 0
2023-12-24 20:03:51.734 IST [47431] LOG:  redo done at 0/151E5E0 system usage: CPU: user: 0.00 s, system: 0.00 s, elapsed: 0.00 s
2023-12-24 20:03:51.735 IST [47432] LOG:  checkpoint starting: end-of-recovery immediate wait
2023-12-24 20:03:51.736 IST [47432] LOG:  checkpoint complete: wrote 3 buffers (0.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.001 s, total=0.001 s; sync files=2, longest=0.001 s, average=0.001 s; distance=0 kB, estimate=0 kB
2023-12-24 20:03:51.737 IST [46799] LOG:  database system is ready to accept connections
```
Important line being: `server process (PID 47429) was terminated by signal 11: Segmentation fault: 11`.

Client logs:
```
server closed the connection unexpectedly
        This probably means the server terminated abnormally
        before or while processing the request.
connection to server was lost
```
### Notify maintainers

@thoughtpolice @danbst @globin @marsam @ivan @ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/samyak/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276481
