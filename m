From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin.binutils: properly handle cctools-llvm
Date: Tue, 19 Mar 2024 23:10:01 +0000
Message-ID: <297290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297290
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Only link `libexec` when using cctools-port. cctools-llvm does not have a `libexec` folder;
- Use `as` provided by cctools-llvm, which is already using the clang-integrated assembler on both platforms; and
- Clean up inconsistent use of `builtins`.

This was reported on Matrix. `libexec` is a dangling symlink, which prevents binutils from being added to `home.packages` after upgrading to 23.11 with the following error:
```
darwin-rebuild --flake ~/path-to-flake/ build
building the system configuration...
error: builder for '/nix/store/77pb55j08rfh3lbxxx5v1q7nyih900d3-home-manager-path.drv' failed with exit code 2;
       last 1 log lines:
       > error: not a directory: `/nix/store/8kkn9qqg1mnny41cc8i33ws9ilmxyww1-cctools-binutils-darwin-16.0.6-973.0.1/libexec'
       For full logs, run 'nix log /nix/store/77pb55j08rfh3lbxxx5v1q7nyih900d3-home-manager-path.drv'.
error: 1 dependencies of derivation '/nix/store/cg4axwsiaygf47xa472h50nrp3nl9fm4-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pghcqfradm590s6yvri7n8p1iykal267-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9dnqxmm927zl3mzcfd2a15cmx9wxn6bz-activation-brendan.drv' failed to build
error: 1 dependencies of derivation '/nix/store/30rpflszvj9js6v6isnfxjr9asg39f5l-darwin-system-23.11.20240317.614b461+darwin4.bcc8afd.drv' failed to build
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/297290
base-commit: efb603b277598033b95dd30c98eb254b9f6d7af9
