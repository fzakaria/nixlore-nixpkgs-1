From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.pthread: mark as broken on darwin
Date: Mon, 13 Nov 2023 20:09:35 +0000
Message-ID: <267288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267288
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
```
Preprocessing library for pthread-0.2.1..
compiling dist/build/System/Posix/Thread_hsc_make.c failed (exit code 1)
rsp file was: "dist/build/System/Posix/hsc2hscall43249-0.rsp"
command was: /nix/store/sa6hywsm1mqfyd1xakyzv4ljjsb3hawh-clang-wrapper-11.1.0/bin/clang -c dist/build/System/Posix/Thread_hsc_make.c -o dist/build/System/Posix/Thread_hsc_make.o --target=arm64-apple-darwin --target=arm64-apple-darwin --target=arm64-apple-darwin -F/nix/store/bd2l2sf1wh63cbc4g0ma30ryq0026kxz-apple-framework-CoreFoundation-11.0.0/Library/Frameworks -D__GLASGOW_HASKELL__=904 -Ddarwin_BUILD_OS=1 -Daarch64_BUILD_ARCH=1 -Ddarwin_HOST_OS=1 -Daarch64_HOST_ARCH=1 -I/nix/store/xzgz4yl47qjadcjwqcll08dx930mr324-libiconv-50/include -I/nix/store/4rxw7fvi574i13xdg183gc3aam89fhin-libcxx-11.1.0-dev/include -I/nix/store/0y21fgdr09v4fc9p3xbwqfzyjbm51j99-libcxxabi-11.1.0-dev/include -I/nix/store/h6jcfmqap8rg503vhydxr2kjj5yrsd2z-compiler-rt-libc-11.1.0-dev/include -I/nix/store/cyz92bd5vaws21yj01vw0k695xkc58h7-libobjc-11.0.0/include -I/nix/store/xzgz4yl47qjadcjwqcll08dx930mr324-libiconv-50/include -I/nix/store/4rxw7fvi574i13xdg183gc3aam89fhin-libcxx-11.1.0-dev/include -I/nix/store/0y21fgdr09v4fc9p3xbwqfzyjbm51j99-libcxxabi-11.1.0-dev/include -I/nix/store/h6jcfmqap8rg503vhydxr2kjj5yrsd2z-compiler-rt-libc-11.1.0-dev/include -I/nix/store/cyz92bd5vaws21yj01vw0k695xkc58h7-libobjc-11.0.0/include -Idist/build/autogen -Idist/build/global-autogen -include dist/build/autogen/cabal_macros.h -I/nix/store/xzgz4yl47qjadcjwqcll08dx930mr324-libiconv-50/include -I/nix/store/4rxw7fvi574i13xdg183gc3aam89fhin-libcxx-11.1.0-dev/include -I/nix/store/0y21fgdr09v4fc9p3xbwqfzyjbm51j99-libcxxabi-11.1.0-dev/include -I/nix/store/h6jcfmqap8rg503vhydxr2kjj5yrsd2z-compiler-rt-libc-11.1.0-dev/include -I/nix/store/cyz92bd5vaws21yj01vw0k695xkc58h7-libobjc-11.0.0/include -I/nix/store/xzgz4yl47qjadcjwqcll08dx930mr324-libiconv-50/include -I/nix/store/4rxw7fvi574i13xdg183gc3aam89fhin-libcxx-11.1.0-dev/include -I/nix/store/0y21fgdr09v4fc9p3xbwqfzyjbm51j99-libcxxabi-11.1.0-dev/include -I/nix/store/h6jcfmqap8rg503vhydxr2kjj5yrsd2z-compiler-rt-libc-11.1.0-dev/include -I/nix/store/cyz92bd5vaws21yj01vw0k695xkc58h7-libobjc-11.0.0/include -I/nix/store/xzgz4yl47qjadcjwqcll08dx930mr324-libiconv-50/include -I/nix/store/805ppsk5vx9haxjrsg20q64ykxdwl3mq-ghc-9.4.7/lib/ghc-9.4.7/base-4.17.2.0/include -I/nix/store/agw6nf5hcmsyaihi80cyxj975iqwkrk8-gmp-with-cxx-6.3.0-dev/include -I/nix/store/805ppsk5vx9haxjrsg20q64ykxdwl3mq-ghc-9.4.7/lib/ghc-9.4.7/ghc-bignum-1.3/include -I/nix/store/805ppsk5vx9haxjrsg20q64ykxdwl3mq-ghc-9.4.7/lib/ghc-9.4.7/rts/include -I/nix/store/m2ci1q4vy264dp2j7fj0rd847k2gs4y4-libffi-3.4.4-dev/include -I/nix/store/805ppsk5vx9haxjrsg20q64ykxdwl3mq-ghc-9.4.7/lib/ghc-9.4.7/include/
error: Thread.hsc:59:5: error: operand of type 'double' cannot be cast to a pointer type
    hsc_type (pthread_t);
    ^~~~~~~~~~~~~~~~~~~~
/nix/store/805ppsk5vx9haxjrsg20q64ykxdwl3mq-ghc-9.4.7/lib/ghc-9.4.7/template-hsc.h:70:20: note: expanded from macro 'hsc_type'
    if ((t)(int)(t)1.4 == (t)1.4)                           \
                   ^~~
Thread.hsc:59:5: error: operand of type 'double' cannot be cast to a pointer type
    hsc_type (pthread_t);
    ^~~~~~~~~~~~~~~~~~~~
/nix/store/805ppsk5vx9haxjrsg20q64ykxdwl3mq-ghc-9.4.7/lib/ghc-9.4.7/template-hsc.h:70:30: note: expanded from macro 'hsc_type'
    if ((t)(int)(t)1.4 == (t)1.4)                           \
                             ^~~
2 errors generated.
```
Fails on `double` -> `pthread_t` in generated C code. Maybe there's some CFLAG that can make it work but not exactly clear if that'd be a safe choice without closer knowledge of the cast intent.

Let's mark package as broken on darwin for now.

ZHF: #265948

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [X] x86_64-darwin
  - [X] aarch64-darwin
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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267288
base-commit: 8301203f6f6ac00fdc6d95c161a116956e1f1fc1
