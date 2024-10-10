From: "Rot127" <Rot127@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Rizin/Cutter: Add patch to disable PCRE2 JIT.
Date: Thu, 10 Oct 2024 09:15:14 +0000
Message-ID: <347699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347699
X-GitHub-Login: Rot127
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @Mic92

Multiple users reported problems **likely** related to PCRE2 JIT.

See: https://github.com/rizinorg/cutter/issues/3220 https://github.com/rizinorg/cutter/issues/3328

It seems to be related to:
- https://github.com/NixOS/nixpkgs/issues/300056
- https://github.com/NixOS/nixpkgs/pull/300565

The thing is, I cannot not test it. Because a simple build fails due to some dependency issues as it looks like. And I struggle to find time for it. Is there an easy fix? Then I can try it again.
```
> nix-build -E 'with import <nixpkgs> {}; callPackage ./nixpkgs-rizin-pcre2-jit/pkgs/development/tools/analysis/rizin/cutter.nix {}'
error:
       … while calling the 'abort' builtin
 
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/customisation.nix:269:13:
 
          268|        # which is especially relevant with allowAliases = false
          269|        else abort "lib.customisation.callPackageWith: ${error}";
             |             ^
          270|
 
       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "qt5compat" at /home/user/nixpkgs-rizin-pcre2-jit/pkgs/development/tools/analysis/rizin/cutter.nix:11'
```
Rizin was updated to PCRE 10.44 directly after the release though. But I think it is not yet part of Cutter 2.3.4.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/347699
base-commit: e9173aa7966c4439430e555c27a6326073ce3644
