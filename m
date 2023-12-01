From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] treewide: depend on `shutdown.target` if `DefaultDependencies=no` in almost every case
Date: Fri, 01 Dec 2023 00:17:54 +0000
Message-ID: <271326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271326
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Made almost all systemd service units throughout the NixOS tree that specify [DefaultDependencies=no](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#DefaultDependencies=) [conflict with](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Conflicts=) with and [come before](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Before=) [shutdown.target](https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html#shutdown.target).

@ElvishJerricco:
> I mean it makes sense. Before=sysinit.target means it's trying to be part of sysinit, which is almost always the case for services with DefaultDependencies=no. And the ordering and conflict with shutdown.target is just common sense in case a very early shutdown occurs.

[shutdown.target](https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html#shutdown.target)
>A special target unit that terminates the services on system shutdown.
> Services that shall be terminated on system shutdown shall add Conflicts= and Before= dependencies to this unit for their service unit, which is implicitly done when DefaultDependencies=yes is set (the default).)

The few exceptions: 
1. https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/system/boot/kexec.nix
2. https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/system/boot/shutdown.nix
3. https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/system/boot/systemd/initrd.nix
4. https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/system/boot/systemd/shutdown.nix
5. https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/services/security/haveged.nix

## Related

@nikstur's work on #267982.
1. https://github.com/NixOS/nixpkgs/pull/263203
6. https://github.com/NixOS/nixpkgs/pull/270727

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
GitHub: https://github.com/NixOS/nixpkgs/pull/271326
base-commit: 78720c40b5dcf6daa4682ae7aa4b498af61985ab
