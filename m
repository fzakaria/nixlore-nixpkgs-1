From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] electron_30-bin: mark as insecure because it's EOL, electron-source.electron_30: remove as it's EOL
Date: Tue, 22 Oct 2024 21:31:03 +0000
Message-ID: <350549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350549
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**I intend to merge this a week from now, `2024-10-30`, a day before ZHF (see #339153)**

---

A week or so too late but here we go:

This marks the binary variant of `electron_30` as insecure and removes the source build.

`electron_30` reached its end of life on `2024-10-15`, see <https://www.electronjs.org/docs/latest/tutorial/electron-timelines#timeline>.

You may also want to see #335850 from a few weeks ago doing the same thing for `electron_29`.
It provides some context for how this usually works.

At any rate, the following packages are affected by this and need to move to some newer not-yet-EOL `electron` release:

* [x] antares: @hatch01 (#350627)
* [ ] bilibili: @jedsek @kashw2 @Bot-wxt1221
* [ ] deltachat-desktop: @dotlambda (https://github.com/NixOS/nixpkgs/pull/355575)
* [ ] lx-music-desktop: @oosquare
* [ ] morgen: @muscaln @justanotherariel (#350630)
* [x] teams-for-linux: @muscaln @qjoly @chvp @khaneliman (#350497)
* [x] webcord-vencord: @FlafyDev @NotAShelf (#350622)
* [x] ytmdesktop: @cjshearer (#351671)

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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 350549`

---
### `x86_64-linux`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/350549
base-commit: 5a95c26209c2e136ef7da309824f562253b5fd7a
