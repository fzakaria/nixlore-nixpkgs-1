From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nemo-seahorse: init at 6.4.0
Date: Wed, 12 Feb 2025 09:32:57 +0000
Message-ID: <381413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381413
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/nemo-extensions/tree/master/nemo-seahorse

I tried to implement it using:
```nix
{ pkgs, ... }:
let
  nemo-seahorse = (pkgs.callPackage ./nemo-seahorse.nix { });
in
{
  environment.systemPackages = [
    (pkgs.nemo-with-extensions.override {
      extensions = [ nemo-seahorse ];
    })
  ];
  programs.seahorse.enable = true;
  services.xserver = {
    # https://github.com/NixOS/nixpkgs/issues/33277
    desktopManager.gnome.extraGSettingsOverridePackages = [
      pkgs.nemo
      nemo-seahorse
    ];
  };
}
```
But when trying to use the extension (open nemo in terminal to see logs) the following error appears:
```
EXEC: nemo-seahorse-tool --sign 'file:///home/user/test'
(nemo-seahorse-tool:56518): GLib-GIO-ERROR **: 10:29:23.841: Settings schema 'org.nemo.plugins.seahorse' is not installed
```
After a reboot I get:
```
EXEC: nemo-seahorse-tool --sign 'file:///home/nicof2000/TODO'

** (nemo-seahorse-tool:4362): WARNING **: 19:53:03.281: dbus call to list keys failed: The name org.gnome.seahorse was not provided by any .service files

** (nemo-seahorse-tool:4362): WARNING **: 19:53:03.284: dbus call to list keys failed: The name org.gnome.seahorse was not provided by any .service files

(nemo-seahorse-tool:4362): GLib-GIO-ERROR **: 19:53:03.284: Settings schema 'org.gnome.seahorse.recipients' is not installed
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

closes https://github.com/NixOS/nixpkgs/issues/385631

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381413
base-commit: 5740c4f2eacea4aebe533849fc30529b2ef1ae10
