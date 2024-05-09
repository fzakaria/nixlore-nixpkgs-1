From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Remove long (18+ months) broken packages
Date: Thu, 09 May 2024 17:59:06 +0000
Message-ID: <310394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310394
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Remove the following packages that have been marked as broken for more than 18 months:

- `yi`: failed to compile (after ~5 min of compilation)
```
src/System/FriendlyPath.hs:10:1-67: error:
    Could not find module ‘System.PosixCompat.User’
    Perhaps you meant
      System.PosixCompat.Files (from unix-compat-0.7.1)
      System.PosixCompat.Temp (from unix-compat-0.7.1)
      System.PosixCompat.Time (from unix-compat-0.7.1)
    Use -v (or `:set -v` in ghci) to see a list of the files searched for.
   |
10 | import System.PosixCompat.User (getUserEntryForName, homeDirectory)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```
- `dgsh`: failed to compile
```
  CC       lib/freadseek.o
lib/freadseek.c: In function 'freadptrinc':
lib/freadseek.c:68:3: error: #error "Please port gnulib freadseek.c to your platform! Look at the definition of getc, getc_unlocked on your system, then report this to bug-gnulib."
   68 |  #error "Please port gnulib freadseek.c to your platform! Look at the definition of getc, getc_unlocked on your system, then report this to bug-gnulib."
      |   ^~~~~
make[4]: *** [Makefile:9353: lib/freadseek.o] Error 1
make[4]: Leaving directory '/build/source/unix-tools/coreutils'
make[3]: *** [Makefile:11766: all-recursive] Error 1
make[3]: Leaving directory '/build/source/unix-tools/coreutils'
make[2]: *** [Makefile:6305: all] Error 2
make[2]: Leaving directory '/build/source/unix-tools/coreutils'
make[1]: *** [Makefile:77: make] Error 2
make[1]: Leaving directory '/build/source/unix-tools'
make: *** [Makefile:66: tools] Error 2
```
- `adom`: source url returns 404
```
curl: (56) The requested URL returned error: 404
error: cannot download adom_noteye_linux_ubuntu_64_1.2.0_pre23.tar.gz from any mirror
```
- `idrisPackags.sdl`: failed to compile
```
       >       |      ^~~~~~~~~~~~~~~
       > make: *** [<builtin>: sdlrun.o] Error 1
       > Type checking ./Graphics/Config.idr
      |     ^~~~~~~~~~~~~~~~~~
/nix/store/4yhdvl80m9iqsjq5k7vii05nmqaz5pbx-idris-1.3.4-data/share/ghc-9.6.5/x86_64-linux-ghc-9.6.5/idris-1.3.4/rts/idris_rts.h:351:
6: note: declared here
  351 | void idris_requireAlloc(VM *, size_t size);
      |      ^~~~~~~~~~~~~~~~~~
sdlrun.c:265:13: error: too few arguments to function 'idris_doneAlloc'
  265 |             idris_doneAlloc();
      |             ^~~~~~~~~~~~~~~
/nix/store/4yhdvl80m9iqsjq5k7vii05nmqaz5pbx-idris-1.3.4-data/share/ghc-9.6.5/x86_64-linux-ghc-9.6.5/idris-1.3.4/rts/idris_rts.h:352:6: note: declared here
  352 | void idris_doneAlloc(VM *);
      |      ^~~~~~~~~~~~~~~
sdlrun.c:272:5: error: too few arguments to function 'idris_doneAlloc'
  272 |     idris_doneAlloc();
      |     ^~~~~~~~~~~~~~~
````

- `petrinizer`: failed to compile
```
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
base >=4.9 && <4.13
```
- `darwin.libauto`
```
./Large.h:111:80: error: use of undeclared identifier 'allocate_quantum_small_log2'
        static inline usword_t side_data_size() { return align2(sizeof(Large), allocate_quantum_small_log2); }
                                                                               ^
In file included from auto_zone.cpp:33:
In file included from ./Zone.h:39:
./Admin.h:105:64: error: use of undeclared identifier 'allocate_quantum_small_log2'
        inline bool is_small() const { return _quantum_log2 == allocate_quantum_small_log2; }
                                                               ^
In file included from auto_zone.cpp:33:
In file included from ./Zone.h:42:
./Subzone.h:209:64: error: use of undeclared identifier 'allocate_quantum_small_log2'
                                        subzone_base_data_size(allocate_quantum_small_log2) :
                                                               ^
./Subzone.h:267:63: warning: 'OSAtomicAdd32' is deprecated: first deprecated in macOS 10.12 - Use std::atomic_fetch_add_explicit(std::memory_order_relaxed) from <atomic> instead [-Wdeprecated-declarations]
        int32_t add_pending_count(int32_t count)     { return OSAtomicAdd32(count, &_pending_count); }
                                                              ^
/nix/store/c7br4l9dgy35giv0zdj70jw0bnkqgwsc-libSystem-11.0.0/include/libkern/OSAtomicDeprecated.h:147:9: note: 'OSAtomicAdd32' has been explicitly marked deprecated here
int32_t OSAtomicAdd32( int32_t __theAmount, volatile int32_t *__theValue );
        ^
In file included from auto_zone.cpp:33:
In file included from ./Zone.h:42:
./Subzone.h:285:64: error: use of undeclared identifier 'allocate_quantum_small_log2'
        inline bool is_small() const { return _quantum_log2 == allocate_quantum_small_log2; }
                                                               ^
./Subzone.h:318:57: error: use of undeclared identifier 'allocate_quantum_small_log2'
             return is_small() ? subzone_base_data_size(allocate_quantum_small_log2):
                                                        ^
./Subzone.h:339:58: error: use of undeclared identifier 'allocate_quantum_small_log2'
             return is_small() ? subzone_allocation_size(allocate_quantum_small_log2) :
                                                         ^
./Subzone.h:350:59: error: use of undeclared identifier 'allocate_quantum_small_log2'
             return is_small() ? subzone_allocation_limit(allocate_quantum_small_log2) :
                                                          ^
./Subzone.h:371:56: error: use of undeclared identifier 'allocate_quantum_small_log2'
            return is_small() ? quantum_index(address, allocate_quantum_small_log2) :
                                                       ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 warnings and 20 errors generated.
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/310394
base-commit: 7d4f2aaa68109154627559b3b38df03c55064082
