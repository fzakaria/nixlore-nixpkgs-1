From: "daedric" <daedric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Stirling 0.33.1 -> 0.43.1 and minor improvments
Date: Sun, 09 Feb 2025 15:36:56 +0000
Message-ID: <380655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380655
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrades Stirling-PDF to 0.43.1.

## Things done
- Upgraded programs to 0.43.1
- Depends on a LibreOffice version that does not check dbus (required to run as a service without a logged-in user)
  - I tried to set the lingering option on the user, but I could not get the DBUS information properly passed so it still tried to create the dbus dir in the state directory unsuccessfully. It felt ok to take this path, esp considering NixOS does not expose a proper way to set the lingering options on users.
- Removed the Dynamic user from systemd unit;
- Create a stirling-pdf user
- Allowed the Stirling directory to be updated (Stirling-pdf can take files externally added in its customFiles directory to avoid users to always upload them. For instance signatures, stamps, etc.)

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).



I'm successfully running this version of Stirling on a private Ampere VPS.
~~There are still issues with LibreOffice that I can't explain yet (segfault), and if I find them before this gets merged, I'll add the fixes. In any case, this is a step closer to have it properly working.~~
Please let me know how I can improve this contribution since it is my first :)

cc @TomaSajt since you're the maintainer :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380655
base-commit: eb4e6111aad2220874f2dd0305a10b11ec262996
