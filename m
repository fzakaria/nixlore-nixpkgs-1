From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libc
Date: Wed, 01 Jan 2025 23:33:09 +0000
Message-ID: <368672.c2567182426@nixpkgs.nixlore.dev>
In-Reply-To: <368672@nixpkgs.nixlore.dev>
References: <368672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368672#issuecomment-2567182426
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems unlikely to me, but I guess it depends on if the ROCm build system is doing weird things with unwrapped Clang.

Evidence for this, note the compiler is `rocm-llvm-clang` in the details block below  -- with:
```
nix-build --arg overlays '[(self: super: { p = self.rocmPackages.llvm.libc.overrideAttrs (prev: { NIX_DEBUG = 1; } ); })]' /nix/store/8vz84mqgnm1gz5yk7hgnnb5gir5hjxas-source -A p
```
I was able to get NIX_DEBUG into the args and see that `-nostdlibinc` is in the arguments. So the question is why it would be being inserted there.

NIX_DEBUG output in the expanded details below.
```
/build/source/libc/test/UnitTest/LibcTest.cpp:16:10: fatal error: 'cassert' file not found
#include <cassert>
         ^~~~~~~~~
1 error generated.
[32/322] Building CXX object libc/test/UnitTest/CMakeFiles/TestLogger.dir/TestLogger.cpp.o
HARDENING: disabled flags: pacret pie stackclashprotection fortify3 shadowstack fortify trivialautovarinit
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling format
HARDENING: enabling zerocallusedregs
HARDENING: enabling stackprotector
HARDENING: enabling strictoverflow
extra flags before to /nix/store/dcakkwyrmphjj0vqdi7h8bd570mnv6pr-rocm-llvm-clang-unwrapped-6.0.2/bin/clang++:
  -fPIC
  -Wformat
  -Wformat-security
  -Werror=format-security
  -fzero-call-used-regs=used-gpr
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -fwrapv
  -target
  x86_64-unknown-linux-gnu
original flags to /nix/store/dcakkwyrmphjj0vqdi7h8bd570mnv6pr-rocm-llvm-clang-unwrapped-6.0.2/bin/clang++:
  -D__STDC_CONSTANT_MACROS
  -D__STDC_FORMAT_MACROS
  -D__STDC_LIMIT_MACROS
  -I/build/source/libc
  -fvisibility-inlines-hidden
  -Werror=date-time
  -Werror=unguarded-availability-new
  -Wall
  -Wextra
  -Wno-unused-parameter
  -Wwrite-strings
  -Wcast-qual
  -Wmissing-field-initializers
  -Wimplicit-fallthrough
  -Wcovered-switch-default
  -Wno-noexcept-type
  -Wnon-virtual-dtor
  -Wdelete-non-virtual-dtor
  -Wsuggest-override
  -Wstring-conversion
  -Wmisleading-indentation
  -Wctad-maybe-unsupported
  -fdiagnostics-color
  -ffunction-sections
  -fdata-sections
  -O3
  -DNDEBUG
  -std=gnu++17
  -MD
  -MT
  libc/test/UnitTest/CMakeFiles/TestLogger.dir/TestLogger.cpp.o
  -MF
  libc/test/UnitTest/CMakeFiles/TestLogger.dir/TestLogger.cpp.o.d
  -o
  libc/test/UnitTest/CMakeFiles/TestLogger.dir/TestLogger.cpp.o
  -c
  /build/source/libc/test/UnitTest/TestLogger.cpp
extra flags after to /nix/store/dcakkwyrmphjj0vqdi7h8bd570mnv6pr-rocm-llvm-clang-unwrapped-6.0.2/bin/clang++:
  -B/nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/
  -idirafter
  /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include
  --gcc-toolchain=/nix/store/70bgv05075sxjgpm5s31kvpq35iip0fa-gcc-12.4.0
  -B/nix/store/dcakkwyrmphjj0vqdi7h8bd570mnv6pr-rocm-llvm-clang-unwrapped-6.0.2/lib
  -nostdlibinc
  -resource-dir=/nix/store/7sqn5142gh5asri8aqxvsvib9ii37fyq-rocm-llvm-clang-unwrapped-wrapper-6.0.2/resource-root
  -fuse-ld=lld
  -rtlib=compiler-rt
  -unwindlib=libunwind
  -Wno-unused-command-line-argument
  -B/nix/store/f1746bc8sw3banh3pnxsqmrzjh1jjy6i-rocm-llvm-binutils-wrapper-6.0.2/bin/
  -frandom-seed=a18fns3m5f
  -isystem
  /nix/store/17gplrlgbkpxzviwqg988n9ajybjaw4c-python3-3.12.8-env/include
  -isystem
  /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/include
  -isystem
  /nix/store/8gq75qdv7yl0ci4icfyqi4nvgm47pcj4-rocm-llvm-runtimes-6.0.2/include
  -isystem
  /nix/store/129shslczvy20i9dg8986cvr4hal2zzz-rocm-llvm-llvm-6.0.2/include
  -isystem
  /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev/include
  -isystem
  /nix/store/3lbb9lx1gmis6qm8clq9g9k37i5l8l52-ncurses-6.4.20221231-dev/include
  -isystem
  /nix/store/mkx2jc5qv43xni5a6zy7k2l862vjibzd-rocm-llvm-lld-6.0.2/include
  -isystem
  /nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include
  -isystem
  /nix/store/6cr0spsvymmrp1hj5n0kbaxw55w1lqyp-libxcrypt-4.4.36/include
  -isystem
  /nix/store/zrvw84q27y9dkly1d6980vn9j14b75lv-libedit-20240808-3.1-dev/include
  -isystem
  /nix/store/w661s7ai2rbh411r3w94fbfp802xnz8y-libffi-3.4.6-dev/include
  -isystem
  /nix/store/9hrap3ppvrdhivyazrvf04h4kqxlr9w2-mpfr-4.2.1-dev/include
  -isystem
  /nix/store/5p5arwim42ci73rkwr412p3ab3jj37ic-gmp-with-cxx-6.3.0-dev/include
  -isystem
  /nix/store/17gplrlgbkpxzviwqg988n9ajybjaw4c-python3-3.12.8-env/include
  -isystem
  /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/include
  -isystem
  /nix/store/8gq75qdv7yl0ci4icfyqi4nvgm47pcj4-rocm-llvm-runtimes-6.0.2/include
  -isystem
  /nix/store/129shslczvy20i9dg8986cvr4hal2zzz-rocm-llvm-llvm-6.0.2/include
  -isystem
  /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev/include
  -isystem
  /nix/store/3lbb9lx1gmis6qm8clq9g9k37i5l8l52-ncurses-6.4.20221231-dev/include
  -isystem
  /nix/store/mkx2jc5qv43xni5a6zy7k2l862vjibzd-rocm-llvm-lld-6.0.2/include
  -isystem
  /nix/store/7hwyxbsi39mzrl4kmqs0m478wd2pg63x-libxml2-2.13.5-dev/include
  -isystem
  /nix/store/6cr0spsvymmrp1hj5n0kbaxw55w1lqyp-libxcrypt-4.4.36/include
  -isystem
  /nix/store/zrvw84q27y9dkly1d6980vn9j14b75lv-libedit-20240808-3.1-dev/include
  -isystem
  /nix/store/w661s7ai2rbh411r3w94fbfp802xnz8y-libffi-3.4.6-dev/include
  -isystem
  /nix/store/9hrap3ppvrdhivyazrvf04h4kqxlr9w2-mpfr-4.2.1-dev/include
  -isystem
  /nix/store/5p5arwim42ci73rkwr412p3ab3jj37ic-gmp-with-cxx-6.3.0-dev/include
```
There is probably something obvious wrong here but I don't have a lot of attention on this right now.
