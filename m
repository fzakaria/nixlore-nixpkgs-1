From: "dbalan" <dbalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pgcli: 4.0.1 -> 4.1.0
Date: Thu, 13 Jun 2024 20:41:54 +0000
Message-ID: <319650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319650
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Description of changes
- Migrate to `pyproject` to build the python package.
- Bump the version to 4.1.0 [changelog](https://github.com/dbcli/pgcli/blob/main/changelog.rst#410-2024-03-09).
- Disables a broken test checking a feature to pass application name via cli and environment variables, but the feature works as intended (see details)
```
$ PGAPPNAME=app_name_env ./result/bin/pgcli -h 127.0.0.1 -U postgres  
Server: PostgreSQL 16.3 (Debian 16.3-1.pgdg120+1)
Version: 4.1.0
Home: http://pgcli.com
postgres@127.0.0.1:postgres> select current_setting('application_name');
+-----------------+
| current_setting |
|-----------------|
| app_name_env    |
+-----------------+
SELECT 1
Time: 0.007s
postgres@127.0.0.1:postgres>                                                                                                   
Goodbye!
$ ./result/bin/pgcli --application-name app_name_cli -h 127.0.0.1 -U postgres 
Server: PostgreSQL 16.3 (Debian 16.3-1.pgdg120+1)
Version: 4.1.0
Home: http://pgcli.com
postgres@127.0.0.1:postgres> select current_setting('application_name');
+-----------------+
| current_setting |
|-----------------|
| app_name_cli    |
+-----------------+
SELECT 1
Time: 0.010s
postgres@127.0.0.1:postgres>
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/319650
base-commit: d603719ec6e294f034936c0d0dc06f689d91b6c3
