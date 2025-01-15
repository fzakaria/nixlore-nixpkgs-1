From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Calibre fix darwin build
Date: Wed, 15 Jan 2025 06:11:48 +0000
Message-ID: <373940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373940
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is another attempt at getting calibre to work on Darwin, following in the footsteps of draft PR #324666 (by @eliandoran), which itself is based on PR #280559 (by @midchildan). It consists of multiple package updates of calibre's dependencies for Darwin (some from the previous PRs, some added by myself, one from yet another PR that is still in progress) plus an adapted main commit from the previous PRs to fix calibre itself on Darwin.

I would appreciate if @eliandoran and/or @midchildan and the calibre maintainer (@pSub) could take a look. Since the other PRs were somewhat dated and had merge conflicts, I thought it would be best to open a new one. But if you would rather continue one of the old PRs, feel free to do so (and pick from this draft PR whatever you feel suitable).

Specifically, the different commits do the following:
* **commits 1 – 4:** Update of onnxruntime that enables compilation on darwin, cherry picked from PR #364362. Will be dropped once that PR is merged and [reaches master](https://nixpk.gs/pr-tracker.html?pr=364362).
* **commits 5 – 9:** package updates of calibre's dependencies to make them darwin compatible
  * commit 5: Extend sox target platform from linux to unix, cherry picked from draft PR #324666.
  * commit 6: Update of speechd to enable compilation on darwin.
  * commit 7: Update of mbrola to enable compilation on darwin.
  * commits 8 – 9: Fixed packaging issue in macfsevents + jaconv that caused a failure because of a file collision when both were added to a python environment.
* commit 10: main commit fixing calibre, adapted from PR #324666
  * main differences:
    * use new apple-sdk
    * keep pyqt6-webengine (with the additional packaged updates, this seems to work now)
    * remove some more of calibre's tests (see comments in `package.nix`)

I haven't pinged the maintainers of the updated calibre dependencies yet, since I first wanted to hear back from the original PRs' committers. The updates seem al rather minor, but if someone things  (some of) these should be their own PRs, I am happy to extract them.

## Current State on Darwin

So far I only tested the main `calibre` binary on Darwin, which seems to work fine except for some issue seemingly with the wrapper. In particular, starting calibre on Darwin with a my existing calibre library in place creates a new ebook `.calibre-wrapped` with the contents of the calibre run script ([created by calibre during installation](https://github.com/kovidgoyal/calibre/blob/851c826bd88c00c38b8a899bf7d5e9995d7a0f84/setup/install.py#L43-L49)). Also, opening one of the existing books for viewing in the GUI via double clicking opens that book successfully, but seemingly also tries to open the `.calibre-wrapped` book which naturally throws an error.

I have not yet investigated those problems, but will update this description once I did.

For completeness sake: Note that there are also two PRs that aim to bring calibre to Darwin by packaging the prebuilt binaries, see PR #352851 and PR #371442.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/373940
base-commit: 06e6d2459bb30feb64ebed3fcaf6995530a976a7
