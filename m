From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Sat, 09 Mar 2024 15:08:05 +0000
Message-ID: <294516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is a followup cleanup to the changes listed in https://github.com/NixOS/nixpkgs/issues/278518
After realizing, that `canonicalize-jars-hook` was a bit broken and realizing that [almost every major way of packaging java apps has a builtin solution for determinism](https://github.com/NixOS/nixpkgs/issues/278518#issuecomment-1934535129) I decided that it was better to move away from `canonicalize-jars-hook`.

This PR modifies every `ant` package using `canonicalize-jars-hook` and some others which might have a similar fix in place to use the newly added `patchAntBuildfilesHook`.

I haven't added this to all `ant`-based packages, because I want to create separate PRs for them.

Note that there are two remaining packages using `canonicalize-jars-hook`: `prismlauncher` and `swt`. These cannot be migrated over, because they use the `jar` command directly.
```sh
# Shorter builds
nix build .#{calcoo,mkgmap,mkgmap-splitter,pattypan,dayon,jameica,trimmomatic,jasmin,freetts,javaCup,hydraAntLogger,jdepend,javacc,jpsxdec,ili2c,fop}
# Longer builds
nix build .#{openrocket,jogl,processing,abcl}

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/294516
base-commit: 1c30e585f2a4f43eefa8845d05e967b47918eaa7
