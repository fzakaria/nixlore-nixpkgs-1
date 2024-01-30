From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tests.cc-wrapper.gccTests.gcc6Stdenv fails on aarch64 linux
Date: Tue, 30 Jan 2024 15:14:48 +0000
Message-ID: <285016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285016
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

while working on dropping LLVM[8-11] noticed failures with gcc6.

- sync'd to change https://github.com/NixOS/nixpkgs/pull/283598 which fixed tests.cc-wrapper after llvm[6, 7] removal. have not tried any earlier changes
```
nix-build -A  pkgsCross.aarch64-multiplatform.tests.cc-wrapper.gccTests.gcc6Stdenv
```
see also ofborg [failure](https://logs.ofborg.org/?key=nixos/nixpkgs.283913&attempt_id=0ddbe95a-40cd-4cbe-8494-4778b5a53c42) on non-cross aarch64-linux

### Build log
```
Testing: aarch64-unknown-linux-gnu-gcc-wrapper-6.5.0
With libc: glibc-aarch64-unknown-linux-gnu-2.38-27
HARDENING: disabled flags: pie fortify3
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling format
HARDENING: enabling stackprotector
HARDENING: enabling fortify
HARDENING: enabling strictoverflow
extra flags before to /nix/store/qrwmwl1y38qhj1d6d53cgnzamfwgb6f2-aarch64-unknown-linux-gnu-gcc-6.5.0/bin/aarch64-unknown-linux-gnu-gcc:
  ''
original flags to /nix/store/qrwmwl1y38qhj1d6d53cgnzamfwgb6f2-aarch64-unknown-linux-gnu-gcc-6.5.0/bin/aarch64-unknown-linux-gnu-gcc:
  -v
extra flags after to /nix/store/qrwmwl1y38qhj1d6d53cgnzamfwgb6f2-aarch64-unknown-linux-gnu-gcc-6.5.0/bin/aarch64-unknown-linux-gnu-gcc:
  ''
Using built-in specs.
COLLECT_GCC=/nix/store/qrwmwl1y38qhj1d6d53cgnzamfwgb6f2-aarch64-unknown-linux-gnu-gcc-6.5.0/bin/aarch64-unknown-linux-gnu-gcc
COLLECT_LTO_WRAPPER=/nix/store/qrwmwl1y38qhj1d6d53cgnzamfwgb6f2-aarch64-unknown-linux-gnu-gcc-6.5.0/libexec/gcc/aarch64-unknown-linux-gnu/6.5.0/lto-wrapper
Target: aarch64-unknown-linux-gnu
Configured with: ../gcc-6.5.0/configure --prefix=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-aarch64-unknown-linux-gnu-gcc-6.5.0 --with-gmp-include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gmp-with-cxx-6.3.0-dev/include --with-gmp-lib=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gmp-with-cxx-6.3.0/lib --with-mpfr-include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpfr-4.2.1-dev/include --with-mpfr-lib=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpfr-4.2.1/lib --with-mpc=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libmpc-1.3.1 --with-native-system-header-dir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-aarch64-unknown-linux-gnu-2.38-27-dev/include --with-build-sysroot=/ --program-prefix=aarch64-unknown-linux-gnu- --enable-lto --disable-libstdcxx-pch --without-included-gettext --with-system-zlib --enable-static --enable-languages=c,c++ --disable-multilib --enable-plugin --with-isl=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-isl-0.14.1 --with-arch=armv8-a --with-as=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-aarch64-unknown-linux-gnu-binutils-wrapper-2.40/bin/aarch64-unknown-linux-gnu-as --with-ld=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-aarch64-unknown-linux-gnu-binutils-wrapper-2.40/bin/aarch64-unknown-linux-gnu-ld --with-headers=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-aarch64-unknown-linux-gnu-2.38-27-dev/include --enable-__cxa_atexit --enable-long-long --enable-threads=posix --enable-nls --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-gnu --target=aarch64-unknown-linux-gnu
Thread model: posix
gcc version 6.5.0 (GCC) 
HARDENING: disabled flags: pie fortify3
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling format
HARDENING: enabling stackprotector
HARDENING: enabling fortify
HARDENING: enabling strictoverflow
extra flags before to /nix/store/qrwmwl1y38qhj1d6d53cgnzamfwgb6f2-aarch64-unknown-linux-gnu-gcc-6.5.0/bin/aarch64-unknown-linux-gnu-g++:
  ''
original flags to /nix/store/qrwmwl1y38qhj1d6d53cgnzamfwgb6f2-aarch64-unknown-linux-gnu-gcc-6.5.0/bin/aarch64-unknown-linux-gnu-g++:
  -v
extra flags after to /nix/store/qrwmwl1y38qhj1d6d53cgnzamfwgb6f2-aarch64-unknown-linux-gnu-gcc-6.5.0/bin/aarch64-unknown-linux-gnu-g++:
  ''
Using built-in specs.
COLLECT_GCC=/nix/store/qrwmwl1y38qhj1d6d53cgnzamfwgb6f2-aarch64-unknown-linux-gnu-gcc-6.5.0/bin/aarch64-unknown-linux-gnu-g++
COLLECT_LTO_WRAPPER=/nix/store/qrwmwl1y38qhj1d6d53cgnzamfwgb6f2-aarch64-unknown-linux-gnu-gcc-6.5.0/libexec/gcc/aarch64-unknown-linux-gnu/6.5.0/lto-wrapper
Target: aarch64-unknown-linux-gnu
Configured with: ../gcc-6.5.0/configure --prefix=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-aarch64-unknown-linux-gnu-gcc-6.5.0 --with-gmp-include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gmp-with-cxx-6.3.0-dev/include --with-gmp-lib=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gmp-with-cxx-6.3.0/lib --with-mpfr-include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpfr-4.2.1-dev/include --with-mpfr-lib=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpfr-4.2.1/lib --with-mpc=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libmpc-1.3.1 --with-native-system-header-dir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-aarch64-unknown-linux-gnu-2.38-27-dev/include --with-build-sysroot=/ --program-prefix=aarch64-unknown-linux-gnu- --enable-lto --disable-libstdcxx-pch --without-included-gettext --with-system-zlib --enable-static --enable-languages=c,c++ --disable-multilib --enable-plugin --with-isl=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-isl-0.14.1 --with-arch=armv8-a --with-as=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-aarch64-unknown-linux-gnu-binutils-wrapper-2.40/bin/aarch64-unknown-linux-gnu-as --with-ld=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-aarch64-unknown-linux-gnu-binutils-wrapper-2.40/bin/aarch64-unknown-linux-gnu-ld --with-headers=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-aarch64-unknown-linux-gnu-2.38-27-dev/include --enable-__cxa_atexit --enable-long-long --enable-threads=posix --enable-nls --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-gnu --target=aarch64-unknown-linux-gnu
Thread model: posix
gcc version 6.5.0 (GCC) 
checking whether compiler builds valid C binaries... 
ok
checking whether compiler builds valid C++ binaries... 
ok
checking whether cxxabi.h can be included... 
ok
checking whether libatomic.so can be linked... 
 0x0000000000000001 (NEEDED)             Shared library: [libatomic.so.1]
ok
checking whether compiler builds valid static C binaries... 
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(abort.o): in function `abort':
(.text.unlikely+0x4c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text.unlikely+0xd0): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text.unlikely+0x108): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(libc-start.o): in function `__libc_start_call_main':
(.text+0xbc): undefined reference to `__aarch64_ldadd4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(cxa_atexit.o): in function `__internal_atexit':
(.text+0x160): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x19c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1e4): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(exit.o): in function `__run_exit_handlers':
(.text+0x50): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xb8): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xdc): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x110): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x150): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x174): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x19c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(iofwrite.o): in function `_IO_fwrite':
(.text+0x70): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x168): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x230): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(libc_fatal.o): in function `__libc_message':
(.text+0x248): undefined reference to `__aarch64_swp8_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(fileops.o): in function `_IO_new_file_underflow':
(.text+0xf1c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xf78): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x11c8): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(genops.o): in function `flush_cleanup':
(.text+0x80): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xb8): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(genops.o): in function `_IO_un_link.part.0':
(.text+0x368): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x3a8): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x4e0): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x5cc): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(genops.o): in function `_IO_link_in':
(.text+0x70c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x764): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x804): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x8d0): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(genops.o): in function `_IO_flush_all':
(.text+0x17ec): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x18c0): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1984): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1a20): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(genops.o): in function `_IO_flush_all_linebuffered':
(.text+0x1ae8): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1b3c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1b84): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1d18): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(genops.o): in function `_IO_cleanup':
(.text+0x1e40): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1ea4): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1fe8): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x2090): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(genops.o): in function `_IO_list_lock':
(.text+0x2548): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(genops.o): in function `_IO_list_unlock':
(.text+0x2608): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(libc-cleanup.o): in function `__libc_cleanup_push_defer':
(.text+0x58): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(libc-cleanup.o): in function `__libc_cleanup_pop_restore':
(.text+0xc8): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x108): undefined reference to `__aarch64_ldset4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(lowlevellock.o): in function `__lll_lock_wait_private':
(.text+0x24): undefined reference to `__aarch64_swp4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(lowlevellock.o): in function `__lll_lock_wait':
(.text+0x9c): undefined reference to `__aarch64_swp4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `munmap_chunk':
(.text+0x328): undefined reference to `__aarch64_ldadd4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x334): undefined reference to `__aarch64_ldadd8_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `__malloc_info.part.0':
(.text+0x4b4): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x580): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `malloc_consolidate':
(.text+0xa10): undefined reference to `__aarch64_swp8_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `arena_get2':
(.text+0x1134): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x117c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1194): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x121c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x123c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x12ac): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x12f8): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1398): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x13bc): undefined reference to `__aarch64_cas8_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x14d0): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x14fc): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x151c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1548): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1560): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x15e4): undefined reference to `__aarch64_cas8_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `arena_get_retry':
(.text+0x1668): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1684): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x16ac): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `sysmalloc_mmap.isra.0':
(.text+0x18b4): undefined reference to `__aarch64_ldadd4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x18d4): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x18f0): undefined reference to `__aarch64_ldadd8_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1910): undefined reference to `__aarch64_cas8_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `_int_free':
(.text+0x220c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x222c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x2284): undefined reference to `__aarch64_cas8_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x2338): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x235c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x2380): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `_int_malloc':
(.text+0x2df0): undefined reference to `__aarch64_cas8_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x2e40): undefined reference to `__aarch64_cas8_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `tcache_init.part.0':
(.text+0x3b30): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x3b54): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x3c04): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `__malloc_fork_lock_parent':
(.text+0x40fc): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x411c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `__malloc_fork_unlock_parent':
(.text+0x4198): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x41c0): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `__libc_malloc':
(.text+0x430c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x4330): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x454c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `_mid_memalign.isra.0':
(.text+0x464c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x4674): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `__malloc_arena_thread_freeres':
(.text+0x4aac): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x4ae8): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `__libc_realloc':
(.text+0x4c7c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x4ca4): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x4e14): undefined reference to `__aarch64_ldadd8_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x4e34): undefined reference to `__aarch64_cas8_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `__libc_calloc':
(.text+0x52e0): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x543c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x550c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `__malloc_trim':
(.text+0x5644): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x5774): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x57e8): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `__libc_mallinfo2':
(.text+0x5914): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x5930): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `__malloc_stats':
(.text+0x5ae8): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x5b50): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(malloc.o): in function `__libc_mallopt':
(.text+0x5ca0): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x5d44): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x5da4): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(wcsmbsload.o): in function `__wcsmbs_clone_conv':
(.text+0x330): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x384): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(dl-tls.o): in function `_dl_init_static_tls':
(.text+0x904): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x9b8): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(gconv_db.o): in function `__gconv_find_transform':
(.text+0xc5c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xd20): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xd90): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xddc): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xe38): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(gconv_db.o): in function `__gconv_close_transform':
(.text+0xeb4): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xf7c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(loadmsgcat.o): in function `_nl_load_domain':
(.text+0x58): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x4c4): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(localealias.o): in function `_nl_expand_alias':
(.text+0x424): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x4e0): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x584): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(setenv.o): in function `__add_to_environ':
(.text+0x4c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x118): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x178): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x244): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x260): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(setenv.o): in function `__unsetenv':
(.text+0x370): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x3c8): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(setenv.o): in function `__clearenv':
(.text+0x474): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x4ac): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x4e4): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(vfprintf-internal.o): in function `__vfprintf_internal':
(.text+0x37a4): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x37c8): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(iofclose.o): in function `_IO_new_fclose':
(.text+0x74): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x98): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x130): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x214): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x2a8): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(iofputs.o): in function `_IO_fputs':
(.text+0x60): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x148): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1d0): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(iogetdelim.o): in function `__getdelim':
(.text+0x68): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x280): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x35c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(wfileops.o): in function `_IO_wfile_underflow':
(.text+0x3d0): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x8f0): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xa10): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(cancellation.o): in function `__pthread_enable_asynccancel':
(.text+0x2c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x84): undefined reference to `__aarch64_ldset4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(cancellation.o): in function `__pthread_disable_asynccancel':
(.text+0xc4): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(pthread_kill.o): in function `__pthread_kill_implementation.constprop.0':
(.text+0x6c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x88): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(pthread_mutex_lock.o): in function `__pthread_mutex_lock_full':
(.text+0x8c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x144): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x168): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x180): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1e0): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(pthread_mutex_lock.o):(.text+0x288): more undefined references to `__aarch64_cas4_acq' follow
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(pthread_mutex_lock.o): in function `__pthread_mutex_lock_full':
(.text+0x42c): undefined reference to `__aarch64_ldclr4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x484): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x548): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(pthread_mutex_lock.o): in function `___pthread_mutex_lock':
(.text+0x708): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x80c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x84c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x8ec): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x928): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(pthread_mutex_unlock.o): in function `__pthread_mutex_unlock_full':
(.text+0x180): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1c8): undefined reference to `__aarch64_cas4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x294): undefined reference to `__aarch64_cas4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(pthread_mutex_unlock.o): in function `__pthread_mutex_unlock_usercnt':
(.text+0x580): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x5c4): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(pthread_once.o): in function `__pthread_once_slow':
(.text+0x7c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(pthread_rwlock_rdlock.o): in function `___pthread_rwlock_rdlock':
(.text+0x40): undefined reference to `__aarch64_ldadd4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x90): undefined reference to `__aarch64_cas4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x108): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x124): undefined reference to `__aarch64_swp4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x19c): undefined reference to `__aarch64_cas4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x21c): undefined reference to `__aarch64_cas4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x264): undefined reference to `__aarch64_cas4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(pthread_rwlock_unlock.o): in function `___pthread_rwlock_unlock':
(.text+0x60): undefined reference to `__aarch64_cas4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xe0): undefined reference to `__aarch64_swp4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x138): undefined reference to `__aarch64_swp4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x164): undefined reference to `__aarch64_cas4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1ac): undefined reference to `__aarch64_cas4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1cc): undefined reference to `__aarch64_swp4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(pthread_rwlock_wrlock.o): in function `___pthread_rwlock_wrlock':
(.text+0x3c): undefined reference to `__aarch64_ldset4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x74): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xf4): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x158): undefined reference to `__aarch64_cas4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1c4): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1e0): undefined reference to `__aarch64_ldadd4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1f8): undefined reference to `__aarch64_ldadd4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x244): undefined reference to `__aarch64_cas4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x29c): undefined reference to `__aarch64_swp4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x2b8): undefined reference to `__aarch64_cas4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x388): undefined reference to `__aarch64_swp4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x39c): undefined reference to `__aarch64_cas4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x414): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(tpp.o): in function `__pthread_tpp_change_priority':
(.text+0x11c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x168): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(tpp.o): in function `__pthread_current_priority':
(.text+0x3ec): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x40c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(readdir64.o): in function `__readdir64':
(.text+0x38): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x6c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xc8): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(dl-lookup.o): in function `_dl_lookup_symbol_x':
(.text+0x139c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(dl-thread_gscope_wait.o): in function `__thread_gscope_wait':
(.text+0x20): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x6c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x10c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x180): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(dcigettext.o): in function `_nl_find_msg':
(.text+0x600): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x77c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x8c4): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x8e4): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x960): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x9bc): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(funlockfile.o): in function `__funlockfile':
(.text+0x44): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(reg-modifier.o): in function `__register_printf_modifier':
(.text+0x78): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x108): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(reg-printf.o): in function `__register_printf_specifier':
(.text+0x3c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x6c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(reg-type.o): in function `__register_printf_type':
(.text+0x28): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x70): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(nptl-stack.o): in function `__nptl_deallocate_stack':
(.text+0x160): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x1fc): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x23c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(rewinddir.o): in function `__rewinddir':
(.text+0x20): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x4c): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(dl-execstack.o): in function `_dl_make_stacks_executable':
(.text+0x64): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0xd4): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(dl-profile.o): in function `_dl_mcount':
(.text+0x7b4): undefined reference to `__aarch64_ldadd4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x7fc): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x81c): undefined reference to `__aarch64_cas4_acq'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x834): undefined reference to `__aarch64_ldadd4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x850): undefined reference to `__aarch64_ldadd4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x89c): undefined reference to `__aarch64_ldadd4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: (.text+0x8b8): undefined reference to `__aarch64_ldadd4_relax'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(dl-runtime.o): in function `_dl_fixup':
(.text+0x168): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(dl-runtime.o): in function `_dl_profile_fixup':
(.text+0x414): undefined reference to `__aarch64_swp4_rel'
/nix/store/3ppcslxcxk3xhhgaka1n3kbi79zs27ah-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: /nix/store/5fmq6p2vf2apf366s6v8pgi62s88hs92-glibc-aarch64-unknown-linux-gnu-2.38-27-static/lib/libc.a(dl-sym.o): in function `do_sym':
(.text+0x244): undefined reference to `__aarch64_swp4_rel'
collect2: error: ld returned 1 exit status
```
### Notify maintainers

@Synthetica9 @vcunat @Ericson2314

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285016
