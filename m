From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] epson-escpr2: 1.2.12 -> 1.2.13
Date: Sun, 28 Jul 2024 21:17:22 +0000
Message-ID: <330734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330734
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The new version fails on our toolchain initially with
```log
epson-inkjet-printer-escpr2>  cd . && /nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash /build/epson-inkjet-printer-escpr2-1.2.13/missing automake-1.15 --gnu Makefile
epson-inkjet-printer-escpr2> /build/epson-inkjet-printer-escpr2-1.2.13/missing: line 81: automake-1.15: command not found
epson-inkjet-printer-escpr2> WARNING: 'automake-1.15' is missing on your system.
epson-inkjet-printer-escpr2>          You should only need it if you modified 'Makefile.am' or
epson-inkjet-printer-escpr2>          'configure.ac' or m4 files included by 'configure.ac'.
epson-inkjet-printer-escpr2>          The 'automake' program is part of the GNU Automake package:
epson-inkjet-printer-escpr2>          <http://www.gnu.org/software/automake>
epson-inkjet-printer-escpr2>          It also requires GNU Autoconf, GNU m4 and Perl in order to run:
epson-inkjet-printer-escpr2>          <http://www.gnu.org/software/autoconf>
epson-inkjet-printer-escpr2>          <http://www.gnu.org/software/m4/>
epson-inkjet-printer-escpr2>          <http://www.perl.org/>
epson-inkjet-printer-escpr2> make: *** [Makefile:381: Makefile.in] Error 127

```
and after adding automake 115 and autoconf269 with
```log
epson-inkjet-printer-escpr2> configure.ac:33: error: version mismatch.  This is Automake 1.15.1,
epson-inkjet-printer-escpr2> configure.ac:33: but the definition used by this AM_INIT_AUTOMAKE
epson-inkjet-printer-escpr2> configure.ac:33: comes from Automake 1.15.  You should recreate
epson-inkjet-printer-escpr2> configure.ac:33: aclocal.m4 with aclocal and run automake again.
epson-inkjet-printer-escpr2> WARNING: 'automake-1.15' is probably too old.
epson-inkjet-printer-escpr2>          You should only need it if you modified 'Makefile.am' or
epson-inkjet-printer-escpr2>          'configure.ac' or m4 files included by 'configure.ac'.
epson-inkjet-printer-escpr2>          The 'automake' program is part of the GNU Automake package:
epson-inkjet-printer-escpr2>          <http://www.gnu.org/software/automake>
epson-inkjet-printer-escpr2>          It also requires GNU Autoconf, GNU m4 and Perl in order to run:
epson-inkjet-printer-escpr2>          <http://www.gnu.org/software/autoconf>
epson-inkjet-printer-escpr2>          <http://www.gnu.org/software/m4/>
epson-inkjet-printer-escpr2>          <http://www.perl.org/>
epson-inkjet-printer-escpr2> make: *** [Makefile:381: Makefile.in] Error 63
```
Actually i am not 100% sure why it did run on the old ones, maybe Epson messed something up on the new version

When running autoconf via our hook we nuke our custom patch for CUPS dir.

After looking on the code for quite a while i dont really understand why we have that custom patch at all, as there is already a direct way for defining the output directories.

The same patch is also used on `escpr` (so version 1), not sure if we want to remove that there also.

With those changes applied the build is successful again and my ET3750 still prints fine on the new version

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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/330734
base-commit: 179867eb14cfe33d75ab3b4f42f93c2b142aa551
