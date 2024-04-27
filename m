From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] duckdb, python311Packages.duckdb: 0.10.1 -> 0.10.2
Date: Sat, 27 Apr 2024 15:21:18 +0000
Message-ID: <307241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307241
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

resurrect change https://github.com/NixOS/nixpkgs/pull/305795

updates duckdb to current version and dependencies which were broken or broke due to the update.

https://github.com/duckdb/duckdb/releases/tag/v0.10.2

duckdb python needed some updates to build:

replacement in setup.py is now indented in an if statement so replace
with 'pass' rather than an empty string to fix parse errors

OVERRIDE_GIT_DESCRIBE broke and no longer defines the version and thus
requires SETUPTOOLS_SCM_PRETEND_VERSION

sqlgot was broken so updated it:
python311Packages.sqlgot: 21.1.1 -> 23.11.2

https://github.com/tobymao/sqlglot/releases/tag/v23.11.2
https://github.com/tobymao/sqlglot/compare/v21.1.1...v23.11.2

duckdb-engine was broken so updated it too:
python311Packages.duckdb-engine: 0.11.2 -> 0.12.0

https://github.com/Mause/duckdb_engine/releases/tag/v0.12.0
https://github.com/Mause/duckdb_engine/compare/v0.11.2...v0.12.0

closes https://github.com/NixOS/nixpkgs/pull/305776

ibis-framework is broken on master: https://hydra.nixos.org/build/257125007
Result of `nixpkgs-review pr 305795` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist

  16 packages built:

- duckdb
- duckdb.dev
- duckdb.lib
- mycli
- mycli.dist
- python311Packages.duckdb
- python311Packages.duckdb-engine
- python311Packages.duckdb-engine.dist
- python311Packages.duckdb.dist
- python311Packages.sqlglot
- python311Packages.sqlglot.dist
- python312Packages.duckdb
- python312Packages.duckdb.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- sbclPackages.duckdb

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/307241
base-commit: a7931adab8dca394ff8638fabf65328a726da915
