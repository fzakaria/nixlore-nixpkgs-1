From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: Remove usage of pkgs.{system,hostPlatform} aliases
Date: Thu, 16 May 2024 10:30:44 +0000
Message-ID: <312169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312169
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Investigating a recent issue when building my NixOS configurations in my CI, I noticed #275485 introducing the usage of the `pkgs.system` alias.

https://github.com/NixOS/nixpkgs/blob/dc13d8a39b4200e768c435db8de2d859d731c9b2/pkgs/top-level/aliases.nix#L1411-L1412

I went on hunt for uses of `pkgs.{system,buildPlatform,hostPlatform,targetPlatform}` in `nixpkgs` and removed all of them.

While doing this, I also noticed uses of `hostPlatform` in package functions (e. g. in [rust-hypervisor-firmware](https://github.com/NixOS/nixpkgs/blob/dc13d8a39b4200e768c435db8de2d859d731c9b2/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix) ). As it turned out, these are not aliases, but defined by `splice.nix` and so I did not remove them.

https://github.com/NixOS/nixpkgs/blob/dc13d8a39b4200e768c435db8de2d859d731c9b2/pkgs/top-level/splice.nix#L122

## Things done
```bash
nix build --impure --expr '((import ./. { config.allowAliases = false; }).nixos {
  boot.binfmt.emulatedSystems = ["aarch64-linux"];
}).config.system.build.vm'

nix build --impure --expr '((import ./. { config.allowAliases = false; }).nixos (
  {modulesPath, ...}: {
    imports = [(modulesPath + "/virtualisation/lxc-image-metadata.nix")];
  }
)).config.system.build.metadata'

nix build --impure --expr '((import ./. { config.allowAliases = false; }).nixos {
  virtualisation.vmVariant.virtualisation.tpm.enable = true;
}).config.system.build.vm'

nix build --impure --expr '(import ./. { config.allowAliases = false; }).nixosTests.stub-ld'
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/312169
base-commit: 3eedfcec6b9474372ceca9356905649ffcd38c49
