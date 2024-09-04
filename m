From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: import virtualisation/qemu-vm.nix unconditionally
Date: Wed, 04 Sep 2024 10:56:02 +0000
Message-ID: <339511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339511
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
this renames `qemu-vm.nix` to `qemu-guest.nix` and changes it to function like other modules where it is imported unconditionally but with the options in it activated by setting a `.enable = true;` option.

This way `vmVariant` can be retired in favour of the more typical `lib.mkIf (virtualisation.qemuGuest.enable)`, and qemu virtualisation options can be set unconditionally and only take effect when `qemuGuest.enable = true;`

This should be backward-compatible (modulo deprecation warnings) with the way things currently work. importing `qemu-vm.nix` will just set the `.enable` option, and `vmVariant` still works as it did before.

## Reasoning
The current situation of needing to import `qemu-vm.nix` has the following disadvantages:
- It works differently than any other module in nixos. This confused me when I first encountered it, and I've seen it confuse others. The error messages aren't great, because options (e.g. `virtualisation.memorySize`) just mysteriously aren't available.
- Need extra machinery to make the options appear in the documentation.
- Splits pure (flakes) from impure (non-flakes) nixos configurations because many configurations import `<nixpkgs/nixos/modules/virtualisation/qemu-vm.nix>` instead of using `modulesPath`.
- `vmVariant` is also a different mechanism for conditional config inclusion than almost anything else in nixos. But it's doing essentially the same work as a normal `mkIf`.
- if you want to use a configuration as a VM and also as not a VM, any config referring to virtualisation options has to be behind `vmVariant`. For most modules you can set those options unconditionally and then just toggle the `.enable` option.

Related issues:
https://github.com/NixOS/nixpkgs/issues/196755
https://github.com/NixOS/nixpkgs/issues/59219

I still need to add a release notes entry.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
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

@RaitoBezarius I saw in one of these issues that you at one point owned this part of the code. With all the recent changes I'm not sure what the current status is but I'm not sure who else to ping. Hopefully you at least know who's currently in charge of it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/339511
base-commit: a46a1555b8970e841ab548e1626678fb39baf52f
