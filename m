From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pocl: 6.0-unstable-2025-01-02 -> 7.0
Date: Sun, 25 May 2025 22:49:13 +0000
Message-ID: <410943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410943
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pocl/pocl/releases/tag/v7.0

Build of pocl-6.0-unstable-2025-01-02 was known to be machine dependent.
See https://github.com/NixOS/nixpkgs/pull/403091#issuecomment-2849156104

For example, i tried to build pocl-6.0-unstable-2025-01-02 offline on local intel-e5-2696v2 and amd-ryzen5-1400 platform
The generated hash (acquired via `nix hash path /nix/store/vr4akf3vc7cpxhrjhvw2x8c8pkr35a87-pocl-6.0-unstable-2025-01-02`) differs in that
1. e5-2696v2: sha256-WHh5K4CtfuKPYPd/R6x/I+ZytgGS6TkoKFhof63Rcpc=
2. ryzen5-1400: sha256-BR+hSxgvN+LmL8UTFPaG+F0MSULbVa550wY0+2hefHs=
3. hydra-cache: sha256-oTXyqiOu6DIJpUMfhlFlrtd0usCUpKgdfeR0xhvmfv4=

This machine dependent build result in an unsupported cpu instruction code when running pocl tests in an unsupported architecture.

However, this bug seem to be fixed in 7.0 release. Now both e5-2696v2 and ryzen5-1400 generated the same nar hash
```
$ nix hash path  /nix/store/sf3acvy25dcna7dqzggirrcnmd4vps7r-pocl-7.0                   
sha256-zCOKhsFLoznV0EoofESjV6U9C5QapHp7u+f3r4d6eCA=
```
Can we check this in more different build machine?

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/410943
base-commit: d1b86d26370ceccdd044b93e7155e104811c8404
