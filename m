From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: racket
Date: Wed, 08 Jan 2025 18:17:01 +0000
Message-ID: <372197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372197
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build racket

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/bbjky4mz4l7gg10idz91fdzh3sdpb223-racket-8.14-src.tgz
source root is racket-8.14
setting SOURCE_DATE_EPOCH to timestamp 1723220197 of file racket-8.14/README
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/viyda1ap54szwcq3kgsv98jpgf37xxdw-force-cs-variant.patch
patching file collects/setup/variant.rkt
applying patch /nix/store/gq4afff0b96n8hqgcrhiyvv0zprqaf46-force-remove-codesign-then-add.patch
patching file src/mac/codesign.rkt
Hunk #1 succeeded at 20 with fuzz 2 (offset 2 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./src/bc/foreign/libffi/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./src/lt/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./src/bc/foreign/libffi/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./src/lt/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
substituteStream() in derivation racket-8.14: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'src/lt/configure')
substituteStream() in derivation racket-8.14: WARNING: pattern /bin/cp doesn't match anything in file 'src/lt/configure'
substituteStream() in derivation racket-8.14: WARNING: pattern /bin/ln doesn't match anything in file 'src/lt/configure'
substituteStream() in derivation racket-8.14: WARNING: pattern /bin/rm doesn't match anything in file 'src/lt/configure'
substituteStream() in derivation racket-8.14: WARNING: pattern /bin/true doesn't match anything in file 'src/lt/configure'
substituteStream() in derivation racket-8.14: WARNING: pattern /bin/cp doesn't match anything in file 'src/cs/c/configure'
substituteStream() in derivation racket-8.14: WARNING: pattern /bin/ln doesn't match anything in file 'src/cs/c/configure'
substituteStream() in derivation racket-8.14: WARNING: pattern /bin/rm doesn't match anything in file 'src/cs/c/configure'
substituteStream() in derivation racket-8.14: WARNING: pattern /bin/true doesn't match anything in file 'src/cs/c/configure'
substituteStream() in derivation racket-8.14: WARNING: pattern /usr/bin/uname doesn't match anything in file 'src/bc/src/string.c'
substituteStream() in derivation racket-8.14: WARNING: pattern /bin/cp doesn't match anything in file 'src/bc/src/string.c'
substituteStream() in derivation racket-8.14: WARNING: pattern /bin/ln doesn't match anything in file 'src/bc/src/string.c'
substituteStream() in derivation racket-8.14: WARNING: pattern /bin/rm doesn't match anything in file 'src/bc/src/string.c'
substituteStream() in derivation racket-8.14: WARNING: pattern /bin/true doesn't match anything in file 'src/bc/src/string.c'
patching script interpreter paths in ../configure
../configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/sh"
configure flags: --prefix=/nix/store/fyrjab8dr75zb26xifqc3yrcajz24s23-racket-8.14 --enable-dylib --enable-lt=/nix/store/zfny8476ck0nrcmb0lyb1hapm1lx72z5-libtool-2.4.7/bin/libtool --disable-strip --enable-xonx
=== Racket CS enabled
checking build system type... aarch64-apple-darwin23.6.0
checking host system type... aarch64-apple-darwin23.6.0
checking target system type... aarch64-apple-darwin23.6.0
=== Unix style enabled
=== CS executables without suffix enabled
=== Debug-symbol stripping disabled
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking for fmod in -lm... yes
checking for dlopen in -ldl... yes
checking for ranlib... ranlib
checking for ar... yes
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /nix/store/1bdb707v8jph12q0b3rjqwn1xwjkynp2-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/1bdb707v8jph12q0b3rjqwn1xwjkynp2-gnugrep-3.11/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking iconv.h usability... yes
checking iconv.h presence... yes
checking for iconv.h... yes
checking iconv is usable... yes -liconv
checking for nl_langinfo (CODESET)... yes
checking curses.h usability... yes
checking curses.h presence... yes
checking for curses.h... yes
checking term.h usability... yes
checking term.h presence... yes
checking for term.h... yes
checking curses is usable... yes -lncurses
checking size of void *... 8
configure: creating ./config.status
config.status: creating Makefile
config.status: creating cs_config.h
>>> Installation targets:
 executables        : ${exec_prefix}/bin/...
 core docs          : ${datarootdir}/doc/${PACKAGE}/...
 C libraries        : ${exec_prefix}/lib/...
 C headers          : ${prefix}/include/${PACKAGE}/...
 platform libraries : ${exec_prefix}/lib/${PACKAGE}/...
 common libraries   : ${datarootdir}/${PACKAGE}/...
 base collections   : ${exec_prefix}/share/${PACKAGE}/collects/...
 installed pkgs     : ${datadir}/${PACKAGE}/pkgs/...
 configuration      : ${prefix}/etc/${PACKAGE}/...
 .desktop files     : ${exec_prefix}/share/applications/...
 man pages          : ${datarootdir}/man/...
     where prefix = /nix/store/fyrjab8dr75zb26xifqc3yrcajz24s23-racket-8.14
  and datarootdir = ${prefix}/share
  and exec_prefix = ${prefix}
  and PACKAGE = racket
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash
mkdir -p bin
clang -O2 -DZUO_LIB_PATH='"'"../../zuo/lib"'"' -o bin/zuo ../zuo/zuo.c
bin/zuo . all MAKE="make"
cd cs/c/rktio/ && ../../../../rktio/configure --prefix=/nix/store/fyrjab8dr75zb26xifqc3yrcajz24s23-racket-8.14 CC=clang CC=clang CFLAGS=-g" "-O2 LDFLAGS=" "-Wl,-headerpad_max_install_names LIBS=-ldl" "-lm"  "-framework" "CoreFoundation" "-liconv"  "-lncurses AR=ar ARFLAGS=rc RANLIB=ranlib WINDRES=windres CPPFLAGS=" "-DRACKET_XONX"  "-DOS_X --enable-pthread --enable-iconv
checking build system type... aarch64-apple-darwin23.6.0
checking host system type... aarch64-apple-darwin23.6.0
checking target system type... aarch64-apple-darwin23.6.0
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking for ranlib... ranlib
checking for fmod in -lm... yes
checking for dlopen in -ldl... yes
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /nix/store/1bdb707v8jph12q0b3rjqwn1xwjkynp2-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/1bdb707v8jph12q0b3rjqwn1xwjkynp2-gnugrep-3.11/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for intptr_t... yes
checking for uintptr_t... yes
checking whether byte ordering is bigendian... no
checking for struct dirent.d_namelen... no
checking for struct dirent.d_namlen... yes
checking for xlocale.h... yes
checking for xlocale functions... yes
checking for getaddrinfo... yes
checking iconv.h usability... yes
checking iconv.h presence... yes
checking for iconv.h... yes
checking iconv is usable... yes
checking for nl_langinfo (CODESET)... yes
checking for mbsrtowcs... yes
checking for kqueue... yes
checking whether O_CLOEXEC is declared... yes
configure: creating ./config.status
config.status: creating Makefile
config.status: creating rktio_config.h
cd cs/c/ChezScheme/pb/zlib && ./configure
Checking for shared library support...
Building shared library libz.1.2.13.dylib with clang.
Checking for size_t... Yes.
Checking for off64_t... No.
Checking for fseeko... Yes.
Checking for strerror... Yes.
Checking for unistd.h... Yes.
Checking for stdarg.h... Yes.
Checking whether to use vs[n]printf() or s[n]printf()... using vs[n]printf().
Checking for vsnprintf() in stdio.h... Yes.
Checking for return value of vsnprintf()... Yes.
Checking for attribute(visibility) support... Yes.
cd cs/c/ChezScheme/pb/zlib && make static
make[1]: Entering directory '/private/tmp/nix-build-racket-8.14.drv-0/racket-8.14/src/build/cs/c/ChezScheme/pb/zlib'
clang -g -O2 -DRACKET_XONX  -DOS_X -DRACKET_XONX  -DOS_X -DHAVE_HIDDEN -I. -c -o example.o test/example.c
[1mtest/example.c:88:6: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
   88 | [0;34mvoid[0m test_compress(compr, comprLen, uncompr, uncomprLen)[0m
      | [0;1;32m     ^
[0m[1mtest/example.c:114:6: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  114 | [0;34mvoid[0m test_gzio(fname, uncompr, uncomprLen)[0m
      | [0;1;32m     ^
[0m[1mtest/example.c:200:6: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  200 | [0;34mvoid[0m test_deflate(compr, comprLen)[0m
      | [0;1;32m     ^
[0m[1mtest/example.c:238:6: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  238 | [0;34mvoid[0m test_inflate(compr, comprLen, uncompr, uncomprLen)[0m
      | [0;1;32m     ^
[0m[1mtest/example.c:279:6: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  279 | [0;34mvoid[0m test_large_deflate(compr, comprLen, uncompr, uncomprLen)[0m
      | [0;1;32m     ^
[0m[1mtest/example.c:334:6: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  334 | [0;34mvoid[0m test_large_inflate(compr, comprLen, uncompr, uncomprLen)[0m
      | [0;1;32m     ^
[0m[1mtest/example.c:375:6: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  375 | [0;34mvoid[0m test_flush(compr, comprLen)[0m
      | [0;1;32m     ^
[0m[1mtest/example.c:413:6: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  413 | [0;34mvoid[0m test_sync(compr, comprLen, uncompr, uncomprLen)[0m
      | [0;1;32m     ^
[0m[1mtest/example.c:456:6: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  456 | [0;34mvoid[0m test_dict_deflate(compr, comprLen)[0m
      | [0;1;32m     ^
[0m[1mtest/example.c:493:6: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  493 | [0;34mvoid[0m test_dict_inflate(compr, comprLen, uncompr, uncomprLen)[0m
      | [0;1;32m     ^
[0m[1mtest/example.c:544:5: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  544 | [0;34mint[0m main(argc, argv)[0m
      | [0;1;32m    ^
[0m11 warnings generated.
clang -g -O2 -DRACKET_XONX  -DOS_X -DRACKET_XONX  -DOS_X -DHAVE_HIDDEN  -c -o adler32.o adler32.c
In file included from adler32.c:8:
[1m./zutil.h:170:11: [0m[0;1;35mwarning: [0m[1m'OS_CODE' macro redefined [-Wmacro-redefined][0m
  170 | #  define OS_CODE [0;32m19[0m
      | [0;1;32m          ^
[0m[1m./zutil.h:141:11: [0m[0;1;36mnote: [0mprevious definition is here[0m
  141 | #  define OS_CODE  [0;32m7[0m
      | [0;1;32m          ^
[0m[1madler32.c:63:15: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
   63 | uLong ZEXPORT adler32_z(adler, buf, len)[0m
      | [0;1;32m              ^
[0m[1madler32.c:134:15: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  134 | uLong ZEXPORT adler32(adler, buf, len)[0m
      | [0;1;32m              ^
[0m[1madler32.c:143:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  143 | local uLong adler32_combine_(adler1, adler2, len2)[0m
      | [0;1;32m            ^
[0m[1madler32.c:172:15: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  172 | uLong ZEXPORT adler32_combine(adler1, adler2, len2)[0m
      | [0;1;32m              ^
[0m[1madler32.c:180:15: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  180 | uLong ZEXPORT adler32_combine64(adler1, adler2, len2)[0m
      | [0;1;32m              ^
[0m6 warnings generated.
clang -g -O2 -DRACKET_XONX  -DOS_X -DRACKET_XONX  -DOS_X -DHAVE_HIDDEN  -c -o crc32.o crc32.c
In file included from crc32.c:30:
[1m./zutil.h:170:11: [0m[0;1;35mwarning: [0m[1m'OS_CODE' macro redefined [-Wmacro-redefined][0m
  170 | #  define OS_CODE [0;32m19[0m
      | [0;1;32m          ^
[0m[1m./zutil.h:141:11: [0m[0;1;36mnote: [0mprevious definition is here[0m
  141 | #  define OS_CODE  [0;32m7[0m
      | [0;1;32m          ^
[0m[1mcrc32.c:551:15: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  551 | local z_crc_t multmodp(a, b)[0m
      | [0;1;32m              ^
[0m[1mcrc32.c:575:15: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  575 | local z_crc_t x2nmodp(n, k)[0m
      | [0;1;32m              ^
[0m[1mcrc32.c:622:23: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  622 | [0;34munsigned[0m [0;34mlong[0m ZEXPORT crc32_z(crc, buf, len)[0m
      | [0;1;32m                      ^
[0m[1mcrc32.c:1072:23: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1072 | [0;34munsigned[0m [0;34mlong[0m ZEXPORT crc32(crc, buf, len)[0m
      | [0;1;32m                      ^
[0m[1mcrc32.c:1081:15: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1081 | uLong ZEXPORT crc32_combine64(crc1, crc2, len2)[0m
      | [0;1;32m              ^
[0m[1mcrc32.c:1093:15: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1093 | uLong ZEXPORT crc32_combine(crc1, crc2, len2)[0m
      | [0;1;32m              ^
[0m[1mcrc32.c:1102:15: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1102 | uLong ZEXPORT crc32_combine_gen64(len2)[0m
      | [0;1;32m              ^
[0m[1mcrc32.c:1112:15: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1112 | uLong ZEXPORT crc32_combine_gen(len2)[0m
      | [0;1;32m              ^
[0m[1mcrc32.c:1119:15: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1119 | uLong ZEXPORT crc32_combine_op(crc1, crc2, op)[0m
      | [0;1;32m              ^
[0m10 warnings generated.
clang -g -O2 -DRACKET_XONX  -DOS_X -DRACKET_XONX  -DOS_X -DHAVE_HIDDEN  -c -o deflate.o deflate.c
In file included from deflate.c:52:
In file included from ./deflate.h:16:
[1m./zutil.h:170:11: [0m[0;1;35mwarning: [0m[1m'OS_CODE' macro redefined [-Wmacro-redefined][0m
  170 | #  define OS_CODE [0;32m19[0m
      | [0;1;32m          ^
[0m[1m./zutil.h:141:11: [0m[0;1;36mnote: [0mprevious definition is here[0m
  141 | #  define OS_CODE  [0;32m7[0m
      | [0;1;32m          ^
[0m[1mdeflate.c:198:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  198 | local [0;34mvoid[0m slide_hash(s)[0m
      | [0;1;32m           ^
[0m[1mdeflate.c:225:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  225 | [0;34mint[0m ZEXPORT deflateInit_(strm, level, version, stream_size)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:237:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  237 | [0;34mint[0m ZEXPORT deflateInit2_(strm, level, method, windowBits, memLevel, strategy,[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:389:11: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  389 | local [0;34mint[0m deflateStateCheck(strm)[0m
      | [0;1;32m          ^
[0m[1mdeflate.c:412:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  412 | [0;34mint[0m ZEXPORT deflateSetDictionary(strm, dictionary, dictLength)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:481:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  481 | [0;34mint[0m ZEXPORT deflateGetDictionary(strm, dictionary, dictLength)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:503:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  503 | [0;34mint[0m ZEXPORT deflateResetKeep(strm)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:541:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  541 | [0;34mint[0m ZEXPORT deflateReset(strm)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:553:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  553 | [0;34mint[0m ZEXPORT deflateSetHeader(strm, head)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:564:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  564 | [0;34mint[0m ZEXPORT deflatePending(strm, pending, bits)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:578:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  578 | [0;34mint[0m ZEXPORT deflatePrime(strm, bits, value)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:605:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  605 | [0;34mint[0m ZEXPORT deflateParams(strm, level, strategy)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:654:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  654 | [0;34mint[0m ZEXPORT deflateTune(strm, good_length, max_lazy, nice_length, max_chain)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:696:15: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  696 | uLong ZEXPORT deflateBound(strm, sourceLen)[0m
      | [0;1;32m              ^
[0m[1mdeflate.c:768:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  768 | local [0;34mvoid[0m putShortMSB(s, b)[0m
      | [0;1;32m           ^
[0m[1mdeflate.c:782:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  782 | local [0;34mvoid[0m flush_pending(strm)[0m
      | [0;1;32m           ^
[0m[1mdeflate.c:815:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  815 | [0;34mint[0m ZEXPORT deflate(strm, flush)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:1130:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1130 | [0;34mint[0m ZEXPORT deflateEnd(strm)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:1156:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1156 | [0;34mint[0m ZEXPORT deflateCopy(dest, source)[0m
      | [0;1;32m            ^
[0m[1mdeflate.c:1215:16: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1215 | local [0;34munsigned[0m read_buf(strm, buf, size)[0m
      | [0;1;32m               ^
[0m[1mdeflate.c:1245:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1245 | local [0;34mvoid[0m lm_init(s)[0m
      | [0;1;32m           ^
[0m[1mdeflate.c:1278:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1278 | local uInt longest_match(s, cur_match)[0m
      | [0;1;32m           ^
[0m[1mdeflate.c:1527:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1527 | local [0;34mvoid[0m fill_window(s)[0m
      | [0;1;32m           ^
[0m[1mdeflate.c:1690:19: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1690 | local block_state deflate_stored(s, flush)[0m
      | [0;1;32m                  ^
[0m[1mdeflate.c:1877:19: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1877 | local block_state deflate_fast(s, flush)[0m
      | [0;1;32m                  ^
[0m[1mdeflate.c:1979:19: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1979 | local block_state deflate_slow(s, flush)[0m
      | [0;1;32m                  ^
[0m[1mdeflate.c:2110:19: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 2110 | local block_state deflate_rle(s, flush)[0m
      | [0;1;32m                  ^
[0m[1mdeflate.c:2184:19: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 2184 | local block_state deflate_huff(s, flush)[0m
      | [0;1;32m                  ^
[0m29 warnings generated.
clang -g -O2 -DRACKET_XONX  -DOS_X -DRACKET_XONX  -DOS_X -DHAVE_HIDDEN  -c -o infback.o infback.c
In file included from infback.c:13:
[1m./zutil.h:170:11: [0m[0;1;35mwarning: [0m[1m'OS_CODE' macro redefined [-Wmacro-redefined][0m
  170 | #  define OS_CODE [0;32m19[0m
      | [0;1;32m          ^
[0m[1m./zutil.h:141:11: [0m[0;1;36mnote: [0mprevious definition is here[0m
  141 | #  define OS_CODE  [0;32m7[0m
      | [0;1;32m          ^
[0m[1minfback.c:28:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
   28 | [0;34mint[0m ZEXPORT inflateBackInit_(strm, windowBits, window, version, stream_size)[0m
      | [0;1;32m            ^
[0m[1minfback.c:83:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
   83 | local [0;34mvoid[0m fixedtables(state)[0m
      | [0;1;32m           ^
[0m[1minfback.c:251:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  251 | [0;34mint[0m ZEXPORT inflateBack(strm, in, in_desc, out, out_desc)[0m
      | [0;1;32m            ^
[0m[1minfback.c:635:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  635 | [0;34mint[0m ZEXPORT inflateBackEnd(strm)[0m
      | [0;1;32m            ^
[0m5 warnings generated.
clang -g -O2 -DRACKET_XONX  -DOS_X -DRACKET_XONX  -DOS_X -DHAVE_HIDDEN  -c -o inffast.o inffast.c
In file included from inffast.c:6:
[1m./zutil.h:170:11: [0m[0;1;35mwarning: [0m[1m'OS_CODE' macro redefined [-Wmacro-redefined][0m
  170 | #  define OS_CODE [0;32m19[0m
      | [0;1;32m          ^
[0m[1m./zutil.h:141:11: [0m[0;1;36mnote: [0mprevious definition is here[0m
  141 | #  define OS_CODE  [0;32m7[0m
      | [0;1;32m          ^
[0m[1minffast.c:50:20: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
   50 | [0;34mvoid[0m ZLIB_INTERNAL inflate_fast(strm, start)[0m
      | [0;1;32m                   ^
[0m2 warnings generated.
clang -g -O2 -DRACKET_XONX  -DOS_X -DRACKET_XONX  -DOS_X -DHAVE_HIDDEN  -c -o inflate.o inflate.c
In file included from inflate.c:83:
[1m./zutil.h:170:11: [0m[0;1;35mwarning: [0m[1m'OS_CODE' macro redefined [-Wmacro-redefined][0m
  170 | #  define OS_CODE [0;32m19[0m
      | [0;1;32m          ^
[0m[1m./zutil.h:141:11: [0m[0;1;36mnote: [0mprevious definition is here[0m
  141 | #  define OS_CODE  [0;32m7[0m
      | [0;1;32m          ^
[0m[1minflate.c:105:11: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  105 | local [0;34mint[0m inflateStateCheck(strm)[0m
      | [0;1;32m          ^
[0m[1minflate.c:119:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  119 | [0;34mint[0m ZEXPORT inflateResetKeep(strm)[0m
      | [0;1;32m            ^
[0m[1minflate.c:145:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  145 | [0;34mint[0m ZEXPORT inflateReset(strm)[0m
      | [0;1;32m            ^
[0m[1minflate.c:158:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  158 | [0;34mint[0m ZEXPORT inflateReset2(strm, windowBits)[0m
      | [0;1;32m            ^
[0m[1minflate.c:198:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  198 | [0;34mint[0m ZEXPORT inflateInit2_(strm, windowBits, version, stream_size)[0m
      | [0;1;32m            ^
[0m[1minflate.c:242:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  242 | [0;34mint[0m ZEXPORT inflateInit_(strm, version, stream_size)[0m
      | [0;1;32m            ^
[0m[1minflate.c:250:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  250 | [0;34mint[0m ZEXPORT inflatePrime(strm, bits, value)[0m
      | [0;1;32m            ^
[0m[1minflate.c:281:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  281 | local [0;34mvoid[0m fixedtables(state)[0m
      | [0;1;32m           ^
[0m[1minflate.c:399:11: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  399 | local [0;34mint[0m updatewindow(strm, end, copy)[0m
      | [0;1;32m          ^
[0m[1minflate.c:625:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  625 | [0;34mint[0m ZEXPORT inflate(strm, flush)[0m
      | [0;1;32m            ^
[0m[1minflate.c:1304:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1304 | [0;34mint[0m ZEXPORT inflateEnd(strm)[0m
      | [0;1;32m            ^
[0m[1minflate.c:1318:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1318 | [0;34mint[0m ZEXPORT inflateGetDictionary(strm, dictionary, dictLength)[0m
      | [0;1;32m            ^
[0m[1minflate.c:1341:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1341 | [0;34mint[0m ZEXPORT inflateSetDictionary(strm, dictionary, dictLength)[0m
      | [0;1;32m            ^
[0m[1minflate.c:1376:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1376 | [0;34mint[0m ZEXPORT inflateGetHeader(strm, head)[0m
      | [0;1;32m            ^
[0m[1minflate.c:1404:16: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1404 | local [0;34munsigned[0m syncsearch(have, buf, len)[0m
      | [0;1;32m               ^
[0m[1minflate.c:1427:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1427 | [0;34mint[0m ZEXPORT inflateSync(strm)[0m
      | [0;1;32m            ^
[0m[1minflate.c:1485:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1485 | [0;34mint[0m ZEXPORT inflateSyncPoint(strm)[0m
      | [0;1;32m            ^
[0m[1minflate.c:1495:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1495 | [0;34mint[0m ZEXPORT inflateCopy(dest, source)[0m
      | [0;1;32m            ^
[0m[1minflate.c:1542:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1542 | [0;34mint[0m ZEXPORT inflateUndermine(strm, subvert)[0m
      | [0;1;32m            ^
[0m[1minflate.c:1560:13: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1560 | [0;34mint[0m ZEXPORT inflateValidate(strm, check)[0m
      | [0;1;32m            ^
[0m[1minflate.c:1575:14: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1575 | [0;34mlong[0m ZEXPORT inflateMark(strm)[0m
      | [0;1;32m             ^
[0m[1minflate.c:1588:23: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1588 | [0;34munsigned[0m [0;34mlong[0m ZEXPORT inflateCodesUsed(strm)[0m
      | [0;1;32m                      ^
[0m23 warnings generated.
clang -g -O2 -DRACKET_XONX  -DOS_X -DRACKET_XONX  -DOS_X -DHAVE_HIDDEN  -c -o inftrees.o inftrees.c
In file included from inftrees.c:6:
[1m./zutil.h:170:11: [0m[0;1;35mwarning: [0m[1m'OS_CODE' macro redefined [-Wmacro-redefined][0m
  170 | #  define OS_CODE [0;32m19[0m
      | [0;1;32m          ^
[0m[1m./zutil.h:141:11: [0m[0;1;36mnote: [0mprevious definition is here[0m
  141 | #  define OS_CODE  [0;32m7[0m
      | [0;1;32m          ^
[0m[1minftrees.c:32:19: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
   32 | [0;34mint[0m ZLIB_INTERNAL inflate_table(type, lens, codes, table, bits, work)[0m
      | [0;1;32m                  ^
[0m2 warnings generated.
clang -g -O2 -DRACKET_XONX  -DOS_X -DRACKET_XONX  -DOS_X -DHAVE_HIDDEN  -c -o trees.o trees.c
In file included from trees.c:37:
In file included from ./deflate.h:16:
[1m./zutil.h:170:11: [0m[0;1;35mwarning: [0m[1m'OS_CODE' macro redefined [-Wmacro-redefined][0m
  170 | #  define OS_CODE [0;32m19[0m
      | [0;1;32m          ^
[0m[1m./zutil.h:141:11: [0m[0;1;36mnote: [0mprevious definition is here[0m
  141 | #  define OS_CODE  [0;32m7[0m
      | [0;1;32m          ^
[0m[1mtrees.c:379:20: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  379 | [0;34mvoid[0m ZLIB_INTERNAL _tr_init(s)[0m
      | [0;1;32m                   ^
[0m[1mtrees.c:407:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  407 | local [0;34mvoid[0m init_block(s)[0m
      | [0;1;32m           ^
[0m[1mtrees.c:451:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  451 | local [0;34mvoid[0m pqdownheap(s, tree, k)[0m
      | [0;1;32m           ^
[0m[1mtrees.c:486:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  486 | local [0;34mvoid[0m gen_bitlen(s, desc)[0m
      | [0;1;32m           ^
[0m[1mtrees.c:572:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  572 | local [0;34mvoid[0m gen_codes(tree, max_code, bl_count)[0m
      | [0;1;32m           ^
[0m[1mtrees.c:615:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  615 | local [0;34mvoid[0m build_tree(s, desc)[0m
      | [0;1;32m           ^
[0m[1mtrees.c:703:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  703 | local [0;34mvoid[0m scan_tree(s, tree, max_code)[0m
      | [0;1;32m           ^
[0m[1mtrees.c:748:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  748 | local [0;34mvoid[0m send_tree(s, tree, max_code)[0m
      | [0;1;32m           ^
[0m[1mtrees.c:799:11: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  799 | local [0;34mint[0m build_bl_tree(s)[0m
      | [0;1;32m          ^
[0m[1mtrees.c:834:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  834 | local [0;34mvoid[0m send_all_trees(s, lcodes, dcodes, blcodes)[0m
      | [0;1;32m           ^
[0m[1mtrees.c:863:20: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  863 | [0;34mvoid[0m ZLIB_INTERNAL _tr_stored_block(s, buf, stored_len, last)[0m
      | [0;1;32m                   ^
[0m[1mtrees.c:887:20: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  887 | [0;34mvoid[0m ZLIB_INTERNAL _tr_flush_bits(s)[0m
      | [0;1;32m                   ^
[0m[1mtrees.c:897:20: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  897 | [0;34mvoid[0m ZLIB_INTERNAL _tr_align(s)[0m
      | [0;1;32m                   ^
[0m[1mtrees.c:912:20: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  912 | [0;34mvoid[0m ZLIB_INTERNAL _tr_flush_block(s, buf, stored_len, last)[0m
      | [0;1;32m                   ^
[0m[1mtrees.c:1014:19: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1014 | [0;34mint[0m ZLIB_INTERNAL _tr_tally(s, dist, lc)[0m
      | [0;1;32m                  ^
[0m[1mtrees.c:1042:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1042 | local [0;34mvoid[0m compress_block(s, ltree, dtree)[0m
      | [0;1;32m           ^
[0m[1mtrees.c:1102:11: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1102 | local [0;34mint[0m detect_data_type(s)[0m
      | [0;1;32m          ^
[0m[1mtrees.c:1136:16: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1136 | local [0;34munsigned[0m bi_reverse(code, len)[0m
      | [0;1;32m               ^
[0m[1mtrees.c:1151:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1151 | local [0;34mvoid[0m bi_flush(s)[0m
      | [0;1;32m           ^
[0m[1mtrees.c:1168:12: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
 1168 | local [0;34mvoid[0m bi_windup(s)[0m
      | [0;1;32m           ^
[0m21 warnings generated.
clang -g -O2 -DRACKET_XONX  -DOS_X -DRACKET_XONX  -DOS_X -DHAVE_HIDDEN  -c -o zutil.o zutil.c
In file included from zutil.c:8:
[1m./zutil.h:170:11: [0m[0;1;35mwarning: [0m[1m'OS_CODE' macro redefined [-Wmacro-redefined][0m
  170 | #  define OS_CODE [0;32m19[0m
      | [0;1;32m          ^
[0m[1m./zutil.h:141:11: [0m[0;1;36mnote: [0mprevious definition is here[0m
  141 | #  define OS_CODE  [0;32m7[0m
      | [0;1;32m          ^
[0mIn file included from zutil.c:10:
In file included from ./gzguts.h:21:
[1m/nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:210:7: [0m[0;1;31merror: [0m[1mexpected identifier or '('[0m
  210 | FILE    *fdopen([0;34mint[0m, [0;34mconst[0m [0;34mchar[0m *) __DARWIN_ALIAS_STARTING(__MAC_10_6, __IPHONE_2_0, __DARWIN_ALIAS(fdopen));[0m
      | [0;1;32m         ^
[0m[1m./zutil.h:147:33: [0m[0;1;36mnote: [0mexpanded from macro 'fdopen'[0m
  147 | #        define fdopen(fd,mode) NULL [0;33m/* No fdopen() */[0m
      | [0;1;32m                                ^
[0m[1m/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/resource-root/include/__stddef_null.h:26:16: [0m[0;1;36mnote: [0mexpanded from macro 'NULL'[0m
   26 | #define NULL (([0;34mvoid[0m*)[0;32m0[0m)[0m
      | [0;1;32m               ^
[0mIn file included from zutil.c:10:
In file included from ./gzguts.h:21:
[1m/nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:210:7: [0m[0;1;31merror: [0m[1mexpected ')'[0m
[1m./zutil.h:147:33: [0m[0;1;36mnote: [0mexpanded from macro 'fdopen'[0m
  147 | #        define fdopen(fd,mode) NULL [0;33m/* No fdopen() */[0m
      | [0;1;32m                                ^
[0m[1m/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/resource-root/include/__stddef_null.h:26:16: [0m[0;1;36mnote: [0mexpanded from macro 'NULL'[0m
   26 | #define NULL (([0;34mvoid[0m*)[0;32m0[0m)[0m
      | [0;1;32m               ^
[0m[1m/nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:210:7: [0m[0;1;36mnote: [0mto match this '('[0m
[1m./zutil.h:147:33: [0m[0;1;36mnote: [0mexpanded from macro 'fdopen'[0m
  147 | #        define fdopen(fd,mode) NULL [0;33m/* No fdopen() */[0m
      | [0;1;32m                                ^
[0m[1m/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/resource-root/include/__stddef_null.h:26:15: [0m[0;1;36mnote: [0mexpanded from macro 'NULL'[0m
   26 | #define NULL (([0;34mvoid[0m*)[0;32m0[0m)[0m
      | [0;1;32m              ^
[0mIn file included from zutil.c:10:
In file included from ./gzguts.h:21:
[1m/nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:210:7: [0m[0;1;31merror: [0m[1mexpected ')'[0m
  210 | FILE    *fdopen([0;34mint[0m, [0;34mconst[0m [0;34mchar[0m *) __DARWIN_ALIAS_STARTING(__MAC_10_6, __IPHONE_2_0, __DARWIN_ALIAS(fdopen));[0m
      | [0;1;32m         ^
[0m[1m./zutil.h:147:33: [0m[0;1;36mnote: [0mexpanded from macro 'fdopen'[0m
  147 | #        define fdopen(fd,mode) NULL [0;33m/* No fdopen() */[0m
      | [0;1;32m                                ^
[0m[1m/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/resource-root/include/__stddef_null.h:26:22: [0m[0;1;36mnote: [0mexpanded from macro 'NULL'[0m
   26 | #define NULL (([0;34mvoid[0m*)[0;32m0[0m)[0m
      | [0;1;32m                     ^
[0m[1m/nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:210:7: [0m[0;1;36mnote: [0mto match this '('[0m
[1m./zutil.h:147:33: [0m[0;1;36mnote: [0mexpanded from macro 'fdopen'[0m
  147 | #        define fdopen(fd,mode) NULL [0;33m/* No fdopen() */[0m
      | [0;1;32m                                ^
[0m[1m/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/resource-root/include/__stddef_null.h:26:14: [0m[0;1;36mnote: [0mexpanded from macro 'NULL'[0m
   26 | #define NULL (([0;34mvoid[0m*)[0;32m0[0m)[0m
      | [0;1;32m             ^
[0m[1mzutil.c:135:22: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  135 | [0;34mconst[0m [0;34mchar[0m * ZEXPORT zError(err)[0m
      | [0;1;32m                     ^
[0m[1mzutil.c:307:22: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  307 | voidpf ZLIB_INTERNAL zcalloc(opaque, items, size)[0m
      | [0;1;32m                     ^
[0m[1mzutil.c:317:20: [0m[0;1;35mwarning: [0m[1ma function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype][0m
  317 | [0;34mvoid[0m ZLIB_INTERNAL zcfree(opaque, ptr)[0m
      | [0;1;32m                   ^
[0m4 warnings and 3 errors generated.
make[1]: *** [Makefile:180: zutil.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-racket-8.14.drv-0/racket-8.14/src/build/cs/c/ChezScheme/pb/zlib'
[91mzlib make failed
[0m in build-one
 in loop
 in module->hash
make: *** [Makefile:22: all] Error 1
```
## Additional context

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixpkgs"`
 - channels(dpk): `""`
 - nixpkgs: `/nix/store/ydgp4iwfsn2v9dd0nisij69zk2rb17gb-source`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372197
