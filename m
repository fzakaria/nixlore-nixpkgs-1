From: "codyps" <codyps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_lighthouse:_4.6.0_=E2=86=92_5.2.0?=
Date: Mon, 24 Jun 2024 05:23:10 +0000
Message-ID: <322106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322106
X-GitHub-Login: codyps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`Cargo.lock` is updated from the v5.2.0 tag with the patches applied.

`use-c-kzg-from-crates-io.patch` is dropped because upstream uses crates.io version of `c-kzg`.

Added the patch `fix-dep-lazy_static.patch` because otherwise building the tests attempts to use the internal (sysroot) version of lazy_static, which is not allowed by rustc.

Also included is an update to the lighthouse nixos module to have the supported networks match.

Closes https://github.com/NixOS/nixpkgs/issues/320853, Closes https://github.com/NixOS/nixpkgs/pull/316875

Changelogs since 4.6.0:

 - [v5.2.0](https://github.com/sigp/lighthouse/releases/tag/v5.2.0)
 - [v5.1.3](https://github.com/sigp/lighthouse/releases/tag/v5.1.3)
 - [v5.1.2](https://github.com/sigp/lighthouse/releases/tag/v5.1.2)
 - [v5.1.1](https://github.com/sigp/lighthouse/releases/tag/v5.1.1)
 - [v5.1.0](https://github.com/sigp/lighthouse/releases/tag/v5.1.0)
 - [v5.0.0](https://github.com/sigp/lighthouse/releases/tag/v5.0.0)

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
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
GitHub: https://github.com/NixOS/nixpkgs/pull/322106
base-commit: 6c030876aad8c772f63608dfa49cb7970898c211
