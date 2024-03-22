From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_pkgsLLVM.llvmPackages=5Fgit.compiler-rt:_replace_st?= =?utf-8?q?dlib.h_with_stddef.h=E2=80=A6?=
Date: Fri, 22 Mar 2024 03:35:02 +0000
Message-ID: <297936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297936
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix build failure with pkgsLLVM.lvmPackages_git.compiler-rt on aarch64-linux
```console
       > [276/406] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/aarch64/sme-libc-routines.c.o
       > FAILED: lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/aarch64/sme-libc-routines.c.o
       > /nix/store/7ldihdrj6zf2jfqc6qb7zkwxhz16p1yw-aarch64-unknown-linux-gnu-clang-wrapper-18.1.0-rc4/bin/aarch64-unknown-linux-gnu-clang --target=aarch64-unknown-linux-gnu -DHAS_ASM_LSE -DVISIBILITY_HIDDEN  -nodefaultlibs -Wall -O3 -DNDEBUG -fno-lto -std=c11 -fPIC -fno-builtin -fvisibility=hidden -fomit-frame-pointer -DCOMPILER_RT_HAS_FLOAT16 -fno-builtin -MD -MT lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/aarch64/sme-libc-routines.c.o -MF lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/aarch64/sme-libc-routines.c.o.d -o lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/aarch64/sme-libc-routines.c.o -c /build/compiler-rt-src-18.1.0-rc4/compiler-rt/lib/builtins/aarch64/sme-libc-routines.c
       > clang: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
       > /build/compiler-rt-src-18.1.0-rc4/compiler-rt/lib/builtins/aarch64/sme-libc-routines.c:1:10: fatal error: 'stdlib.h' file not found
       >     1 | #include <stdlib.h>
       >       |          ^~~~~~~~~~
       > 1 error generated.
```
testing:
` nix-build -A pkgsCross.aarch64-multiplatform.pkgsLLVM.llvmPackages_git.compiler-rt` succeeds
## Description of changes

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
GitHub: https://github.com/NixOS/nixpkgs/pull/297936
base-commit: 73179290e2d9c319703a519cc4c6761e0ee198ad
