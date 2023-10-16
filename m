From: "tomeon" <tomeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] `loginctl` user lingering configuration revisited
Date: Mon, 16 Oct 2023 04:06:01 +0000
Message-ID: <261319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261319
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Follow-up to #260248 (and related to #3702).  The main goal is to address the concerns expressed in [this review comment](https://github.com/NixOS/nixpkgs/pull/260248#discussion_r1359637530); namely, that user lingering settings should be left alone when `users.mutableUsers` is enabled.

Questions for reviewers:

1. Error handling in `update-users-groups.pl`.  This script warns, but does not abort, if something goes wrong with enabling or disabling lingering (e.g. failure to create or remove files under `/var/lib/systemd/linger`) (at least, this is true when using the fallback implementations of `do{En,Dis}ableLinger`).  Should these warnings be promoted to fatal exceptions?
2. Does it make sense to have fallback implementation of `do{En,Dis}ableLinger`?  IIUC `/run/booted-system/sw/bin/loginctl` is not guaranteed to exist when the relevant activation script runs.
3. Is `/run/booted-system/sw/bin/loginctl` the correct choice of `loginctl` path?  Should `update-users-groups.pl` instead use (for instance) `${pkgs.systemd}/bin/loginctl`?

Note that I incorporated the user lingering management implementation into `update-users-groups.pl` because this makes it easy to detect whether a given user account is newly-created or not, and thereby determine whether it is okay to touch the user's lingering setting when `users.mutableUsers` is enabled.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`) (kinda sorta non-applicable, though I did test the functionality of the executable [`update-users-groups.pl`])
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261319
base-commit: cb97c2be9ce0bedbef5169d3defd485a21a34da7
