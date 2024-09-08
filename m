From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/automysqlbackup: change default port, fix tests
Date: Sun, 08 Sep 2024 21:09:44 +0000
Message-ID: <340600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340600
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change default mysql_dump_port to "" to fix tests, with default '--port=3306' mysql command seem to try tcp connection instead of using unix_socket auth
- change functions in ensurePermissions into optionalAttrs, to not apply to mariadb before "10.6" as mariadb "10.5" fails to start with them
- change all occurences of "services.automysqlbackup.config" to renamed option "services.automysqlbackup.settings"

## Description of changes

Fixes 4 tests (failing since `2023-05-10`):
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.mysql-autobackup.mariadb_105.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.mysql-autobackup.mariadb_106.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.mysql-autobackup.mariadb_110.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.mysql-autobackup.mariadb_1011.x86_64-linux

Error log for `nixosTests.mysql-autobackup.mariadb_105`:
https://hydra.nixos.org/build/271653383
```text
machine # [   11.091412] mysql-start[890]: 2024-09-07  0:33:16 0 [Note] /nix/store/nn1ppx5zzbl47w1iw5p93280wninx1sd-mariadb-server-10.5.25/bin/mysqld: ready for connections.
machine # [   11.093373] mysql-start[890]: Version: '10.5.25-MariaDB'  socket: '/run/mysqld/mysqld.sock'  port: 3306  MariaDB Server
machine # [   11.260490] mysql-post-start[904]: Creating initial database: testdb
machine # [   11.336578] mysql-post-start[920]: ERROR 1305 (42000) at line 3: FUNCTION or PROCEDURE extract_schema_from_file_name does not exist
machine # [   11.342232] systemd[1]: mysql.service: Control process exited, code=exited, status=1/FAILURE
machine # [   11.345520] mysql-start[890]: 2024-09-07  0:33:16 0 [Note] /nix/store/nn1ppx5zzbl47w1iw5p93280wninx1sd-mariadb-server-10.5.25/bin/mysqld (initiated by: unknown): Normal shutdown
```
Fixed by moving permissions with functions into `optionalAttrs` based on `mariadb` version.
Seems like these functions do not exist in `10.5`.

---

Error log for `nixosTests.mysql-autobackup.mariadb_106`, `nixosTests.mysql-autobackup.mariadb_1011`, `nixosTests.mysql-autobackup.mariadb_110`:
https://hydra.nixos.org/build/271656915
https://hydra.nixos.org/build/271662873
https://hydra.nixos.org/build/271656390
```text
(finished: subtest: Do a backup and wait for it to start, in 0.15 seconds)
subtest: wait for backup file and check that data appears in backup
machine: waiting for file '/var/backup/mysql/daily/testdb'
machine # [   12.026944] mysql-start[897]: 2024-09-07  5:41:55 7 [Warning] Access denied for user 'automysqlbackup'@'localhost'
machine # [   12.036701] automysqlbackup[988]: checking directory "/var/backup/mysql/daily" ... creating ... success.
machine # [   12.038267] automysqlbackup[988]: checking directory "/var/backup/mysql/weekly" ... creating ... success.
machine # [   12.039659] automysqlbackup[988]: checking directory "/var/backup/mysql/monthly" ... creating ... success.
machine # [   12.041240] automysqlbackup[988]: checking directory "/var/backup/mysql/latest" ... creating ... success.
machine # [   12.042849] automysqlbackup[988]: checking directory "/var/backup/mysql/tmp" ... creating ... success.
machine # [   12.044227] automysqlbackup[988]: checking directory "/var/backup/mysql/fullschema" ... creating ... success.
machine # [   12.045650] automysqlbackup[988]: checking directory "/var/backup/mysql/status" ... creating ... success.
machine # [   12.046977] automysqlbackup[988]: # Testing for installed programs
machine # [   12.047902] automysqlbackup[988]: pigz ... found.
machine # [   12.049051] automysqlbackup[988]: mysql ... found.
machine # [   12.049789] automysqlbackup[988]: mysqldump ... found.
machine # [   12.050779] automysqlbackup[988]: # Parsing databases ... Note: Parsed config file /nix/store/l6w0ixiq8zz9bh2fhlnp2khpr0acx7d1-automysqlbackup.conf.
machine # [   12.053156] automysqlbackup[988]: Note: /etc/automysqlbackup/automysqlbackup.conf was not found - no global config file.
machine # [   12.055207] automysqlbackup[988]: Error: The mysql server is empty, i.e. no databases found. Check if something is wrong. Exiting.
machine # [   12.057531] automysqlbackup[940]: ###### WARNING ######
machine # [   12.059090] automysqlbackup[940]: Errors reported during AutoMySQLBackup execution.. Backup failed
machine # [   12.060560] automysqlbackup[940]: Error log below..
machine # [   12.061638] automysqlbackup[989]: ERROR 1698 (28000): Access denied for user 'automysqlbackup'@'localhost'
machine # [   12.073486] systemd[1]: automysqlbackup.service: Main process exited, code=exited, status=1/FAILURE
machine # [   12.075652] systemd[1]: automysqlbackup.service: Failed with result 'exit-code'.
machine # [   12.078983] systemd[1]: automysqlbackup.service: Consumed 102ms CPU time, 3.8M memory peak, 598B incoming IP traffic, 569B outgoing IP traffic.
```
By patching package with `set -x` I managed to get what command it runs exactly:
```bash
mysql --user=automysqlbackup --password= --host=localhost --socket=/run/mysqld/mysqld.sock --port=3306 --batch --skip-column-names -e 'show databases'
```
Without `--port=3306` part it works, with it - errors with `ERROR 1698 (28000): Access denied for user 'automysqlbackup'@'localhost'`.
I assume it tries to do tcp (or something else) and not `unix_socket` auth with `port` set to something.
Thought have not found any information about it anywhere.

Listed test/package maintainer:
@aanderse

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/340600
base-commit: e248589c0f8d41857070fbd3e84d1ff7a5ecd9fc
