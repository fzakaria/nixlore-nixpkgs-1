From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pcaudiolib, espeak-ng: fix darwin builds
Date: Sun, 15 Oct 2023 20:36:37 +0000
Message-ID: <261272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261272
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I'm not certain touching ChangeLog is the "right" fix for that issue, but I do see some other packages doing the same.  Some of these do it globally, but I've gone back and limited this change to Darwin here since it seemed to be working on Linux without this.
- nixpkgs-review for x86_64-linux wanted to do 179 builds including hefties like chromium that took way more disk space than I have available; I just ran a small slice:

    Result of `nixpkgs-review pr 261272` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

      12 packages built:

- espeak-ng
- espeakup
- goldendict-ng
- normcap
- normcap.dist (normcap.dist.dist)
- pcaudiolib
- phonemizer
- phonemizer.dist (phonemizer.dist.dist)
- rhvoice
- syncplay
- tts
- tts.dist (tts.dist.dist)

- Result of `nixpkgs-review pr 261272` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

      15 packages marked as broken and skipped:

- arcanPackages.arcan
- arcanPackages.xarcan
- calibre
- dasher
- goxlr-utility
- phonemizer
- phonemizer.dist
- piper-train
- piper-train.dist
- python310Packages.phonemizer
- python310Packages.phonemizer.dist
- python311Packages.phonemizer
- python311Packages.phonemizer.dist
- rhvoice
- unbook

      15 packages built:

- espeak (arcanPackages.espeak ,espeak-ng)
- chickenPackages_5.chickenEggs.espeak
- gruut (python310Packages.gruut)
- gruut-ipa (python310Packages.gruut-ipa)
- gruut-ipa.dist (python310Packages.gruut-ipa.dist)
- gruut.dist (python310Packages.gruut.dist)
- pcaudiolib
- python310Packages.piper-phonemize
- python310Packages.piper-phonemize.dist
- python311Packages.gruut
- python311Packages.gruut-ipa
- python311Packages.gruut-ipa.dist
- python311Packages.gruut.dist
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist

## Things Done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/261272
base-commit: 1f3eaa409311553c204cf73dfc0b027f352e77d4
