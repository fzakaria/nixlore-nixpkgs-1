From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lanraragi: 0.8.90 -> 0.9.0
Date: Sun, 05 Nov 2023 13:53:41 +0000
Message-ID: <265661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265661
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR updates the `lanraragi` package to the `0.9.0` version.

I added new perl dependencies.

I moved all perl dependencies directly into `buildInputs`
(because of this the git diff is a bit weird.)

I also fixed the Darwin build: cpanminus's shebang didn't work for some reason, so now it is explicitly called with `perl` as its interpreter

I updated the patch to `install.ps` to remove the use of cpanminus in the script.
Instead, `cpanm` is run before running the script (it's just there to detect missed dependencies)

I added a bit more types of characters into the password nixos tests, just to make sure it can take special characters. (The redis pass cannot have special chars though)

I also made some changes of how the secrets are passed around, but it's essentially the same as before.

I added a helper script to `$out/bin/helpers` (maybe there's a better place?) which generates a hash from a password. Previously, the nixos module was doing this itself, but I think this is slightly better.

I made it so that the program can run without needing the user to create lrr.conf for themselves. It will now copy the default config file from the store to the working directory if the file doesn't exist yet.

I included some patches which fix a few broken things.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/265661
base-commit: eb9abdb1db6b2ac88dbf305b317f3b6a27836c5d
