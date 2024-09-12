From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Input-leap wayland support
Date: Thu, 12 Sep 2024 17:29:51 +0000
Message-ID: <341425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341425
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

update to input-leap and libportal as well as changes to qt6.
After those changes, I was able to start input-leap on wayland. Unfortunately I'm running KDE 6.0 which does not implement the necessary interface. 6.1 will do:
```
 ./result/bin/input-leaps -f --debug DEBUG --name sol --disable-client-cert-checking -c test.conf --address :24800
[2024-09-12T15:29:52] DEBUG: opening configuration "test.conf"
[2024-09-12T15:29:52] DEBUG: configuration read successfully
[2024-09-12T15:29:52] DEBUG: adopting new buffer
[2024-09-12T15:29:52] DEBUG: adopting new buffer
[2024-09-12T15:29:52] DEBUG: opened display
[2024-09-12T15:29:52] NOTE: clipboard sharing is disabled
[2024-09-12T15:29:52] DEBUG: GLib thread running
[2024-09-12T15:29:52] DEBUG: Setting up the InputCapture session
[2024-09-12T15:29:52] DEBUG: Session ready
[2024-09-12T15:29:52] ERROR: Failed to initialize InputCapture session, quitting: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.InputCapture” on object at path /org/freedesktop/portal/desktop
started server (IPv4/IPv6), waiting for clients
[2024-09-12T15:29:52] DEBUG: event queue is ready
[2024-09-12T15:29:52] DEBUG: add pending events to buffer
[2024-09-12T15:29:52] DEBUG: Shutting down GLib thread
[2024-09-12T15:29:52] DEBUG: add pending events to buffer
[2024-09-12T15:29:52] DEBUG: event queue is ready
[2024-09-12T15:29:52] DEBUG: screen "sol" shape changed
[2024-09-12T15:29:52] DEBUG: closed display
[2024-09-12T15:29:52] DEBUG: adopting new buffer
[2024-09-12T15:29:52] DEBUG: discarding 1 event(s)
[2024-09-12T15:29:52] NOTE: stopped server
```
Previously not even the correct libportal function was called.
## Things done

libportal: 0.7.1 -> 0.8.1
* libportal-qt6 variant
input-leap: update to 2024-08-01
* change to qt6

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/341425
base-commit: b6050e73492a4d129b5fd3cb757804a918a9665e
