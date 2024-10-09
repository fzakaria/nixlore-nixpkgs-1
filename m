From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Wed, 09 Oct 2024 21:58:07 +0000
Message-ID: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR integrates Flatpak package management into NixOS configuration. It allows users to specify Flatpak packages in their NixOS configuration, which will be installed, updated, or removed during the system activation phase. There are more options available as shown in the example config.

### New features:
- `services.flatpak.packages`: A list of Flatpak packages to install or update.
- `services.flatpak.removeUnmanagedPackages`: An option to remove Flatpak packages not listed in `packages`.
- `services.flatpak.update.duringBuild`: An option to update Flatpak packages during build.
- `services.flatpak.update.auto`: A set of options for automatic Flatpak packages  update.
- `services.flatpak.remote`: A set of options for setting remote Flatpak repository.

### Example usage:
```nix
{
  services.flatpak = {
    enable = true;
    packages = [ "org.blender.Blender" "net.ankiweb.Anki" ];
    removeUnmanagedPackages = true;
    update = {
      auto = {
        enable = true;
        onCalendar = "weekly";
      };
      duringBuild = false;
    };
    remote = {
      name = "flathub";
      url = "https://flathub.org/repo/flathub.flatpakrepo";
    };
  };
}
```
### Note:
This feature is implemented during the system configuration activation phase rather than the build phase. Initial attempts to implement it in the build phase encountered difficulties due to the fact that Flatpak operations requiring system resources (like D-Bus) not available during the build phase.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/347605
base-commit: 27a5a19682e7e3225367da69de7533900cc04533
