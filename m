From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] feat: Add catchuptvandmore and dependencies
Date: Sun, 22 Oct 2023 09:14:31 +0000
Message-ID: <262693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262693
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Hello :wave: ,

I've been working on packaging [Catchup TV And More](https://github.com/Catch-up-TV-and-More/plugin.video.catchuptvandmore) for Kodi and all it's dependencies. I've made some progress but I'm looking for some help/guidance.

1. First of all, I've seen some Kodi packages having:
```
  passthru = {
    pythonPath = "lib";
    updateScript = addonUpdateScript {
      attrPath = "kodi.packages.arrow";
    };
  };
```
but not all of them. I couldn't find any documentation (In both Nixpkgs or Kodi wiki): when is `passthru` needs to be used (for either `pythonPath` or `updateScript`?

2. Catchup TV And More gets installed on Kodi but fails on launch, I couldn't find anything in `~/.kodi/temp/kodi.log`, is there a good way to debug this?

3. So far, the only meaningful information I found was looking at the `dependencies` list in Kodi, where some of the dependencies I packaged are correctly picked-up, while some others are considered not available.

Thank you for any help you might provide,

## Notifications

Kodi maintainers (let me know if it's not the right way to ask for review :pray: ):
@aanderse
@cpages
@edwtjo
@minijackson
@peterhoeg
@sephalon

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262693
base-commit: 23203f8e124b243a7de38cb39e744a1dc0cb0cd8
