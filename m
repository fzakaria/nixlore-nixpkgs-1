From: "bartman" <bartman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] silence the noBrokenSymlinks during lldb build
Date: Sun, 09 Feb 2025 16:42:26 +0000
Message-ID: <380669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380669
X-GitHub-Login: bartman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a small change to the `lldb` build that adds `fixupPhase` which is complaint with the `noBrokenSymlinks` check.

Before this change the behaviour was:
```
$ nix build 'nixpkgs#lldb'
...
error: builder for '/nix/store/f5jskhf9m14bgwwpdzfy4h2v9jklazs8-lldb-19.1.7.drv' failed with exit code 1;
       last 10 log lines:
       > patching script interpreter paths in /nix/store/n7qjwgnyvkyjg93fq5rvyk5n74rl9g2s-lldb-19.1.7-dev
       > shrinking RPATHs of ELF executables and libraries in /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib
       > shrinking /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib/lib/liblldbIntelFeatures.so.19.1
       > shrinking /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib/lib/liblldb.so.19.1.7
       > checking for references to /tmp/nix-build-lldb-19.1.7.drv-0/ in /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib...
       > patching script interpreter paths in /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib
       > stripping (with command strip and flags -S -p) in  /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib/lib
       > rewriting symlink /nix/store/m2a55zmrdafavxcwqn1grbmivsbs9ag0-lldb-19.1.7/share/vscode/extensions/llvm-org.lldb-dap-0.2.0/bin/lldb-dap to be relative to /nix/store/m2a55zmrdafavxcwqn1grbmivsbs9ag0-lldb-19.1.7
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib/lib/python3.12/site-packages/lldb/lldb-argdumper points to a missing target /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib/bin/lldb-argdumper
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/f5jskhf9m14bgwwpdzfy4h2v9jklazs8-lldb-19.1.7.drv'.
```
as mentioned here: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2645944815

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/380669
base-commit: a9848ba3264b86e78dc70a03ba8d87f212cd160d
