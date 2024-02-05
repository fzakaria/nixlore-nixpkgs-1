From: "jonathan-conder" <jonathan-conder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Mon, 05 Feb 2024 23:19:28 +0000
Message-ID: <286587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This changes the `gdm-autologin` PAM service to enable the [`pam_systemd_loadkey`](https://www.freedesktop.org/software/systemd/man/latest/pam_systemd_loadkey.html) module, which was [recently added to systemd](https://github.com/systemd/systemd/releases/tag/v255):

> This module is intended to be used when you use LUKS with a passphrase, enable autologin in the display manager, and want to unlock Gnome Keyring / KDE KWallet automatically.

To be conservative I've only enabled it if the `systemd` version is new enough, and the user has opted into a systemd-based initrd (to my knowledge the traditional scripts don't use `systemd-ask-password` so the module won't work anyway). These checks probably aren't needed, but I've only tested it on a system which has all these things.

I found it was also necessary to add `pam_gnome_keyring` to the `auth` section. This appears to be undocumented, but if you look at [the code](https://gitlab.gnome.org/GNOME/gnome-keyring/-/blob/42.1/pam/gkr-pam-module.c?ref_type=tags), `pam_sm_open_session` only looks at `gkr_system_authtok`, which is set by `pam_sm_authenticate` from `PAM_AUTHTOK` (which in turn is set by `pam_systemd_loadkey`). The `display-manager.service` logs now look like this:
```
gdm-autologin][1571]: gkr-pam: unable to locate daemon control file
gdm-autologin][1571]: gkr-pam: stashed password to try later in open session
gdm-autologin][1571]: pam_unix(gdm-autologin:session): session opened for user me(uid=1000) by (uid=0)
gdm-autologin][1571]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
```
Following the docs, I initially set:
```
systemd.services.display-manager.serviceConfig.KeyringMode = "inherit";
```
This turned out to be unnecessary.

My testing was done on [another branch](https://github.com/jonathan-conder/nixpkgs/tree/pam_systemd_loadkey_test) which is based on `nixos-unstable` rather than `master`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/286587
base-commit: a4b56f9941b41ab6520767823dea941b6b9162eb
