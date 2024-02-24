From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] losslesscut-bin.x86_64-appimage: fix overriding
Date: Sat, 24 Feb 2024 16:15:46 +0000
Message-ID: <291190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291190
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

To workaround `pname`-and-`version` issue of `appimageTools.wrapAppImage` (such as the one #271071 addresses), the definition of `losslesscut-bin.x86_64-appimage` monkey patches the correct `pname` and `version` attribute by updating (`//`) the result derivation. Such update gets lost when overriding the result package with `<pkg>.overrideAttrs`. (Sorry for my incompetence back then.)

This PR improves how `losslesscut-bin` attaches `pname` and `version` to the `appimageTools.wrapAppImage`-based binary package for x86_64-linux by attaching attributes `pname` and `version` through `<pkg>.overrideAttrs` instead.

Before (on x86_64-linux):
```
nix-repl> pkgs.losslesscut-bin.x86_64-appimage.version
"3.58.0"

nix-repl> (pkgs.losslesscut-bin.x86_64-appimage.overrideAttrs { }).version
null

nix-repl> pkgs.losslesscut-bin.version
null
```
After:
```
nix-repl> (pkgs.losslesscut-bin.x86_64-appimage.overrideAttrs { }).version
"3.58.0"

nix-repl> pkgs.losslesscut-bin.version
"3.58.0"
```
This bug also exist on the stable release, and I hope to backport this PR.

## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/291190
base-commit: 6b78a949091c51385c46c7e8e7ce9293b5098fc8
