From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mathematica: fix incorrect matchesDoc with #343491
Date: Sat, 05 Oct 2024 16:18:46 +0000
Message-ID: <346696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346696
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With mathematica 14.1 came into nixpkgs with #343491, there are two types of file names of local-doc installer, `Wolfram_*_LIN_Bndl.sh` and `Mathematica_*_BNDL_LINUX.sh`. However, the modified matchesDoc implementation failed to match the later type, causing evaluation errors.
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix eval --impure .#mathematica --apply 'p: (p.override { version = "13.2.0"; }).outPath' -L
warning: Git tree '/home/sharzy/ws/dev/contrib/nixpkgs' is dirty
error:
       … while evaluating the attribute 'src.outPath'

         at /nix/store/ppsywc1wrw5gm88lflxwncyprjlf0sya-source/pkgs/applications/science/math/mathematica/generic.nix:67:10:

           66| in stdenv.mkDerivation {
           67|   inherit meta name src version;
             |          ^
           68|

       … while calling the 'throw' builtin

         at /nix/store/ppsywc1wrw5gm88lflxwncyprjlf0sya-source/pkgs/applications/science/math/mathematica/default.nix:40:12:

           39|       if matching-versions == []
           40|       then throw ("No registered Mathematica version found to match"
             |            ^
           41|                   + " version=${toString version} and language=${lang},"

       error: No registered Mathematica version found to match version=13.2.0 and language=en, and with local documentation
```
Since an installer is either webdoc or localdoc, I suggest not writing regex for both types, which is error-prone and harder to override.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/346696
base-commit: 31ad2ca80b06642cdd08e4f6e9aaa2ddd6a09575
