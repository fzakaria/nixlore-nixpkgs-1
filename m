From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] electron_29-bin: mark as insecure because it's EOL, electron-source.electron_29: remove as it's EOL
Date: Mon, 19 Aug 2024 16:14:57 +0000
Message-ID: <335850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335850
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`electron_29` will be EOL tomorrow (2024-08-20), as per <https://www.electronjs.org/docs/latest/tutorial/electron-timelines>.

Packages that depend on `electron_29` and as such will require the user to opt-into the `knownVulnerabilities`.

- [ ] `antares`: @hatch01 https://github.com/NixOS/nixpkgs/pull/335924
- [x] `bitwarden-desktop`: @amarshall https://github.com/NixOS/nixpkgs/pull/337164
- [ ] `breitbandmessung`: @B4dM4n
- [x] `heroic`: @aidalgol #335737
- [ ] `kuro`: @LostAttractor
- [x] `morgen`: @justanotherariel #336026
- [ ] `passky-desktop`: @akkesm
- [ ] `teams-for-linux`: @muscaln @qjoly @chvp https://github.com/NixOS/nixpkgs/pull/337868
- [x] `webcord-vencord`: @FlafyDev @NotAShelf https://github.com/NixOS/nixpkgs/pull/335876

Related: #333907

## Things done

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/335850
base-commit: 1f9b3bbe176e386f6d91cf5574bc2492a1c6bbbc
