From: "hamsolo42" <hamsolo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: steghide fails to build due to libmcrypt failing to build
Date: Sat, 28 Dec 2024 21:42:49 +0000
Message-ID: <368927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368927
X-GitHub-Login: hamsolo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Installing steghide package using `systemPackages = pkgs.steghide`
2. On `nixos-unstable` branch channel using flakes
3. `nixos-rebuild`

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dwri14cg154mkzq1xy83i99fb20nm7zp-libmcrypt-2.5.8.tar.gz
source root is libmcrypt-2.5.8
setting SOURCE_DATE_EPOCH to timestamp 1171866796 of file libmcrypt-2.5.8/config.log
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/s3ar1ky3bk7sn00zfc7xkxgv73a0lzsm-libmcrypt-2.5.8
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
checking whether build environment is sane... yes
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether make sets $(MAKE)... (cached) yes
checking for C++ compiler default output file name... a.out
checking whether the C++ compiler works... yes
checking whether we are cross compiling... no
checking for suffix of executables... 
checking for suffix of object files... o
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking for style of include used by make... GNU
checking dependency style of g++... none
checking for gcc... gcc
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ANSI C... none needed
checking dependency style of gcc... none
checking how to run the C preprocessor... gcc -E
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
checking whether ln -s works... yes
checking whether make sets $(MAKE)... (cached) yes
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
checking whether ln -s works... yes
checking whether in maintanance mode... no
checking whether in dmalloc mode... no
checking whether to enable dynamic module loading... no
***
*** Dynamic loading has been disabled
checking which algorithms to include into library... cbc cfb ctr ecb ncfb nofb ofb stream threeway cast-128 gost rijndael-128 safer-sk64 twofish  arcfour cast-256 loki97 rijndael-192 saferplus wake  blowfish-compat des rijndael-256 serpent xtea  blowfish enigma rc2 safer-sk128 tripledes
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for egrep... grep -E
checking for ANSI C header files... no
checking for inline... inline
checking for an ANSI C-conforming const... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking argz.h usability... yes
checking argz.h presence... yes
checking for argz.h... yes
checking byteswap.h usability... yes
checking byteswap.h presence... yes
checking for byteswap.h... yes
checking dirent.h usability... yes
checking dirent.h presence... yes
checking for dirent.h... yes
checking dlfcn.h usability... yes
checking dlfcn.h presence... yes
checking for dlfcn.h... yes
checking endian.h usability... yes
checking endian.h presence... yes
checking for endian.h... yes
checking malloc.h usability... yes
checking malloc.h presence... yes
checking for malloc.h... yes
checking for memory.h... (cached) yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for strings.h... (cached) yes
checking sys/endian.h usability... no
checking sys/endian.h presence... no
checking for sys/endian.h... no
checking for sys/types.h... (cached) yes
checking sys/mman.h usability... yes
checking sys/mman.h presence... yes
checking for sys/mman.h... yes
checking limits.h usability... yes
checking limits.h presence... yes
checking for limits.h... yes
checking for unistd.h... (cached) yes
checking whether closedir returns void... no
checking for stdlib.h... (cached) yes
checking for GNU libc compatible malloc... yes
checking for working memcmp... yes
checking for stdlib.h... (cached) yes
checking for GNU libc compatible realloc... yes
checking for bzero... yes
checking for memmove... yes
checking for memset... yes
checking for mlock... yes
checking for readdir_r... yes
checking for strchr... yes
checking for strdup... yes
checking for strrchr... yes
checking for readdir,,... no
checking for bcopy,,... no
checking whether byte ordering is bigendian... no
checking for unsigned long int... yes
checking size of unsigned long int... 8
checking for unsigned int... yes
checking size of unsigned int... 4
checking for unsigned short int... yes
checking size of unsigned short int... 2
checking for unsigned char... yes
checking size of unsigned char... 1
checking for a sed that does not truncate output... /nix/store/abm77lnrkrkb58z6xp1qwjcr1xgkcfwm-gnused-4.9/bin/sed
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for ld option to reload object files... -r
checking for BSD-compatible nm... nm
checking how to recognise dependent libraries... (cached) pass_all
./configure: line 9300: /usr/bin/file: No such file or directory
checking for dlfcn.h... (cached) yes
checking how to run the C++ preprocessor... g++ -E
checking for g77... no
checking for f77... no
checking for xlf... no
checking for frt... no
checking for pgf77... no
checking for fort77... no
checking for fl32... no
checking for af77... no
checking for f90... no
checking for xlf90... no
checking for pgf90... no
checking for epcf90... no
checking for f95... no
checking for fort... no
checking for xlf95... no
checking for ifc... no
checking for efc... no
checking for pgf95... no
checking for lf95... no
checking for gfortran... no
checking whether we are using the GNU Fortran 77 compiler... no
checking whether  accepts -g... no
checking the maximum length of command line arguments... 32768
checking command to parse nm output from gcc object... ok
checking for objdir... .libs
checking for ar... ar
checking for ranlib... ranlib
checking for strip... strip
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC
checking if gcc PIC flag -fPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking whether the gcc linker (ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... ./configure: line 13071: /usr/bin/file: No such file or directory
GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking for shl_load... no
checking for shl_load in -ldld... no
checking for dlopen... yes
checking whether a program can dlopen itself... no
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
configure: creating libtool
appending configuration tag "CXX" to libtool
checking for ld used by g++... ld
checking if the linker (ld) is GNU ld... yes
checking whether the g++ linker (ld) supports shared libraries... yes
checking for g++ option to produce PIC... -fPIC
checking if g++ PIC flag -fPIC works... yes
checking if g++ static flag -static works... no
checking if g++ supports -c -o file.o... yes
checking whether the g++ linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... ./configure: line 17051: /usr/bin/file: No such file or directory
GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
appending configuration tag "F77" to libtool
configure: creating ./config.status
config.status: creating Makefile
config.status: creating libmcrypt.spec
config.status: creating lib/Makefile
config.status: creating doc/Makefile
config.status: creating src/Makefile
config.status: creating include/mutils/mcrypt.h
config.status: creating include/Makefile
config.status: creating modules/Makefile
config.status: creating modules/modes/Makefile
config.status: creating modules/algorithms/Makefile
config.status: creating lib/libmcrypt-config
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing default-1 commands
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
make  all-recursive
make[1]: Entering directory '/build/libmcrypt-2.5.8'
Making all in modules
make[2]: Entering directory '/build/libmcrypt-2.5.8/modules'
Making all in algorithms
make[3]: Entering directory '/build/libmcrypt-2.5.8/modules/algorithms'
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../../libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H  -I. -I. -I../.. -I. -I../..  -I../../lib    -g -O2 -c -o 3-way.lo 3-way.c
mkdir .libs
 gcc -DHAVE_CONFIG_H -I. -I. -I../.. -I. -I../.. -I../../lib -g -O2 -c 3-way.c  -fPIC -DPIC -o .libs/3-way.o
[01m[K3-way.c:[m[K In function '[01m[Kthreeway_LTX__mcrypt_set_key[m[K':
[01m[K3-way.c:41:9:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kmemmove[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
   41 |         [01;31m[Kmemmove[m[K(k, input_key, len);
      |         [01;31m[K^~~~~~~[m[K
[01m[K3-way.c:18:1:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<string.h>[m[K' or provide a declaration of '[01m[Kmemmove[m[K'
   17 | #include "3-way.h"
  +++ |+[32m[K#include <string.h>[m[K
   18 | 
[01m[K3-way.c:41:9:[m[K [01;35m[Kwarning: [m[Kincompatible implicit declaration of built-in function '[01m[Kmemmove[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch]8;;[m[K]
   41 |         [01;35m[Kmemmove[m[K(k, input_key, len);
      |         [01;35m[K^~~~~~~[m[K
[01m[K3-way.c:41:9:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<string.h>[m[K' or provide a declaration of '[01m[Kmemmove[m[K'
[01m[K3-way.c:[m[K At top level:
[01m[K3-way.c:72:6:[m[K [01;35m[Kwarning: [m[Kconflicting types for built-in function '[01m[Kgamma[m[K'; expected '[01m[Kdouble(double)[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch]8;;[m[K]
   72 | void [01;35m[Kgamma[m[K(word32 * a)
      |      [01;35m[K^~~~~[m[K
[01m[K3-way.c:[m[K In function '[01m[Kthreeway_LTX__mcrypt_self_test[m[K':
[01m[K3-way.c:294:19:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kcalloc[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  294 |         keyword = [01;31m[Kcalloc[m[K(1, _mcrypt_get_key_size());
      |                   [01;31m[K^~~~~~[m[K
[01m[K3-way.c:18:1:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdlib.h>[m[K' or provide a declaration of '[01m[Kcalloc[m[K'
   17 | #include "3-way.h"
  +++ |+[32m[K#include <stdlib.h>[m[K
   18 | 
[01m[K3-way.c:294:19:[m[K [01;35m[Kwarning: [m[Kincompatible implicit declaration of built-in function '[01m[Kcalloc[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch]8;;[m[K]
  294 |         keyword = [01;35m[Kcalloc[m[K(1, _mcrypt_get_key_size());
      |                   [01;35m[K^~~~~~[m[K
[01m[K3-way.c:294:19:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdlib.h>[m[K' or provide a declaration of '[01m[Kcalloc[m[K'
[01m[K3-way.c:305:15:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kmalloc[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  305 |         key = [01;31m[Kmalloc[m[K(_mcrypt_get_size());
      |               [01;31m[K^~~~~~[m[K
[01m[K3-way.c:305:15:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdlib.h>[m[K' or provide a declaration of '[01m[Kmalloc[m[K'
[01m[K3-way.c:305:15:[m[K [01;35m[Kwarning: [m[Kincompatible implicit declaration of built-in function '[01m[Kmalloc[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch]8;;[m[K]
[01m[K3-way.c:305:15:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdlib.h>[m[K' or provide a declaration of '[01m[Kmalloc[m[K'
[01m[K3-way.c:309:9:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kmemcpy[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  309 |         [01;31m[Kmemcpy[m[K(ciphertext, plaintext, blocksize);
      |         [01;31m[K^~~~~~[m[K
[01m[K3-way.c:309:9:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<string.h>[m[K' or provide a declaration of '[01m[Kmemcpy[m[K'
[01m[K3-way.c:309:9:[m[K [01;35m[Kwarning: [m[Kincompatible implicit declaration of built-in function '[01m[Kmemcpy[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch]8;;[m[K]
[01m[K3-way.c:309:9:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<string.h>[m[K' or provide a declaration of '[01m[Kmemcpy[m[K'
[01m[K3-way.c:312:9:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kfree[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  312 |         [01;31m[Kfree[m[K(keyword);
      |         [01;31m[K^~~~[m[K
[01m[K3-way.c:312:9:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdlib.h>[m[K' or provide a declaration of '[01m[Kfree[m[K'
[01m[K3-way.c:312:9:[m[K [01;35m[Kwarning: [m[Kincompatible implicit declaration of built-in function '[01m[Kfree[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch]8;;[m[K]
[01m[K3-way.c:312:9:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdlib.h>[m[K' or provide a declaration of '[01m[Kfree[m[K'
[01m[K3-way.c:317:17:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Ksprintf[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  317 |                 [01;31m[Ksprintf[m[K(&((char *) cipher_tmp)[2 * j], "%.2x",
      |                 [01;31m[K^~~~~~~[m[K
[01m[K3-way.c:18:1:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdio.h>[m[K' or provide a declaration of '[01m[Ksprintf[m[K'
   17 | #include "3-way.h"
  +++ |+[32m[K#include <stdio.h>[m[K
   18 | 
[01m[K3-way.c:317:17:[m[K [01;35m[Kwarning: [m[Kincompatible implicit declaration of built-in function '[01m[Ksprintf[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch]8;;[m[K]
  317 |                 [01;35m[Ksprintf[m[K(&((char *) cipher_tmp)[2 * j], "%.2x",
      |                 [01;35m[K^~~~~~~[m[K
[01m[K3-way.c:317:17:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdio.h>[m[K' or provide a declaration of '[01m[Ksprintf[m[K'
[01m[K3-way.c:321:13:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kstrcmp[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  321 |         if ([01;31m[Kstrcmp[m[K((char *) cipher_tmp, CIPHER) != 0) {
      |             [01;31m[K^~~~~~[m[K
[01m[K3-way.c:321:13:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<string.h>[m[K' or provide a declaration of '[01m[Kstrcmp[m[K'
[01m[K3-way.c:322:17:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kprintf[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  322 |                 [01;31m[Kprintf[m[K("failed compatibility\n");
      |                 [01;31m[K^~~~~~[m[K
[01m[K3-way.c:322:17:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdio.h>[m[K' or provide a declaration of '[01m[Kprintf[m[K'
[01m[K3-way.c:322:17:[m[K [01;35m[Kwarning: [m[Kincompatible implicit declaration of built-in function '[01m[Kprintf[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch]8;;[m[K]
[01m[K3-way.c:322:17:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdio.h>[m[K' or provide a declaration of '[01m[Kprintf[m[K'
[01m[K3-way.c:332:17:[m[K [01;35m[Kwarning: [m[Kincompatible implicit declaration of built-in function '[01m[Kprintf[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch]8;;[m[K]
  332 |                 [01;35m[Kprintf[m[K("failed internally\n");
      |                 [01;35m[K^~~~~~[m[K
[01m[K3-way.c:332:17:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdio.h>[m[K' or provide a declaration of '[01m[Kprintf[m[K'
make[3]: *** [Makefile:521: 3-way.lo] Error 1
make[3]: Leaving directory '/build/libmcrypt-2.5.8/modules/algorithms'
make[2]: *** [Makefile:245: all-recursive] Error 1
make[2]: Leaving directory '/build/libmcrypt-2.5.8/modules'
make[1]: *** [Makefile:290: all-recursive] Error 1
make[1]: Leaving directory '/build/libmcrypt-2.5.8'
make: *** [Makefile:215: all] Error 2

```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11-xanmod1, NixOS, 25.05 (Warbler), 25.05.20241217.d3c42f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`

## Notify maintainers
@AndersonTorres

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368927
