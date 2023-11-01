From: "tgi74" <tgi74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bellepoule: init at 5.5
Date: Wed, 01 Nov 2023 12:18:48 +0000
Message-ID: <264799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264799
X-GitHub-Login: tgi74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Hello hello, this PR adds the package `bellepoule`, an open-source fencing tournaments management software.

You can find the homepage over here: http://betton.escrime.free.fr/fencing-tournament-software/en/bellepoule/index.html
as well as the git repository over here: https://launchpad.net/bellepoule/

This software comes in 2 main parts:
- `bellepoule-supervisor`: the main software, used to manage the course of competition.
- `bellepoule-marshaller`: an additional software (used in conjunction with supervisor), used by referee dispatchers to assign matches to available tracks & referees.
- `bellepoule-backend`: binary used by supervisor & marshaller for LAN communication on port 35830-35835 (including with the SmartPoule smartphone app).

This is my first contribution in nixpkgs, don't hesitate to request changes. :slightly_smiling_face:

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264799
base-commit: 88c3f43df17d36671344bdf7e166c05baf3d27ef
