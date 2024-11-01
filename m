From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] runInLinuxVM: add `hostPkgs`
Date: Fri, 01 Nov 2024 18:26:47 +0000
Message-ID: <352946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352946
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is a possible fix for #73470.
Similar to NixOS change `virtualisation.host.pkgs` (#180222).

## Why `hostPkgs` over `buildPackages`

I would've preferred to use the cross-compilation targets but that didn't work.

For example, ideally the following would work on Darwin:
```nix
with (import <nixpkgs> { }).pkgsCross.aarch64-multiplatform;
vmTools.runInLinuxVM hello
```
That would make sense to me: I want to run `aarch64-multiplatform` `hello` in an `aarch64-linux` VM but build, i.e. run the VM on a Darwin build-system.

But this fails very early.
Evaluating the following:
```nix
(import <nixpkgs> { }).pkgsCross.aarch64-multiplatform.buildPackages.qemu_kvm'
```
fails with this error:

> error: Don't know how to run aarch64-unknown-linux-gnu executables.

Could someone more knowledgeable about the cross-compilation system explain why this is the case?

## How to use
```nix
let
  pkgs = import <nixpkgs> { system = "aarch64-linux"; };
  vmTools = pkgs.vmTools.override { hostPkgs = import <nixpkgs> { }; };
in vmTools.runInLinuxVM pkgs.hello
```
## TODO

- I am not sure if this approach with `hostPkgs` really makese sense. I'd rather use `buildPackages` and fix the evaluation error for `qemu_kvm` above.
- Not sure if changing the `system` of the derivation is the right thing to do here. I think this would also go away when using `pkgsCross`?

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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/352946
base-commit: 956c52bd47c2bb48d310b5c6845ac4b99f333b5b
