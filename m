From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hh-suite: fix build on GCC 13
Date: Thu, 08 Feb 2024 22:22:23 +0000
Message-ID: <287326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287326
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of `hh-suite` stopped working with GCC 13 because GCC stopped transitively including a couple of headers like `cstdint` in various scenarios.

There already is an upstream PR proposed that fixes this issue [^1] but hasn't been merged yet. This change pulls in this correction using `fetchpatch`, fixing the build for now.

[^1]: https://github.com/soedinglab/hh-suite/pull/357

Broken Hydra build: https://hydra.nixos.org/build/247410040
Hydra log: https://hydra.nixos.org/build/247410040/nixlog/1

Relevant log excerpt:
```
[ 13%] Building CXX object src/CMakeFiles/A3M_COMPRESS.dir/a3m_compress.cpp.o
In file included from /build/source/src/a3m_compress.cpp:8:
/build/source/src/a3m_compress.h:37:37: error: 'uint16_t' has not been declared
   37 |   void writeU16(std::ostream& file, uint16_t);
      |                                     ^~~~~~~~
/build/source/src/a3m_compress.h:38:28: error: 'uint16_t' has not been declared
   38 |   void readU16(char** ptr, uint16_t &result);
      |                            ^~~~~~~~
/build/source/src/a3m_compress.h:40:37: error: 'uint32_t' has not been declared
   40 |   void writeU32(std::ostream& file, uint32_t);
      |                                     ^~~~~~~~
/build/source/src/a3m_compress.h:41:27: error: 'uint32_t' has not been declared
   41 |   void readU32(char**ptr, uint32_t &result);
      |                           ^~~~~~~~
```
## Description of changes

- Add upstream patch through `fetchpatch`.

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/287326
base-commit: 3688a3431fd2afa4edcfe6f93f131f8aaab0edfb
