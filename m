From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] hyprland-qt-support: init at 0.1.0; hyprpolkitagent: add missing hyprland-qt-support dependency; hyprsysteminfo: init at 0.1.3
Date: Tue, 28 Jan 2025 18:21:57 +0000
Message-ID: <377603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377603
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
Was setting up hyprpolkitagent and saw runtime error because of missing dependency.

Before:
```bash
 Adding new listener  PolkitQt1::Agent::Listener(0x33c564b0) for  0x33c56ea0
 Listener adapter polkit_qt_listener_initiate_authentication
 GSimpleAsyncResult: 0x341eb8d0
 polkit_qt_listener_initiate_authentication callback for  0x33c56ea0
 QQmlApplicationEngine failed to load component
 qrc:/qt/qml/hpa/qml/main.qml: module "org.hyprland.style" is not installed
 REQUEST
 cancelled_cb for  0x33c56ea0
 Listener adapter polkit_qt_listener_initiate_authentication_finish
 polkit_qt_listener_initiate_authentication_finish callback for  0x33c56ea0
```
After:
```bash
./result/libexec/hyprpolkitagent
New PolkitAgentListener  0x1ecaea0
Adding new listener  PolkitQt1::Agent::Listener(0x1eca4b0) for  0x1ecaea0
Listener adapter polkit_qt_listener_initiate_authentication
GSimpleAsyncResult: 0x246f0d0
polkit_qt_listener_initiate_authentication callback for  0x1ecaea0
> New authentication session
Spawning qml prompt
REQUEST
> PKS request: Password:  echo: false
Got result from qml: auth:**PASSWORD**
COMPLETED
> PKS completed: Auth successful
> finishAuth: Gained auth, cleaning up.
Listener adapter polkit_qt_listener_initiate_authentication_finish
polkit_qt_listener_initiate_authentication_finish callback for  0x1ecaea0
```
![image](https://github.com/user-attachments/assets/e986a5d1-f11a-4af7-bf01-40079dc8618e)

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/377603
base-commit: 22f3a8081a532f9188baaebd8dc297a148cdad67
