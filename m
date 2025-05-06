From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild-ng: improve error message on CalledProcessError
Date: Tue, 06 May 2025 22:18:26 +0000
Message-ID: <404765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404765
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit improves readability of error messages by making a Path object a string and by joining all arguments. It only changes formatting when `--verbose` or `--debug` is not being used, since those flags are supposed to be used when debugging issues so it is better to have the raw exception instead.

Replaces #402997.

Before:
```
❯ sudo nixos-rebuild switch
[sudo] password for thiagoko:
building the system configuration...
evaluating derivation 'git+file:///etc/nixos#nixosConfigurations."sankyuu-nixos".config.system.build.topleveactivating the configuration...
showing changes compared to /run/current-system...
<<< /run/current-system
>>> /nix/store/3b8qw8z4g103z4lv6xlickjrnpglxx72-nixos-system-sankyuu-nixos-25.11.20250624.30a61f0
No version or selection state changes.
Closure size: 3667 -> 3667 (13 paths added, 13 paths removed, delta +0, disk usage +152B).
setting up /etc...
reloading user units for thiagoko...
restarting sysinit-reactivation.target
reloading the following units: dbus-broker.service
restarting the following units: polkit.service
Failed to reload dbus-broker.service
the following new units were started: libvirtd.service, NetworkManager-dispatcher.service
Command '['systemd-run', '-E', 'LOCALE_ARCHIVE', '-E', 'NIXOS_INSTALL_BOOTLOADER', '--collect', '--no-ask-password', '--pipe', '--quiet', '--service-type=exec', '--unit=nixos-rebuild-switch-to-configuration', PosixPath('/nix/store/3b8qw8z4g103z4lv6xlickjrnpglxx72-nixos-system-sankyuu-nixos-25.11.20250624.30a61f0/bin/switch-to-configuration'), 'switch']' returned non-zero exit status 4.
```
After:
```
❯ sudo ~/Projects/nixpkgs/result/bin/nixos-rebuild-ng switch
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
activating the configuration...
Failed to run activate script
reloading user units for thiagoko...
restarting sysinit-reactivation.target
reloading the following units: dbus-broker.service
restarting the following units: polkit.service
Failed to reload dbus-broker.service
the following new units were started: NetworkManager-dispatcher.service
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/cm2kcprfvnb0p1qgnbwmcgqxk98jy3x3-nixos-system-sankyuu-nixos-25.11.20250624.30a61f0/bin/switch-to-configuration switch' returned non-zero exit status 4.
```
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404765
base-commit: 3a1f517d252056955bf79f888da019d99bb719a6
