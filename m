From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Sage: Fix on Darwin
Date: Sun, 29 Oct 2023 08:33:36 +0000
Message-ID: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

There shouldn't be any fundamental blockers to building Sage on aarch64-darwin, given that it builds fine with Homebrew. *I am quite inexperienced with Nix, so please let me know if I need to fix my code to be more idiomatic or otherwise correct.*
Currently, I am able to build Sage and "pass" all the test cases: some test cases fail because of linker warnings when Cython compiles:
```
sage -t --long --random-seed=188234609292076795741796414804145521592 /nix/store/b79f4fps121z8lfdy3km6x51bb2xgiqc-sage-src-10.0/src/sage/symbolic/pynac.pxi
**********************************************************************
File "/nix/store/b79f4fps121z8lfdy3km6x51bb2xgiqc-sage-src-10.0/src/sage/symbolic/pynac.pxi", line 6, in sage.symbolic.pynac
Failed example:
    cython(  # optional - sage.misc.cython
    '''
    cimport sage.symbolic.expression
    ''')
Expected nothing
Got:
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.5.0/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.4.4/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.4/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.43.1/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p1/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.11/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib'
    ld: warning: directory not found for option '-L/nix/store/8ldla7hgqh9nfdmcxb7h41xkh5lrgfbl-tzdata-2023c/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.5.0/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.4.4/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.4/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.43.1/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p1/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.11/lib'
    ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib'
    ld: warning: directory not found for option '-L/nix/store/8ldla7hgqh9nfdmcxb7h41xkh5lrgfbl-tzdata-2023c/lib'
    ld: warning: directory not found for option '-L/nix/store/2bbhxavs7l15k3rh72rlg2cp2iwlibvp-jmol-16.1.41/lib'
**********************************************************************
1 item had failures:
   1 of   2 in sage.symbolic.pynac
    [1 test, 1 failure, 18.40 s]
```
I'm assuming I need to poke around sage-env.nix as suggested [here](https://github.com/NixOS/nixpkgs/blob/b3e0dee4ee7ac77c712b372158256e62318e6651/pkgs/applications/science/math/sage/sage-env.nix#L107) and add these missing dependencies to `PKG_CONFIG_PATH`. Besides that, **Sage behaves as you would expect, all functional test cases pass just fine.** Disabling tests is obviously not an actual solution, but I'm confident these issues should be somewhat straightforward to fix.

108e281: fflas-ffpack seems to build and pass all test cases successfully.
d154d8a32f031930d8f2ba80f9f60866fdf0d142: Interestingly, although m4ri builds fine, m4rie seems to only build properly on Apple Clang, not LLVM Clang. As suggested in an upstream [issue](https://bitbucket.org/malb/m4rie/issues/23/trying-to-compile-on-apple-m1), I changed `-O2` to `-O0` and it compiles. Please let me know if I should be modifying CFLAGS in a different way or changing hardening flags.
98a725a: There seems to be an issue with Apple's `libintl` assuming locale variables being set, which causes most of Giac's test cases to fail. Passing `--disable-nls` partially fixes the issue, leading to only 4 test cases failing. I would like to fix this completely, but according to a Sage [discussion](https://github.com/sagemath/sage/issues/34537#issuecomment-1418187176), it looks like these failures are not new. I also added some Darwin patches for Giac from Sage, but they likely have no bearing on whether or not the above issue gets resolved.
aff699e: When running Sage, I received warnings about `awk` not being found. Indeed, `gawk` was not an input into `sage-env.nix`. It seems surprising that only Darwin would require `awk` so I didn't guard it with `lib.optionals stdenv.isDarwin`; is this warning present on Linux without the inclusion of `gawk`?
c65031c8be5e03f4a9258c176da990e42e99ddca: I just used `macosx` as the target because it's what Sage uses and it looks like there's some issues with the multithreaded build on aarch64-linux. I haven't tested `macosx-thr`, though.
7e419ac: fpylll (and fplll) need to disable `long double` on both Cygwin __and__ aarch64-darwin (x86_64-darwin does support `long double` and shouldn't be changed).
### TODO
**linbox**: I noticed that a test failed when building linbox as part of Sage (i.e. `nix-build -A sage`), but when I built it separately all tests passed. I assumed that was just an issue with a test case running out of memory or timing out, but I don't know how to confirm that that's the case.
**sympow**: Install check fails, almost certainly due to this warning:
```
CFLAGS for SYMPOW:  -std=gnu17 -fno-fast-math -ffp-contract=on  -O0
The double precision of your FPU is 105 bits.
Error: the Quad Double library used by SYMPOW assumes IEEE-754 double
precision numbers with exactly 53 bits in the mantissa (64 bits in
total).  Unfortunately, this is not the case on your system and we
currently have no workaround for your system.  Running SYMPOW will
almost certainly fail on some inputs.
```
Sage [packaging](https://github.com/sagemath/sage/blob/07a2afd65fb4b0a1c9cbc43ede7d4a18c921a000/build/pkgs/sympow/spkg-install.in) does not appear to fix this, so the "fix" might be simply disabling Sympow within Sage.
**Giac**: Pass remaining test cases (or ignore if infeasible).
**Sage**: Fix linker warnings as described above.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/264126
base-commit: 19d5863163b98eac0d39fb1c76409e50b427ba01
