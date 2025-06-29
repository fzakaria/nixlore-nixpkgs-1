From: "zvictor" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_warp-terminal:_0.2025.06.20.22.47.stable=5F05_->_0.?= =?utf-8?q?2025.06.25.08.12.sta=E2=80=A6?=
Date: Sun, 29 Jun 2025 16:02:25 +0000
Message-ID: <421039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421039
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix a bug introduced in https://github.com/NixOS/nixpkgs/pull/419615#issuecomment-3016665007.

warp-terminal is currently broken in NixOS:
```haskell
error: hash mismatch in fixed-output derivation '/nix/store/dw4pnv5qz5wvvmpkffqhzb30znyz3kyk-warp-terminal-v0.2025.06.20.22.47.stable_05-1-x86_64.pkg.tar.zst.drv':
         specified: sha256-h0ODaO3SJcZAxFRFBYYjWXQYsRAemGizn/YA7AF36pw=
            got:    sha256-yrwS6rqSGkiWNjr17MVyH+ZQL2CTUqt6coi8qWfq0Gg=
error: 1 dependencies of derivation '/nix/store/3r6s5gvgmnvzlz6jdd3kkdv6mx568ss7-warp-terminal-0.2025.06.20.22.47.stable_05.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i3ppszvizwg1m0dp54l4y1dkp0xvn5vh-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vs7ls5490vqpm7bwq47cqz59hz30rdq6-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jss2xr8ri1m2xzx57hk8brw3g31c9yk2-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gn9h9nz5j1y32lipb3ha5cl7aa7kh0zy-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9bjgcwhgab9g1zwrly0hnixajrv72ksg-nixos-system-zvictor-i7-25.05.20250626.a676066.drv' failed to build
```
---

warp-terminal: 2025.06.25 (v0.2025.06.25.08.12)

New Features

 *   Git branch and directory chip now are searchable.

Improvements

  *  Added support for HCL syntax highlighting in Terraform files.

Bug Fixes

  *  Fixed potential crash when displaying context chips with Unicode characters in file paths.

*    Fixed a rendering issue with line numbers in suggested diffs.

 *   Attach context chip no longer appears if there is no context you can attach.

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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421039
base-commit: 2369d965480670e274eabd6303cbf276dd8a20c0
