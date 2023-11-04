From: "davidstritzl" <davidstritzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpv: sign darwin bundle executable
Date: Sat, 04 Nov 2023 21:36:45 +0000
Message-ID: <265529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265529
X-GitHub-Login: davidstritzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Sign the application bundle executable on Darwin as is described [here](https://github.com/mpv-player/mpv/wiki/Compiling-distro-releases-for-macOS). This fixes the application exiting immediately after launch via application bundle on macOS 14 (#261072).

## Things done

The application bundle executable is now signed using `sigtool` on darwin.

Before this change, the bundle executable (`mpv-bundle`) was a symlink to `mpv` (inside the bundle). However, as symlinks cannot be signed, the symlink and the binary are now swapped around: i.e. `mpv` is now symlinked to `mpv-bundle`. The wrapper on darwin has been changed to use `mpv-bundle` instead of `mpv`, as `wrapProgram` does not work with symlinks.

The mentioned changes only apply to the application bundle on darwin; other platforms and executables (e.g. `/bin/mpv`) are not affected.

`mpv` and `mpv-bundle` were tested on aarch64-darwin (macOS 14) for, both, wrapped and unwrapped versions.

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
  - `hydrus`, `hydrus.doc` and `tomato-c` fail to build, but I'm pretty sure these are not related.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc: @doronbehar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/265529
base-commit: bea389de37abfab60ccb212caaaa6e428be5403b
