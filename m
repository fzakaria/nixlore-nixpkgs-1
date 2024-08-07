From: "abread" <abread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python31{1,2}Packages.subliminal: 2.1.0 -> 2.2.1, python31{1,2}Packages.enzyme: 0.4.1 -> 0.5.2, python31{1,2}Packages.pysubs2: 1.6.1 -> 1.7.3
Date: Wed, 07 Aug 2024 21:47:48 +0000
Message-ID: <333098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333098
X-GitHub-Login: abread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updates subliminal from 2.1.0 to 2.2.1 ([changelog](https://github.com/Diaoul/subliminal/releases)), unbreaking it in the process (the JSON decoder errors mentioned in the derivation's comments are no longer present, and I successfully downloads subtitles with it).
This update changes the supported providers (added `opensubtitlescom`, `gestdown`, `tmdb`; removed `thesubdb`, `argenteam`, `shooter`, `legendastv`).
I don't think it warrants inclusion in the release notes because I expect most people to just use the default option of searching all available providers to find subtitles and the removed providers were removed due to going down.

Additionally, this update required updating some dependencies. Thus, this PR also updates:
- enzyme from 0.4.1 to 0.5.2 ([changelog](https://github.com/Diaoul/enzyme/releases)), which seems to only change the supported Python versions (drops support for Python <3.8, adds support for Python 3.12)
- pysubs2 from 1.6.1 to 1.7.3 ([changelog](https://github.com/tkarabela/pysubs2/blob/1.7.3/docs/release-notes.rst)), which seems to not have any breaking changes apart from dropping support for Python <3.8

Furthermore, the new `pysubs2` broke `ffsubsync`: it used an old `versioneer.py` that prevented it from detecting its dependencies properly. The fix is applied in this PR: it was [already available upstream](https://github.com/smacke/ffsubsync/commit/de75bdbfe846b3376f8c0bcfe2e5e5db82d7ff20) but unreleased, so this PR applies that patch, which is meant to provide Python 3.12 support.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- **N/A(?)** Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- Tested basic functionality of all binary files (usually in `./result/bin/`)
  * [x] pysubs2
  * [x] subliminal
  * [ ] ffsubsync -- not tested, but not expected to break (minimal dependency update, minimal changes to build process)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - **N/A(?)** (Package updates) Added a release notes entry if the change is major or breaking
  - **N/A** (Module updates) Added a release notes entry if the change is significant
  - **N/A** (Module addition) Added a release notes entry if adding a new NixOS module
- [?] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333098
base-commit: 7b81395d99201e90e73b873f2609ca7e7b255db5
