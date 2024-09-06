From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pam: add serviceDefaults
Date: Fri, 06 Sep 2024 21:14:50 +0000
Message-ID: <340197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340197
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This change addresses a shortcoming of how the PAM module handles setting up service configurations. As it stands now, if you enable certain modules, then that will affect all the default service configurations for all services, with no way of overriding it. This change adds configuration options to set the default option for all services, taking priority over the defaults given by the system configuration.

### Example (`fprintd`):
When you set `services.fprintd.enable = true` in your NixOS config, the `fprintAuth` option is set to `true` by default for *all services*, making fingerprint the preferred PAM method for all services by default. If the goal is simply to disable fingerprint for one service, this is easily accomplished by updating the configuration for that particular service (i.e. `security.pam.services.sudo.fprintAuth = false` for the `sudo` service). If, on the other hand, one only want's `fprintAuth` to be set to `true` for _one_ service, then short of manually setting it to `false` for all the enabled services (infinite recursion cuts short any attempts at making this automatic), there is no way to change the default settings for `fprintAuth` to `false`.

In other words, the only paradigm for setting PAM settings is _opt-out_, and _opt-in_ is not possible.

With the changes in place, one simply sets `security.pam.serviceDefaults.fprintAuth = false;`

### Motive for how it was implemented
The way the `security.pam.serviceDefaults` option is implemented should guarantee complete backwards compatibility with old configurations, with the opt-out paradigm still being the default.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/340197
base-commit: 9fbc08f5ad610e365d9ca12be29f0d2fb6da193d
