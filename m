From: "zevisert" <zevisert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dive: 0.12.0 -> 0.13.0
Date: Sat, 22 Mar 2025 00:28:46 +0000
Message-ID: <391981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391981
X-GitHub-Login: zevisert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Also removes unneccessary patches that have been merged upstream
- Tested the build result using:
  ```console
  $ nix-build -A dive
  ...
  Running phase: installPhase
  Running phase: fixupPhase
  shrinking RPATHs of ELF executables and libraries in /nix/store/r1kk9r9m5rzwvbdxjc30493k0cbfcglc-dive-0.13.0
  shrinking /nix/store/r1kk9r9m5rzwvbdxjc30493k0cbfcglc-dive-0.13.0/bin/dive
  checking for references to /build/ in /nix/store/r1kk9r9m5rzwvbdxjc30493k0cbfcglc-dive-0.13.0...
  patching script interpreter paths in /nix/store/r1kk9r9m5rzwvbdxjc30493k0cbfcglc-dive-0.13.0
  stripping (with command strip and flags -S -p) in  /nix/store/r1kk9r9m5rzwvbdxjc30493k0cbfcglc-dive-0.13.0/bin
  /nix/store/r1kk9r9m5rzwvbdxjc30493k0cbfcglc-dive-0.13.0
  
  $ # image.tar obtained from https://github.com/wagoodman/dive/issues/507 (a broken repro for dive 0.12.0)
  $ /nix/store/r1kk9r9m5rzwvbdxjc30493k0cbfcglc-dive-0.13.0/bin/dive --source docker-archive /tmp/image.tar 
  Image Source: docker-archive:///tmp/image.tar
  Extracting image from docker-archive... (this can take a while for large images)
  Analyzing image...
  Building cache...
  ## Confirmed dive runs normally (it's a fullscreen terminal application)
  ```
Dive had started to seem like it was a dead project, but the owner came back and worked with a fork maintainer to upstream the work from the leading fork. That work resulted in wagoodman/dive#570 - with 0.13.0 released today. Thank you @wagoodman!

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391981
base-commit: be7ff134cb080ce960bc3bad362d76e6b59b5744
