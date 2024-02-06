From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stripzip-rs: init at 0.0.2, canonicalize-jars-hook: use stripzip-rs, canonicalize-jar: remove
Date: Tue, 06 Feb 2024 20:34:03 +0000
Message-ID: <286805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286805
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Tracking issue: https://github.com/NixOS/nixpkgs/issues/278518
Alternative to: https://github.com/NixOS/nixpkgs/pull/278322

This PR adds 1 package: `stripzip-rs`
Homepage: https://github.com/TomaSajt/stripzip-rs
Releases: https://github.com/TomaSajt/stripzip-rs/releases

`stripzip-rs` is a rust package created by me as a replacement for the current `canonicalize-jar` functionality.

The tool can be used to strip most metadata out of a ZIP file (e.g. a `.jar` file)

To build and test out the packages using `canonicalize-jars-hook` you can run this:
```
nix shell .#{trimmomatic,jpsxdec,dayon,calcoo,javacc,pattypan,ili2c,jdepend,jasmin,abcl,javaCup,swt}
```
(`prismlauncher` also uses the hook, but that has a longer build time)

This PR removes the original `canonicalize-jar` script.

This shouldn't really cause any issues as not many people have been using `canonicalize-jars-hook` anyways, and among those, who did, I only found [1 place](https://github.com/TawasalMessenger/jdk-flake/blob/master/build/jtreg.nix) which used `canonicalize-jar` instead of `canonicalize-jars-hook`

---
Out of scope of the PR:
Maybe a better name should be chosen for `canonicalize-jars-hook`.
- `stripJarsHook`
- `stripJavaArchivesHook` (maybe `.war` files could also be matched by default)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/286805
base-commit: 61f4674f2982d255254e6469858fb8d5a297f359
