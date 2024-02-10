From: "evolutics" <evolutics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] prettier-plugin-sql-cst: init at 0.11.3
Date: Sat, 10 Feb 2024 17:20:28 +0000
Message-ID: <287825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287825
X-GitHub-Login: evolutics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

[Prettier](https://prettier.io/) is a well-known code formatter. While it does not have built-in support for SQL code, there is this plugin SQL-CST ([`prettier-plugin-sql-cst`](https://github.com/nene/prettier-plugin-sql-cst)).

See also [release notes](https://github.com/nene/prettier-plugin-sql-cst/releases).

As for the alternatives, there already exists a NixOS package [`nodePackages.sql-formatter`](https://search.nixos.org/packages?query=nodePackages.sql%2Dformatter) as well as a Node.js package [`prettier-plugin-sql`](https://github.com/un-ts/prettier/tree/master/packages/sql), both of which wrap the same [SQL Formatter](https://github.com/sql-formatter-org/sql-formatter). However, as the author of that SQL Formatter explains, they have started `prettier-plugin-sql-cst` to improve the original tool (see [details](https://github.com/sql-formatter-org/sql-formatter?tab=readme-ov-file#the-future)).

[`pkgs/by-name/po/postlight-parser`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/po/postlight-parser) has served me as an example for a Yarn package in Nix.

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
  - Integration test TODO:
    ```bash
    $ echo 'SELECT a , b FROM c ;' | prettier \
      --plugin ./result/lib/prettier-plugin-sql-cst/dist/index.js \
      --stdin-filepath in.sql
    SELECT a, b FROM c;
    ```
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`) _(there are none)_
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## See also

- Prettier TOML plugin from PR #129660
- Prettier XML plugin from PR #150346

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/287825
base-commit: e9f22fb5cbc9d90d9cf58c7f8d2e9d7664fe1b1d
