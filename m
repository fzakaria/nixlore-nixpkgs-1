From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-06-12
Date: Tue, 28 May 2024 06:06:09 +0000
Message-ID: <304141.c2134411547@nixpkgs.nixlore.dev>
In-Reply-To: <304141@nixpkgs.nixlore.dev>
References: <304141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304141#issuecomment-2134411547
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> @EricWF This is the result:
>
> ```
> clang version 19.0.0git
> Target: aarch64-unknown-linux-gnu
> Thread model: posix
> InstalledDir: /nix/store/lkwv21jayla68rijvyncn7ajlddxw4d1-clang-19.0.0-unstable-2024-05-26/bin
> Found candidate GCC installation: /nix/store/8y16aj4mk0rbck2hlg538322d5r1gi7m-gcc-13.2.0/lib/gcc/aarch64-unknown-linux-gnu/13.2.0
> Found candidate GCC installation: /nix/store/8y16aj4mk0rbck2hlg538322d5r1gi7m-gcc-13.2.0/lib64/gcc/aarch64-unknown-linux-gnu/13.2.0
> Selected GCC installation: /nix/store/8y16aj4mk0rbck2hlg538322d5r1gi7m-gcc-13.2.0/lib64/gcc/aarch64-unknown-linux-gnu/13.2.0
> Candidate multilib: .;@m64
> Selected multilib: .;@m64
> clang++: warning: -Wl,-dynamic-linker=/nix/store/10pd749c2v3m35d4hk5xdfylyfr1hzqz-glibc-2.39-5/lib/ld-linux-aarch64.so.1: 'linker' input unused [-Wunused-command-line-argument]
> clang++: warning: argument unused during compilation: '-L/nix/store/10pd749c2v3m35d4hk5xdfylyfr1hzqz-glibc-2.39-5/lib' [-Wunused-command-line-argument]
> clang++: warning: argument unused during compilation: '-L/nix/store/8y16aj4mk0rbck2hlg538322d5r1gi7m-gcc-13.2.0/lib/gcc/aarch64-unknown-linux-gnu/13.2.0' [-Wunused-command-line-argument]
> clang++: warning: argument unused during compilation: '-L/nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib' [-Wunused-command-line-argument]
> clang++: warning: argument unused during compilation: '-L/nix/store/8y16aj4mk0rbck2hlg538322d5r1gi7m-gcc-13.2.0//lib' [-Wunused-command-line-argument]
> clang++: warning: argument unused during compilation: '-L/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib' [-Wunused-command-line-argument]
> clang++: warning: argument unused during compilation: '-L/nix/store/ivrv22snibgapyj3x4f88zdbqpd99d4x-clang-19.0.0-unstable-2024-05-26-lib/lib' [-Wunused-command-line-argument]
>  (in-process)
>  "/nix/store/lkwv21jayla68rijvyncn7ajlddxw4d1-clang-19.0.0-unstable-2024-05-26/bin/clang++" -cc1 -triple aarch64-unknown-linux-gnu -fsyntax-only -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name null -mrelocation-model pic -pic-level 2 -pic-is-pie -mframe-pointer=non-leaf -fmath-errno -ffp-contract=on -fno-rounding-math -mconstructor-aliases -funwind-tables=2 -target-cpu generic -target-feature +v8a -target-feature +fp-armv8 -target-feature +neon -target-abi aapcs -debugger-tuning=gdb -fdebug-compilation-dir=/home/thecomputerguy -v -fcoverage-compilation-dir=/home/thecomputerguy -nostdsysteminc -resource-dir /nix/store/r0xch7m9d9kx40b501xbqhxnycrh3w62-clang-wrapper-19.0.0-unstable-2024-05-26/resource-root -idirafter /nix/store/dyyak1vqjbj3q9jihmai954jgzdkarsy-glibc-2.39-5-dev/include -isystem /nix/store/8y16aj4mk0rbck2hlg538322d5r1gi7m-gcc-13.2.0/include/c++/13.2.0 -isystem /nix/store/8y16aj4mk0rbck2hlg538322d5r1gi7m-gcc-13.2.0/include/c++/13.2.0/aarch64-unknown-linux-gnu -internal-isystem /nix/store/r0xch7m9d9kx40b501xbqhxnycrh3w62-clang-wrapper-19.0.0-unstable-2024-05-26/resource-root/include -ferror-limit 19 -fno-signed-char -fgnuc-version=4.2.1 -fskip-odr-check-in-gmf -target-feature +outline-atomics -faddrsig -D__GCC_HAVE_DWARF2_CFI_ASM=1 -x c /dev/null
> clang -cc1 version 19.0.0git based upon LLVM 19.0.0git default target aarch64-unknown-linux-gnu
> ignoring nonexistent directory "/nix/store/r0xch7m9d9kx40b501xbqhxnycrh3w62-clang-wrapper-19.0.0-unstable-2024-05-26/resource-root/include"
> #include "..." search starts here:
> #include <...> search starts here:
>  /nix/store/8y16aj4mk0rbck2hlg538322d5r1gi7m-gcc-13.2.0/include/c++/13.2.0
>  /nix/store/8y16aj4mk0rbck2hlg538322d5r1gi7m-gcc-13.2.0/include/c++/13.2.0/aarch64-unknown-linux-gnu
>  /nix/store/dyyak1vqjbj3q9jihmai954jgzdkarsy-glibc-2.39-5-dev/include
> End of search list.
> ```
This is in contrast to the result that the `clang` of the current `llvmPackages_git` gives, which is:
```
clang version 19.0.0git
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/lbpf9gjfnch6cmdxg14w95167fsg6h3s-clang-19.0.0-unstable-2024-04-07/bin
Found candidate GCC installation: /nix/store/14c6s4xzhy14i2b05s00rjns2j93gzz4-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0
Found candidate GCC installation: /nix/store/14c6s4xzhy14i2b05s00rjns2j93gzz4-gcc-13.2.0/lib64/gcc/x86_64-unknown-linux-gnu/13.2.0
Selected GCC installation: /nix/store/14c6s4xzhy14i2b05s00rjns2j93gzz4-gcc-13.2.0/lib64/gcc/x86_64-unknown-linux-gnu/13.2.0
Candidate multilib: .;@m64
Selected multilib: .;@m64
 (in-process)
 "/nix/store/lbpf9gjfnch6cmdxg14w95167fsg6h3s-clang-19.0.0-unstable-2024-04-07/bin/clang-19" -cc1 -triple x86_64-unknown-linux-gnu -fsyntax-only -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name null -mrelocation-model pic -pic-level 2 -pic-is-pie -mframe-pointer=all -fmath-errno -ffp-contract=on -fno-rounding-math -mconstructor-aliases -funwind-tables=2 -target-cpu x86-64 -tune-cpu generic -debugger-tuning=gdb -fdebug-compilation-dir=/home/lokottara/Code/nixpkgs -v -fcoverage-compilation-dir=/home/lokottara/Code/nixpkgs -nostdsysteminc -resource-dir /nix/store/hpggqnfkyc0mad28jqrwhqm8vzfdf1i4-clang-wrapper-19.0.0-unstable-2024-04-07/resource-root -idirafter /nix/store/fwh4fxd747m0py3ib3s5abamia9nrf90-glibc-2.39-52-dev/include -internal-isystem /nix/store/hpggqnfkyc0mad28jqrwhqm8vzfdf1i4-clang-wrapper-19.0.0-unstable-2024-04-07/resource-root/include -Wno-unused-command-line-argument -ferror-limit 19 -fgnuc-version=4.2.1 -fskip-odr-check-in-gmf -fcolor-diagnostics -faddrsig -D__GCC_HAVE_DWARF2_CFI_ASM=1 -x c /dev/null
clang -cc1 version 19.0.0git based upon LLVM 19.0.0git default target x86_64-unknown-linux-gnu
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/hpggqnfkyc0mad28jqrwhqm8vzfdf1i4-clang-wrapper-19.0.0-unstable-2024-04-07/resource-root/include
 /nix/store/fwh4fxd747m0py3ib3s5abamia9nrf90-glibc-2.39-52-dev/include
End of search list.
```
