From: "ivvil" <ivvil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: newlib-i686-elf-4.5.0.20241231
Date: Fri, 11 Jul 2025 19:37:01 +0000
Message-ID: <424403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424403
X-GitHub-Login: ivvil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Run `nix build nixpkgs#pkgsCross.i686-embedded.buildPackages.gcc`
- The newlib dependency fails to build

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/282938357

### Relevant log output
```console
../.././libgloss/i386/cygmon-gmon.c: In function 'monstartup':
../.././libgloss/i386/cygmon-gmon.c:109:21: error: implicit declaration of function 'sbrk' [-Wimplicit-function-declaration]
  109 |   buffer = (char *) sbrk (monsize);
      |                     ^~~~
../.././libgloss/i386/cygmon-gmon.c:112:7: error: implicit declaration of function 'write'; did you mean 'fwrite'? [-Wimplicit-function-declaration]
  112 |       write (2, MSG , sizeof(MSG));
      |       ^~~~~
      |       fwrite
../.././libgloss/i386/cygmon-gmon.c:113:7: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
  113 |       return;
      |       ^~~~~~
../.././libgloss/i386/cygmon-gmon.c:89:1: note: declared here
   89 | monstartup(lowpc, highpc)
      | ^~~~~~~~~~
../.././libgloss/i386/cygmon-gmon.c:115:3: error: implicit declaration of function 'bzero' [-Wimplicit-function-declaration]
  115 |   bzero (buffer, monsize);
      |   ^~~~~
../.././libgloss/i386/cygmon-gmon.c:115:3: warning: incompatible implicit declaration of built-in function 'bzero' [-Wbuiltin-declaration-mismatch]
../.././libgloss/i386/cygmon-gmon.c:121:7: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
  121 |       return;
      |       ^~~~~~
../.././libgloss/i386/cygmon-gmon.c:89:1: note: declared here
   89 | monstartup(lowpc, highpc)
      | ^~~~~~~~~~
../.././libgloss/i386/cygmon-gmon.c:142:7: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
  142 |       return;
      |       ^~~~~~
../.././libgloss/i386/cygmon-gmon.c:89:1: note: declared here
   89 | monstartup(lowpc, highpc)
      | ^~~~~~~~~~
../.././libgloss/i386/cygmon-gmon.c:153:5: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
  153 |     return;
      |     ^~~~~~
../.././libgloss/i386/cygmon-gmon.c:89:1: note: declared here
   89 | monstartup(lowpc, highpc)
      | ^~~~~~~~~~
../.././libgloss/i386/cygmon-gmon.c:161:3: error: implicit declaration of function 'moncontrol' [-Wimplicit-function-declaration]
  161 |   moncontrol (1);
      |   ^~~~~~~~~~
../.././libgloss/i386/cygmon-gmon.c: In function '_mcleanup':
../.././libgloss/i386/cygmon-gmon.c:175:3: error: implicit declaration of function 'profil_write' [-Wimplicit-function-declaration]
  175 |   profil_write (1, sbuf, ssiz);
      |   ^~~~~~~~~~~~
../.././libgloss/i386/cygmon-gmon.c: At top level:
../.././libgloss/i386/cygmon-gmon.c:198:1: error: return type defaults to 'int' [-Wimplicit-int]
  198 | _mcount()
      | ^~~~~~~
../.././libgloss/i386/cygmon-gmon.c: In function '_mcount':
../.././libgloss/i386/cygmon-gmon.c:220:14: error: type defaults to 'int' in declaration of '_etext' [-Wimplicit-int]
  220 |       extern _etext();
      |              ^~~~~~
../.././libgloss/i386/cygmon-gmon.c:221:14: error: type defaults to 'int' in declaration of '_ftext' [-Wimplicit-int]
  221 |       extern _ftext();
      |              ^~~~~~
../.././libgloss/i386/cygmon-gmon.c:224:7: error: implicit declaration of function 'atexit' [-Wimplicit-function-declaration]
  224 |       atexit(_mcleanup);
      |       ^~~~~~
../.././libgloss/i386/cygmon-gmon.c:66:1: note: 'atexit' is defined in header '<stdlib.h>'; this is probably fixable by adding '#include <stdlib.h>'
   65 | #include "cygmon-gmon.h"
  +++ |+#include <stdlib.h>
   66 | 
../.././libgloss/i386/cygmon-gmon.c:326:3: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
  326 |   return;               /* normal return restores saved registers */
      |   ^~~~~~
../.././libgloss/i386/cygmon-gmon.c:198:1: note: declared here
  198 | _mcount()
      | ^~~~~~~
../.././libgloss/i386/cygmon-gmon.c: At top level:
  CC       libnosys/read.o
../.././libgloss/i386/cygmon-gmon.c:340:1: error: return type defaults to 'int' [-Wimplicit-int]
  340 | moncontrol(mode)
      | ^~~~~~~~~~
../.././libgloss/i386/cygmon-gmon.c: In function 'moncontrol':
../.././libgloss/i386/cygmon-gmon.c:346:7: error: implicit declaration of function 'profil' [-Wimplicit-function-declaration]
  346 |       profil((unsigned short *)(sbuf + sizeof(struct phdr)),
      |       ^~~~~~
  CC       libnosys/readlink.o
  CC       libnosys/sbrk.o
  CC       libnosys/stat.o
  CC       libnosys/symlink.o
  CC       libnosys/times.o
make[4]: *** [Makefile:7905: i386/i386_libcygmon_a-cygmon-gmon.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[5]: Entering directory '/build/newlib-4.5.0.20241231/i686-elf/libgloss'
if [ -z "" ]; then \
  true; \
else \
  rootpre=`${PWDCMD-pwd}`/; export rootpre; \
  srcrootpre=`cd ../.././libgloss; ${PWDCMD-pwd}`/; export srcrootpre; \
  lib=`echo "${rootpre}" | sed -e 's,^.*/\([^/][^/]*\)/$,\1,'`; \
  compiler="i686-elf-cc -B/build/newlib-4.5.0.20241231/i686-elf/newlib/ -isystem /build/newlib-4.5.0.20241231/i686-elf/newlib/targ-include -isystem /build/newlib-4.5.0.20241231/newlib/libc/include -B/build/newlib-4.5.0.20241231/i686-elf/libgloss/i386 -L/build/newlib-4.5.0.20241231/i686-elf/libgloss/libnosys -L/build/newlib-4.5.0.20241231/libgloss/i386   "; \
  for i in `${compiler} --print-multi-lib 2>/dev/null`; do \
    dir=`echo $i | sed -e 's/;.*$//'`; \
    if [ "${dir}" = "." ]; then \
      true; \
    else \
      if [ -d ../${dir}/${lib} ]; then \
        flags=`echo $i | sed -e 's/^[^;]*;//' -e 's/@/ -/g'`; \
        if (cd ../${dir}/${lib}; make "CC=i686-elf-cc -B/build/newlib-4.5.0.20241231/i686-elf/newlib/ -isystem /build/newlib-4.5.0.20241231/i686-elf/newlib/targ-include -isystem /build/newlib-4.5.0.20241231/newlib/libc/include -B/build/newlib-4.5.0.20241231/i686-elf/libgloss/i386 -L/build/newlib-4.5.0.20241231/i686-elf/libgloss/libnosys -L/build/newlib-4.5.0.20241231/libgloss/i386   " "CFLAGS=-g -O2" "CFLAGS_FOR_TARGET=-g -O2" "CCASFLAGS=-g -O2" "AR=i686-elf-ar" "RANLIB=i686-elf-ranlib" "AR_FLAGS=rc" "MAKEINFO=makeinfo --split-size=5000000 --split-size=5000000" "AS=/nix/store/6rzv08y2cj30v4knpwbkz60wf5rlmj8p-i686-elf-binutils-wrapper-2.44/bin/i686-elf-as" "LD=i686-elf-ld" "TARGET_CFLAGS=" "exec_prefix=/nix/store/w1lz0cisbi6yqazn3cibdyd6cb3drl07-newlib-i686-elf-4.5.0.20241231" "prefix=/nix/store/w1lz0cisbi6yqazn3cibdyd6cb3drl07-newlib-i686-elf-4.5.0.20241231" "tooldir=/nix/store/w1lz0cisbi6yqazn3cibdyd6cb3drl07-newlib-i686-elf-4.5.0.20241231/i686-elf" "infodir=/nix/store/w1lz0cisbi6yqazn3cibdyd6cb3drl07-newlib-i686-elf-4.5.0.20241231/share/info" "libdir=/nix/store/w1lz0cisbi6yqazn3cibdyd6cb3drl07-newlib-i686-elf-4.5.0.20241231/lib" "top_toollibdir=" "INSTALL=/nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c" "INSTALL_PROGRAM=/nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c" "INSTALL_DATA=/nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c -m 644" "DESTDIR=" \
                        CFLAGS="-g -O2 ${flags}" \
                        CCASFLAGS="-g -O2 ${flags}" \
                        FCFLAGS=" ${flags}" \
                        FFLAGS=" ${flags}" \
                        ADAFLAGS=" ${flags}" \
                        prefix="/nix/store/w1lz0cisbi6yqazn3cibdyd6cb3drl07-newlib-i686-elf-4.5.0.20241231" \
                        exec_prefix="/nix/store/w1lz0cisbi6yqazn3cibdyd6cb3drl07-newlib-i686-elf-4.5.0.20241231" \
                        GCJFLAGS=" ${flags}" \
                        GOCFLAGS="-O2 -g ${flags}" \
                        CXXFLAGS="-g -O2  ${flags}" \
                        LIBCFLAGS="-g -O2 ${flags}" \
                        LIBCXXFLAGS="-g -O2  -fno-implicit-templates ${flags}" \
                        LDFLAGS=" ${flags}" \
                        MULTIFLAGS="${flags}" \
                        DESTDIR="" \
                        INSTALL="/nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c" \
                        INSTALL_DATA="/nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c -m 644" \
                        INSTALL_PROGRAM="/nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c" \
                        INSTALL_SCRIPT="/nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c" \
                        all); then \
          true; \
        else \
          exit 1; \
        fi; \
      else true; \
      fi; \
    fi; \
  done; \
fi
make[5]: Leaving directory '/build/newlib-4.5.0.20241231/i686-elf/libgloss'
porting.texi:565: warning: @ref node name should not contain `.'
porting.texi:742: warning: @ref node name should not contain `.'
porting.texi:933: warning: @ref node name should not contain `.'
make[4]: Leaving directory '/build/newlib-4.5.0.20241231/i686-elf/libgloss'
make[3]: *** [Makefile:9835: all-recursive] Error 1
make[3]: Leaving directory '/build/newlib-4.5.0.20241231/i686-elf/libgloss'
make[2]: *** [Makefile:3158: all] Error 2
make[2]: Leaving directory '/build/newlib-4.5.0.20241231/i686-elf/libgloss'
make[1]: *** [Makefile:9528: all-target-libgloss] Error 2
make[1]: Leaving directory '/build/newlib-4.5.0.20241231'
make: *** [Makefile:879: all] Error 2
```
### Additional context

Tried to prepare a cross compilation toolchain using `pkgs.pkgsCross.i686-embedded.buildPackages.gcc`, but the newlib dependency failed to build.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/cd7fkv2r1nflz758r8bsnqfvkq7f72wj-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424403
