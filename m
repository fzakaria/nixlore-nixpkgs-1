From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: warn about duplicate programs in PATH
Date: Mon, 22 Jul 2024 10:02:48 +0000
Message-ID: <329117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329117
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

When adding packages to build inputs, multiple packages may provide the same program. This is not always intentional, e.g. for Darwin, adding cctools package partially overrides tools from stdenv’s cc attribute (that is provided to derivations as a default native build input and hence is lower on the search path). Note that we don’t currently set CC/AR/etc to absolute paths.

This change adds checks right after the PATH is constructed in stdenv’s setup.sh to warn about duplicate programs on the PATH search path.

Example output
```console
$ PATH= $(type -P nix) develop --file . gcc

$ _checkDuplicateProgramsInUnixPATH
WARNING: final PATH contains 2 instances of patchelf executable (the first is /nix/store/3928df2h57zwvm6gxin5iswwdhdfmxal-patchelf-0.15.0/bin/patchelf)
WARNING: final PATH contains 2 instances of xz executable (the first is /nix/store/d1ycvz1j109k5i62kdpp9d8w38nq2fhj-xz-5.6.2-bin/bin/xz)

$ NIX_DEBUG=1 _checkDuplicateProgramsInUnixPATH
WARNING: final PATH contains 2 instances of patchelf executable
  patchelf ⇒
    /nix/store/3928df2h57zwvm6gxin5iswwdhdfmxal-patchelf-0.15.0/bin/patchelf
    /nix/store/jkh2cpc9h2pyaayi0pyxb1sw641wk7l8-bootstrap-tools/bin/patchelf
WARNING: final PATH contains 2 instances of xz executable
  xz ⇒
    /nix/store/d1ycvz1j109k5i62kdpp9d8w38nq2fhj-xz-5.6.2-bin/bin/xz
    /nix/store/jkh2cpc9h2pyaayi0pyxb1sw641wk7l8-bootstrap-tools/bin/xz
```
The implementation currently focuses on Unix-like PATH. Windows has a bit more rules for PATH lookups, but we don’t support Windows as a build platform. If Nix and Nixpkgs eventually get ported to Windows, the name of the function should hopefully hint that it should be updated to match the platform semantics.

For convenience, this change also adds isExecutable function to the stdenv that checks whether a file has executable file mode bit set.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/329117
base-commit: 382bb7c090eb92dae776a61b0a604acf4767b668
