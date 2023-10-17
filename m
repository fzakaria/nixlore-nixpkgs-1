From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] key: 2.10.0 -> 2.12.1
Date: Tue, 17 Oct 2023 03:27:41 +0000
Message-ID: <261549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261549
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Changelog:
- [KeY-2.12.1](https://github.com/KeYProject/key/releases/tag/KEY-2.12.1)
- [KeY-2.12.0](https://github.com/KeYProject/key/releases/tag/KeY-2.12.0)

Changes in the derivaiton:
- Added `--console plain` option to gradle invocations which disables the progress bar.
- Changed gradle task from "build" to "assemble" (which effectively disables the tests). I couldn't make the tests works due to the [spotless](https://github.com/diffplug/spotless) plugin failing. Seems like, in the fixed output derivation (deps), `gradle classes testClasses` is not enough to cache plugin dependencies. More info on Java Gradle tasks is [here](https://docs.gradle.org/current/userguide/java_plugin.html#sec:java_tasks).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261549
base-commit: 62b54d329292fb870b392296c82858b831fb10a4
