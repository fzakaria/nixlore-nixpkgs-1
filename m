From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] duckdb: 0.9.2 -> 0.10.0, python3Packages.sqlglot:20.9.0 -> 21.1, duckdb-engine: 0.9.2 -> 0.11.1
Date: Thu, 15 Feb 2024 00:03:12 +0000
Message-ID: <288913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288913
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

fixes python3Packages.duckdb: https://hydra.nixos.org/build/251027777

updates duckdb, python3Packages.{duckdb,duckdb-engine,sqlglot} together to minimize breakages.

duckdb: https://github.com/duckdb/duckdb/releases/tag/v0.10.0
- required a patch https://github.com/duckdb/duckdb/pull/10649/commits/3d7aa3ed46ecf5f18122559e385b75f1f5e9aba8 so httpfs compiled with required file to prevent a link error in the python build.
- fixed the non-python unit tests so they run on aarch64 again
- disabled racy python unit test that was sending spurious sigints https://github.com/duckdb/duckdb/issues/10702
- build / test python with similar flags as used in https://github.com/duckdb/duckdb/blob/v0.10.0/.github/workflows/Python.yml

duckdb-engine:  https://github.com/Mause/duckdb_engine/releases/tag/v0.11.1
sqlglot: https://github.com/tobymao/sqlglot/releases/tag/v21.1.1

`ibis-framework` is broken https://hydra.nixos.org/build/249722440

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist

  10 packages built:

- duckdb
- mycli
- mycli.dist
- python311Packages.duckdb
- python311Packages.duckdb-engine
- python311Packages.duckdb-engine.dist
- python311Packages.duckdb.dist
- python311Packages.sqlglot
- python311Packages.sqlglot.dist
- sbclPackages.duckdb

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/288913
base-commit: d0b85d47c63eafa5e27cff8524254ccdd0dc66c2
