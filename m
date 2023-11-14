From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] authenticator-rs: init at 0.7.6
Date: Tue, 14 Nov 2023 05:35:44 +0000
Message-ID: <267371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267371
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

[authenticator-rs](https://github.com/grumlimited/authenticator-rs) is a TOTP-MFA application written in Rust and GTK3.

It is currently packaged as a .deb, an .rpm, and is in the [AUR](https://aur.archlinux.org/packages/authenticator-rs-bin).

### Main view

![authenticator-rs](https://github.com/grumlimited/authenticator-rs/blob/master/data/screenshots/screenshot1.png?raw=true "Main view")
![authenticator-rs](https://github.com/grumlimited/authenticator-rs/blob/master/data/screenshots/screenshot2.png?raw=true "Main view")

### Group editing

![authenticator-rs](https://github.com/grumlimited/authenticator-rs/blob/master/data/screenshots/screenshot3.png?raw=true "Group editing")

### Account editing

![authenticator-rs](https://github.com/grumlimited/authenticator-rs/blob/master/data/screenshots/screenshot4.png?raw=true "Account editing")

### Importing and exporting

Using `yaml` format

    ---
    - name: group name
      url: bbc.co.uk
      entries:
        - label: Account 1
          secret: secret code

![authenticator-rs](https://github.com/grumlimited/authenticator-rs/blob/master/data/screenshots/screenshot5.png?raw=true "Importing")

## Things done

Packaging this application was a little more challenging than I expected.

* The version numbers in the repository didn't match the version numbers in the metadata. The metadata was 0.1 and 0.0.1; the repository is 0.7.6.

* Two tests make use of the network.

* The install process uses a hand-written Makefile that baked in assumptions about `/usr`. It also re-compiled the source.

I also decided to strip "RS" from the `.desktop` name, as it didn't add anything to the functionality of the application.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267371
base-commit: 45846876f3dfca8171a27eaa71e3950e5a23bdd9
