From: "proski" <proski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] timescaledb: Use pg_config from buildPackages if cross-compiling
Date: Tue, 16 Apr 2024 20:49:23 +0000
Message-ID: <304635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304635
X-GitHub-Login: proski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixed cross-compilation of timescaledb. When `pg_config` from the host platform cannot be run, pass `pg_config` from the build platform to cmake using the `PG_CONFIG` cmake variable.

Native compilation of timescaledb is not affected by the change.

## Things done

Tested by cross-compiling in `nix repl` on x86_64-linux for aarch64-linux. Support for systemd in postgres had to be disabled during the test to work around an unrelated issue.

Built a NixOS system for NVidia Jetson AGX Xavier (aarch64-linux) with postgres and timescaledb enabled. The server is running:
```
[root@nixos:~]# ps ax | grep post
   1578 ?        Ss     0:00 /nix/store/vwg37sjdwjs411g5bc7syi9642bcvmk5-postgresql-and-plugins-15.5/bin/postgres
   1588 ?        Ss     0:00 postgres: checkpointer
   1589 ?        Ss     0:00 postgres: background writer
   1591 ?        Ss     0:00 postgres: walwriter
   1592 ?        Ss     0:00 postgres: autovacuum launcher
   1593 ?        Ss     0:00 postgres: TimescaleDB Background Worker Launcher
   1594 ?        Ss     0:00 postgres: logical replication launcher
   2851 ttyTCU0  S+     0:00 grep post
```
- Built on platform(s)
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/304635
base-commit: e4c62bd902156c13b2b4b480cdd94d9ea1be8f75
