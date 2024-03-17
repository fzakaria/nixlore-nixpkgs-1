From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] add stripJavaArchivesHook and use treewide
Date: Sun, 17 Mar 2024 01:15:16 +0000
Message-ID: <296549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296549
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Tracking issue: https://github.com/NixOS/nixpkgs/issues/278518

Supersedes https://github.com/NixOS/nixpkgs/pull/278322
Supersedes https://github.com/NixOS/nixpkgs/pull/286805 (pretty similar to this, but would add a new package)
Supersedes https://github.com/NixOS/nixpkgs/pull/294516

This is my 3rd (or 4th) and hopefully final attempt at making a setup-hook, which can be used to strip all `.jar` files from their timestamps.
This time I didn't have to do a lot of work because it turns out the `strip-nondeterminism` package already handles everything I wanted to do.

This PR has 5 commits:
- Update and rename the hook, replacing `canonicalize-jars-hook` (added as an alias)
- Make existing packages using `canonicalize-jars-hook` use the non-alias name for the hook
- Migrate all previous attempts at java determinism, which didn't use `canonicalize-jars-hook`
(I only did the `ant` ones. `maven` and `gradle` might be in another PR as those are a bit different)
- Migrate a non-`ant` package too
- Update the java section of the nixpkgs docs
```sh
# Shorter builds
nix build .#{bisq-desktop,calcoo,mkgmap,mkgmap-splitter,pattypan,dayon,jameica,trimmomatic,jasmin,freetts,javaCup,hydraAntLogger,swt,jdepend,javacc,jpsxdec,ili2c,fop}
# Longer builds
nix build .#{jogl,abcl,prismlauncher-unwrapped}

# Run the commands again with the `--rebuild` flag to check for determinism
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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/296549
base-commit: 03cce5618f73780156c6cf2b98619d5efd558cee
