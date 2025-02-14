From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 07:57:32 +0000
Message-ID: <381975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.0
- https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.1
- https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.2
- https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.3
- https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.4
- https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.5

Incorporates work done in the upstream flake:
- https://github.com/Open-Wine-Components/umu-launcher/pull/345
- https://github.com/Open-Wine-Components/umu-launcher/pull/384

All patches removed.

Now also uses cargo for some dependencies. See [Compiling non-Rust packages that include Rust code](https://nixos.org/manual/nixpkgs/unstable/#compiling-non-rust-packages-that-include-rust-code) in the nixpkgs manual.

Used the new configure flags to specify _"vendored"_ dependencies don't need to be built, since we install them nixpkgs packages.

Adds `withTruststore` and `withDeltaUpdates` package args, that allow configuring the new optional dependencies, as-per the upstream flake.

Adds check phase using `pytestCheckHook`.

Includes the dependency `pyzstd`, based on https://github.com/NixOS/nixpkgs/pull/365111.

Package builds ok. I've **not** tested using it at runtime yet.

Fixes https://github.com/NixOS/nixpkgs/issues/381960
Fixes #371859

cc maintainers @LovingMelody @diniamo
cc upstream @R1kaB3rN

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381975
base-commit: ba752ffe4fab6562ef1848bf7de32cf3cfba481c
