From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tokyo-night-gtk: unstable-2023-01-17 -> unstable-2023-05-30
Date: Thu, 19 Oct 2023 11:57:37 +0000
Message-ID: <262049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262049
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
[tokyo-night-gtk: refactor and alias to tokyo-night-gtk-packages.full](https://github.com/NixOS/nixpkgs/commit/1e62b5b22ef0d7f0db1e316ae3ae57fb1d1a8b87)

Why do we do this? This package has a LOT of files!
The user may not need some of these themes and icons and the ~100k extra files in them.
Why not just use passthru for these? See: #211340
```console
nix-repl> np = (import /home/mado/Documents/Development/nixpkgs { }).pkgsCross.aarch64-multiplatform
nix-repl> np.__splicedPackages.tokyo-night-gtk ? __spliced                                           
true
nix-repl> np.__splicedPackages.tokyo-night-gtk-packages.full ? __spliced
true
nix-repl> np.__splicedPackages.tokyo-night-gtk-packages.icons.dark ? __spliced
true
nix-repl> np.__splicedPackages.tokyo-night-gtk-packages.themes.dark-b ? __spliced
true
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262049
base-commit: a3987f5122e9070f757bb3d7fe9daf006788efbc
