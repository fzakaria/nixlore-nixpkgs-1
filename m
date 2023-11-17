From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python311Packages.dbt-semantic-interfaces: init at 0.2.2 , add dep to dbt-core; fix builds
Date: Fri, 17 Nov 2023 10:39:29 +0000
Message-ID: <268081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268081
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dbt-snowflake and dbt-postgresql fail when [dbt-core](https://github.com/dbt-labs/dbt-core/tree/v1.6.2) tries to import dbt-semantic-interfaces. this change adds the [dbt-semantic-interfaces](https://github.com/dbt-labs/dbt-semantic-interfaces/tree/v0.2.2) module at a version that works with the other dbt packages.
https://hydra.nixos.org/build/239176288
https://hydra.nixos.org/build/239149622

dbt-redshift is failing but failure looks unrelated -- it was previously failing due to dbt-postgresql failing https://hydra.nixos.org/build/239206424  so with dbt-postgresql working it now fails due to redshift-connector failing to build https://hydra.nixos.org/build/239124930

needs a maintainer -- perhaps the maintainer of dbt-core given they probably need to be updated in lockstep.

ZHF: #265948
fixes: #268081

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.dbt-bigquery
- python310Packages.dbt-bigquery.dist
- python311Packages.dbt-bigquery
- python311Packages.dbt-bigquery.dist

  4 packages failed to build:

- python310Packages.dbt-redshift
- python310Packages.dbt-redshift.dist
- python311Packages.dbt-redshift
- python311Packages.dbt-redshift.dist

  16 packages built:

- dbt (python311Packages.dbt-core)
- dbt.dist (python311Packages.dbt-core.dist)
- python310Packages.dbt-core
- python310Packages.dbt-core.dist
- python310Packages.dbt-postgres
- python310Packages.dbt-postgres.dist
- python310Packages.dbt-semantic-interfaces
- python310Packages.dbt-semantic-interfaces.dist
- python310Packages.dbt-snowflake
- python310Packages.dbt-snowflake.dist
- python311Packages.dbt-postgres
- python311Packages.dbt-postgres.dist
- python311Packages.dbt-semantic-interfaces
- python311Packages.dbt-semantic-interfaces.dist
- python311Packages.dbt-snowflake
- python311Packages.dbt-snowflake.dist

## Description of changes

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268081
base-commit: eb0037836a5cf0eda3360ca5c2c6655f72a83018
