From: "lxsameer" <lxsameer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libedit: manually define __STDC_ISO_10646__ to fix the build issue against musl
Date: Sun, 26 Nov 2023 13:54:15 +0000
Message-ID: <270143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270143
X-GitHub-Login: lxsameer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Musl is ISO 10646 compliant but doesn't define __STDC_ISO_10646__ we need to do it ourselves. Without this change, the following build will fail.

```nix
pkgsCross.musl64.libedit.override({ stdenv = pkgs.pkgsCross.musl64.llvmPackages_16.libcxxStdenv; })
```
## Things done


- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I tested the following snippet with and without this patch:

```nix
let
    tmpPkgs = import /path/to/nixpkgs {};
    pkgs = import /path/to/nixpkgs {
        crossSystem = tmpPkgs.lib.systems.examples.musl64; 
in tmpPkgs.pkgsCross.musl64.libedit.override({ stdenv = pkgs.pkgsCross.musl64.llvmPackages_16.libcxxStdenv; })
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/270143
base-commit: 993f056be665a8d4e0b5a85695f931d26bb5dab2
