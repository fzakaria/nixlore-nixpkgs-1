From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnucash
Date: Sat, 21 Jun 2025 11:55:26 +0000
Message-ID: <418717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418717
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```console
$ nix registry list | grep nixpkgs
global flake:nixpkgs github:NixOS/nixpkgs/nixpkgs-unstable

$ nix run nixpkgs#gnucash
$ nix log nixpkgs#gnucash
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qj9cfra56x85vhrpg59jhmw6x554vd9r-gnucash-5.11.tar.bz2
source root is gnucash-5.11
setting SOURCE_DATE_EPOCH to timestamp 1743307512 of file "gnucash-5.11/po/gnucash.pot"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/k2zw81ax4i30nfm2f33hsswciw9ycn1b-0001-disable-date-and-time-tests.patch
patching file libgnucash/engine/test/CMakeLists.txt
Hunk #1 succeeded at 168 (offset 1 line).
applying patch /nix/store/b3w5rnqfnx4lm019y1z5bmj63q4iy8d6-0002-disable-gnc-fq-update.patch
patching file libgnucash/quotes/CMakeLists.txt
applying patch /nix/store/l69ks1a0vf4yyikh2rgaa8ikrb8i1n77-0003-remove-valgrind.patch
patching file gnucash/CMakeLists.txt
Hunk #1 succeeded at 174 (offset 5 lines).
Hunk #2 succeeded at 256 (offset 4 lines).
applying patch /nix/store/xkig0n61k0c6c7wpzmx3bc8hzqw46hbn-0004-exec-fq-wrapper.patch
patching file libgnucash/app-utils/gnc-quotes.cpp
applying patch /nix/store/5j1z2hs8hfrwax1rkmw0zd2qzp1pviwh-0005-python-env.patch
patching file bindings/python/__init__.py
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/lfmdpd4431gawnqvicq2bvnc9fviz4nv-gnucash-5.11/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/lfmdpd4431gawnqvicq2bvnc9fviz4nv-gnucash-5.11/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/lfmdpd4431gawnqvicq2bvnc9fviz4nv-gnucash-5.11/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/lfmdpd4431gawnqvicq2bvnc9fviz4nv-gnucash-5.11/share/doc/gnucash -DCMAKE_INSTALL_INFODIR=/nix/store/lfmdpd4431gawnqvicq2bvnc9fviz4nv-gnucash-5.11/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/lfmdpd4431gawnqvicq2bvnc9fviz4nv-gnucash-5.11/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/lfmdpd4431gawnqvicq2bvnc9fviz4nv-gnucash-5.11/include -DCMAKE_INSTALL_SBINDIR=/nix/store/lfmdpd4431gawnqvicq2bvnc9fviz4nv-gnucash-5.11/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/lfmdpd4431gawnqvicq2bvnc9fviz4nv-gnucash-5.11/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/lfmdpd4431gawnqvicq2bvnc9fviz4nv-gnucash-5.11/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/lfmdpd4431gawnqvicq2bvnc9fviz4nv-gnucash-5.11 -DWITH_PYTHON=\"ON\" -DPYTHON_SYSCONFIG_BUILD=\"\$out\"
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found UnixCommands: /nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found PkgConfig: /nix/store/h5khrpnjj3fb182sc32fx1z75w0lhksy-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'glib-2.0>=2.56.1'
--   Found glib-2.0, version 2.84.2
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'gio-2.0'
--   Found gio-2.0, version 2.84.2
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'gobject-2.0'
--   Found gobject-2.0, version 2.84.2
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'gmodule-2.0'
--   Found gmodule-2.0, version 2.84.2
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'gthread-2.0'
--   Found gthread-2.0, version 2.84.2
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'libxml-2.0>=2.9.4'
--   Found libxml-2.0, version 2.14.3
-- Checking for module 'libxslt'
--   Found libxslt, version 1.1.43
-- Checking for module 'webkit2gtk-4.0>=2.14.0'
--   Found webkit2gtk-4.0, version 2.48.3
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'gtk+-3.0>=3.22.30'
--   Found gtk+-3.0, version 3.24.49
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'zlib'
--   Found zlib, version 1.3.1
-- Found Gettext: /nix/store/zs5crhr67zp8cxn7dh4mwq08zw3sb31m-gettext-0.22.5/bin/msgmerge (found suitable version "0.22.5", minimum required is "0.19.6")
-- Found SWIG: /nix/store/n5h2h3spfl3rmpbdkw0gl98psdpa3z0z-swig-4.3.1/bin/swig (found suitable version "4.3.1", minimum required is "3.0.12")
-- Using guile-3.0.x
-- Using guile SRFI-64
-- Using guile textual-ports
-- Checking for module 'gwenhywfar>=5.6.0'
--   Found gwenhywfar, version 5.11.2beta
-- Checking for module 'aqbanking>=6.2.0'
--   Found aqbanking, version 6.5.12beta
-- Looking for AB_Banking_RuntimeConfig_SetCharValue
-- Looking for AB_Banking_RuntimeConfig_SetCharValue - not found
-- Checking for module 'gwengui-gtk3'
--   Found gwengui-gtk3, version 5.11.2beta
-- Checking for module 'libofx'
--   Found libofx, version 0.10.9
-- Performing Test HAVE_OFX_BUG_39
-- Performing Test HAVE_OFX_BUG_39 - Failed
-- Found LibXslt: xslt;xml2 (found version "1.1.43")
-- Found Python3: /nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3 (found suitable version "3.13.4", minimum required is "3.8.0") found components: Interpreter Development Development.Module Development.Embed
-- Found Perl: /nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl (found version "5.40.0")
-- Found ICU: /nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include (found version "76.1") found components: uc i18n
-- Checking for module 'libsecret-1>=0.18'
--   Found libsecret-1, version 0.21.7
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Performing Test have_stringop_truncation
-- Performing Test have_stringop_truncation - Success
-- Checking for GTEST
-- Checking for GMOCK
-- Looking for include file dirent.h
-- Looking for include file dirent.h - found
-- Looking for include file dlfcn.h
-- Looking for include file dlfcn.h - found
-- Looking for include file glob.h
-- Looking for include file glob.h - found
-- Looking for include file inttypes.h
-- Looking for include file inttypes.h - found
-- Looking for include file limits.h
-- Looking for include file limits.h - found
-- Looking for include file locale.h
-- Looking for include file locale.h - found
-- Looking for include file memory.h
-- Looking for include file memory.h - found
-- Looking for include file stdint.h
-- Looking for include file stdint.h - found
-- Looking for include file stdlib.h
-- Looking for include file stdlib.h - found
-- Looking for include file string.h
-- Looking for include file string.h - found
-- Looking for include file strings.h
-- Looking for include file strings.h - found
-- Looking for include file sys/stat.h
-- Looking for include file sys/stat.h - found
-- Looking for include file sys/time.h
-- Looking for include file sys/time.h - found
-- Looking for include file sys/times.h
-- Looking for include file sys/times.h - found
-- Looking for include file sys/types.h
-- Looking for include file sys/types.h - found
-- Looking for include file sys/wait.h
-- Looking for include file sys/wait.h - found
-- Looking for include file unistd.h
-- Looking for include file unistd.h - found
-- Looking for include file utmp.h
-- Looking for include file utmp.h - found
-- Looking for include file wctype.h
-- Looking for include file wctype.h - found
-- Performing Test standard_math_library_linked_to_automatically
-- Performing Test standard_math_library_linked_to_automatically - Success
-- Configuring done (13.0s)
-- Generating done (1.6s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /build/gnucash-5.11/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash
[  0%] [34m[1mGenerating ../share/locale/ar/LC_MESSAGES/gnucash.mo[0m
[  0%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/json/builder.scm[0m
[  0%] Built target gnc-vcs-info
[  0%] [34m[1mGenerating ../share/gnucash/tip_of_the_day.list[0m
[  0%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/json/parser.scm[0m
[  1%] [34m[1mGenerating iso-4217-currencies.c[0m
[  1%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/json/syntax.scm[0m
[  1%] Built target iso-4217-c
[  1%] [34m[1mGenerating ../share/locale/as/LC_MESSAGES/gnucash.mo[0m
[  1%] Built target totd
[  1%] [34m[1mGenerating ../share/locale/az/LC_MESSAGES/gnucash.mo[0m
[  1%] Built target guile-json-details-links
[  1%] [34m[1mGenerating ../share/locale/bg/LC_MESSAGES/gnucash.mo[0m
[  1%] [32mBuilding C object libgnucash/core-utils/CMakeFiles/gnc-core-utils.dir/binreloc.c.o[0m
[  1%] [32mBuilding C object libgnucash/core-utils/CMakeFiles/gnc-core-utils.dir/gnc-prefs.c.o[0m
[  1%] [34m[1mGenerating ../share/locale/brx/LC_MESSAGES/gnucash.mo[0m
[  1%] [34m[1mGenerating swig-unittest-support-python.c, unittest_support.py[0m
[  1%] [34m[1mGenerating ../share/locale/ca/LC_MESSAGES/gnucash.mo[0m
[  1%] Built target swig-unittest-support-python
[  1%] [34m[1mGenerating ../share/locale/cs/LC_MESSAGES/gnucash.mo[0m
[  1%] [32mBuilding C object libgnucash/core-utils/CMakeFiles/gnc-core-utils.dir/gnc-environment.c.o[0m
[  1%] [34m[1mGenerating swig-unittest-support-guile.c[0m
[  1%] [34m[1mGenerating ../share/locale/da/LC_MESSAGES/gnucash.mo[0m
[  1%] Built target swig-unittest-support-guile-c
[  1%] [32mBuilding CXX object libgnucash/core-utils/CMakeFiles/gnc-core-utils.dir/gnc-filepath-utils.cpp.o[0m
[  1%] [32mBuilding C object common/test-core/CMakeFiles/jenny.dir/__/__/borrowed/jenny/jenny.c.o[0m
[  2%] [34m[1mGenerating ../share/locale/de/LC_MESSAGES/gnucash.mo[0m
[  2%] [34m[1mGenerating ../share/locale/doi/LC_MESSAGES/gnucash.mo[0m
[  2%] [34m[1mGenerating swig-app-utils-guile.cpp[0m
[  2%] Built target swig-apputils-guile-cpp
[  2%] [32mBuilding C object libgnucash/core-utils/CMakeFiles/gnc-core-utils.dir/gnc-gkeyfile-utils.c.o[0m
[  2%] [34m[1mGenerating ../share/locale/el/LC_MESSAGES/gnucash.mo[0m
[  2%] [34m[1mGenerating ../share/locale/en_AU/LC_MESSAGES/gnucash.mo[0m
[  2%] [34m[1mGenerating ../share/locale/en_GB/LC_MESSAGES/gnucash.mo[0m
[  2%] [34m[1mGenerating swig-runtime.h[0m
[  2%] Built target swig-runtime-h
[  3%] [32mBuilding C object libgnucash/core-utils/CMakeFiles/gnc-core-utils.dir/gnc-glib-utils.c.o[0m
[  3%] [34m[1mGenerating ../share/locale/en_NZ/LC_MESSAGES/gnucash.mo[0m
[  3%] [34m[1mGenerating ../share/locale/es/LC_MESSAGES/gnucash.mo[0m
[  3%] [34m[1mGenerating ../share/locale/es_NI/LC_MESSAGES/gnucash.mo[0m
[  3%] [34m[1mGenerating swig-core-utils-guile.c[0m
[  3%] [34m[1mGenerating ../share/locale/et/LC_MESSAGES/gnucash.mo[0m
[  3%] Built target swig-core-utils-guile-c
[  3%] [32mBuilding C object libgnucash/core-utils/CMakeFiles/gnc-core-utils.dir/gnc-locale-utils.c.o[0m
[  3%] [34m[1mGenerating ../share/locale/eu/LC_MESSAGES/gnucash.mo[0m
[  3%] [34m[1mGenerating ../share/locale/fa/LC_MESSAGES/gnucash.mo[0m
[  3%] [34m[1mGenerating ../share/locale/fi/LC_MESSAGES/gnucash.mo[0m
[  3%] [34m[1mGenerating swig-engine.cpp[0m
[  5%] [34m[1mGenerating ../share/locale/fr/LC_MESSAGES/gnucash.mo[0m
[  5%] [32m[1mLinking C executable ../../bin/jenny[0m
[  5%] [34m[1mGenerating ../share/locale/gu/LC_MESSAGES/gnucash.mo[0m
[  5%] Built target jenny
[  5%] [32mBuilding CXX object libgnucash/core-utils/CMakeFiles/gnc-core-utils.dir/gnc-locale-utils.cpp.o[0m
[  5%] [34m[1mGenerating ../share/locale/he/LC_MESSAGES/gnucash.mo[0m
[  5%] [34m[1mGenerating ../share/locale/hi/LC_MESSAGES/gnucash.mo[0m
[  5%] [34m[1mGenerating ../share/locale/hr/LC_MESSAGES/gnucash.mo[0m
[  5%] [34m[1mGenerating ../share/locale/hu/LC_MESSAGES/gnucash.mo[0m
[  5%] [34m[1mGenerating ../share/locale/id/LC_MESSAGES/gnucash.mo[0m
[  5%] [34m[1mGenerating ../share/locale/it/LC_MESSAGES/gnucash.mo[0m
[  5%] [34m[1mGenerating ../share/locale/ja/LC_MESSAGES/gnucash.mo[0m
[  5%] Built target swig-engine-cpp
[  5%] [34m[1mGenerating ../share/locale/kn/LC_MESSAGES/gnucash.mo[0m
[  5%] [32mBuilding C object libgnucash/core-utils/CMakeFiles/gnc-core-utils.dir/gnc-path.c.o[0m
[  5%] [34m[1mGenerating ../share/locale/ko/LC_MESSAGES/gnucash.mo[0m
[  5%] [34m[1mGenerating ../share/locale/kok/LC_MESSAGES/gnucash.mo[0m
[  5%] [32mBuilding CXX object libgnucash/engine/test-core/CMakeFiles/gnc-test-engine.dir/test-engine-stuff.cpp.o[0m
[  6%] [34m[1mGenerating ../share/locale/kok@latin/LC_MESSAGES/gnucash.mo[0m
[  6%] [34m[1mGenerating ../share/locale/ks/LC_MESSAGES/gnucash.mo[0m
[  6%] [34m[1mGenerating ../share/locale/lt/LC_MESSAGES/gnucash.mo[0m
[  6%] [34m[1mGenerating ../share/locale/lv/LC_MESSAGES/gnucash.mo[0m
[  6%] [34m[1mGenerating ../share/locale/mai/LC_MESSAGES/gnucash.mo[0m
[  6%] [34m[1mGenerating ../share/locale/mk/LC_MESSAGES/gnucash.mo[0m
[  6%] [32mBuilding C object libgnucash/gnc-module/CMakeFiles/gnc-module.dir/gnc-module.c.o[0m
[  6%] [34m[1mGenerating ../share/locale/mni/LC_MESSAGES/gnucash.mo[0m
[  6%] [34m[1mGenerating ../share/locale/mni@bengali/LC_MESSAGES/gnucash.mo[0m
[  6%] [34m[1mGenerating ../share/locale/mr/LC_MESSAGES/gnucash.mo[0m
[  6%] [32m[1mLinking C shared library ../../lib/libgnc-module.so[0m
[  6%] [34m[1mGenerating ../share/locale/nb/LC_MESSAGES/gnucash.mo[0m
[  6%] Built target gnc-module
[  6%] [32mBuilding C object libgnucash/core-utils/CMakeFiles/gnc-core-utils.dir/gnc-version.c.o[0m
[  6%] [34m[1mGenerating ../share/locale/ne/LC_MESSAGES/gnucash.mo[0m
[  7%] [34m[1mGenerating ../share/locale/nl/LC_MESSAGES/gnucash.mo[0m
[  7%] [34m[1mGenerating ../share/locale/pl/LC_MESSAGES/gnucash.mo[0m
[  7%] [34m[1mGenerating finance-quote-wrapper.1[0m
[  7%] [34m[1mGenerating ../share/locale/pt/LC_MESSAGES/gnucash.mo[0m
[  7%] Built target quotes-man
[  7%] [34m[1mGenerating ../share/locale/pt_BR/LC_MESSAGES/gnucash.mo[0m
[  7%] Built target quotes-bin
[  7%] [34m[1mGenerating ../share/locale/ro/LC_MESSAGES/gnucash.mo[0m
[  7%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/locale/us/tax/txf-help.scm[0m
[  7%] Built target scm-tax-us-1-links
[  7%] [34m[1mGenerating ../share/locale/rw/LC_MESSAGES/gnucash.mo[0m
[  7%] [34m[1mGenerating ../share/locale/sk/LC_MESSAGES/gnucash.mo[0m
[  7%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/app-utils.scm[0m
[  7%] Built target scm-app-utils-2-links
[  7%] [34m[1mGenerating ../share/locale/sr/LC_MESSAGES/gnucash.mo[0m
[  7%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/app-utils/c-interface.scm[0m
[  8%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/app-utils/date-utilities.scm[0m
[  8%] [34m[1mGenerating ../share/locale/sv/LC_MESSAGES/gnucash.mo[0m
[  8%] Built target scm-app-utils-1-links
[  8%] [34m[1mGenerating ../share/locale/ru/LC_MESSAGES/gnucash.mo[0m
[  8%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/core-utils.scm[0m
[  8%] Built target scm-core-utils-links
[  8%] [34m[1mGenerating ../share/locale/ta/LC_MESSAGES/gnucash.mo[0m
[  8%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/utilities.scm[0m
[  8%] Built target scm-engine-2-links
[  8%] [34m[1mGenerating ../share/locale/te/LC_MESSAGES/gnucash.mo[0m
[ 10%] [34m[1mGenerating ../share/locale/tr/LC_MESSAGES/gnucash.mo[0m
[ 11%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/engine.scm[0m
[ 11%] Built target scm-engine-1-links
[ 11%] [34m[1mGenerating ../share/locale/uk/LC_MESSAGES/gnucash.mo[0m
[ 11%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/engine/gnc-numeric.scm[0m
[ 11%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/engine/business-core.scm[0m
[ 11%] [34m[1mGenerating ../share/locale/ur/LC_MESSAGES/gnucash.mo[0m
[ 11%] Built target scm-engine-0-links
[ 11%] [34m[1mGenerating ../share/locale/vi/LC_MESSAGES/gnucash.mo[0m
[ 11%] [34m[1mGenerating ../share/locale/zh_CN/LC_MESSAGES/gnucash.mo[0m
[ 11%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/locale/us/tax/txf.scm[0m
[ 11%] Built target scm-tax-us-2-links
[ 11%] [34m[1mGenerating ../share/locale/zh_TW/LC_MESSAGES/gnucash.mo[0m
[ 11%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/locale/us/tax.scm[0m
[ 11%] Built target scm-tax-us-3-links
[ 11%] Built target po-gmo
[ 11%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/locale/de_DE/tax/txf-help.scm[0m
[ 11%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/locale/de_DE/tax/txf.scm[0m
[ 11%] Built target scm-tax-de_DE-1-links
[ 11%] Built target scm-tax-de_DE-2-links
[ 11%] [34m[1mGenerating swig-expressions-guile.c[0m
[ 11%] [34m[1mGenerating swig-gnome.c[0m
[ 11%] Built target swig-expressions-guile-c
[ 11%] Built target swig-gnome-c
[ 12%] [34m[1mGenerating swig-gnc-html.c[0m
[ 12%] [34m[1mGenerating swig-report.c[0m
[ 12%] Built target swig-gnc-html-c
[ 12%] Built target swig-report-c
[ 12%] Built target dist-gnucash-gnome-gnucash-appdata-xml-in
[ 12%] [34m[1mGenerating gnucash.desktop.in[0m
[ 12%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/gnome-utils.scm[0m
[ 12%] Built target scm-gnome-utils-2-links
[ 12%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/gnome-utils/gnc-menu-extensions.scm[0m
[ 12%] Built target scm-gnome-utils-1-links
[ 12%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/eguile.scm[0m
[ 12%] Built target scm-report-eguile-links
[ 12%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/eguile/eguile-utilities.scm[0m
[ 12%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/eguile/eguile-html-utilities.scm[0m
[ 12%] Built target scm-report-eguile-parts-links
[ 12%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report.scm[0m
[ 12%] Built target scm-report-2-links
[ 12%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/html.scm[0m
[ 14%] [32m[1mLinking CXX static library libgnc-test-engine.a[0m
[ 14%] Built target scm-gnc-html-links
[ 14%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/commodity-utilities.scm[0m
[ 14%] Built target gnc-test-engine
[ 14%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/html-acct-table.scm[0m
[ 14%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/html-chart.scm[0m
[ 14%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/html-document.scm[0m
[ 14%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/customer-summary.scm[0m
[ 14%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/html-fonts.scm[0m
[ 14%] Built target scm-reports-standard-2-links
[ 14%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/html-style-info.scm[0m
[ 14%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/html-style-sheet.scm[0m
[ 14%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/html-anytag.scm[0m
[ 14%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/html-table.scm[0m
[ 14%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/cash-flow-calc.scm[0m
[ 15%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/html-text.scm[0m
[ 15%] Built target scm-reports-common-links
[ 15%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/html-utilities.scm[0m
[ 15%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/options-utilities.scm[0m
[ 15%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/new-aging.scm[0m
[ 15%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/report-core.scm[0m
[ 15%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/register.scm[0m
[ 15%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/new-owner-report.scm[0m
[ 15%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/report-utilities.scm[0m
[ 15%] Built target scm-reports-standard-with-exposed-generator-links
[ 15%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/report-register-hooks.scm[0m
[ 15%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/report/trep-engine.scm[0m
[ 15%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/account-piecharts.scm[0m
[ 15%] Built target scm-report-1-links
[ 15%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/account-summary.scm[0m
[ 16%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports.scm[0m
[ 16%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/advanced-portfolio.scm[0m
[ 16%] Built target scm-rpt-reports-links
[ 16%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/balance-sheet.scm[0m
[ 16%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/example/average-balance.scm[0m
[ 16%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/balance-forecast.scm[0m
[ 16%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/example/daily-reports.scm[0m
[ 16%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/balsheet-pnl.scm[0m
[ 16%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/budget-balance-sheet.scm[0m
[ 16%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/example/sample-report.scm[0m
[ 16%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/example/sample-graphs.scm[0m
[ 16%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/budget-barchart.scm[0m
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/budget-flow.scm[0m
[ 17%] Built target scm-reports-example-links
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/budget-income-statement.scm[0m
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/budget.scm[0m
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/locale-specific/us/taxtxf.scm[0m
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/cash-flow.scm[0m
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/cashflow-barchart.scm[0m
[ 17%] Built target scm-reports-us-links
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/category-barchart.scm[0m
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/dashboard.scm[0m
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/locale-specific/de_DE/taxtxf.scm[0m
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/equity-statement.scm[0m
[ 17%] Built target scm-reports-de_DE-links
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/general-journal.scm[0m
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/general-ledger.scm[0m
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/ifrs-cost-basis.scm[0m
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/string.scm[0m
[ 17%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/income-gst-statement.scm[0m
[ 17%] Built target scm-qif-import-0-links
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/income-statement.scm[0m
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/investment-lots.scm[0m
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/lot-viewer.scm[0m
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/net-charts.scm[0m
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/qif-import.scm[0m
[ 19%] Built target scm-qif-import-2-links
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/portfolio.scm[0m
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/price-scatter.scm[0m
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/qif-import/qif-dialog-utils.scm[0m
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/reconcile-report.scm[0m
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/qif-import/qif-file.scm[0m
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/qif-import/qif-guess-map.scm[0m
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/transaction.scm[0m
[ 19%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/qif-import/qif-merge-groups.scm[0m
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/trial-balance.scm[0m
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/qif-import/qif-objects.scm[0m
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/txn-columns.scm[0m
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/qif-import/qif-parse.scm[0m
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/view-column.scm[0m
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/qif-import/qif-to-gnc.scm[0m
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/taxinvoice.scm[0m
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/qif-import/qif-utils.scm[0m
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/receipt.scm[0m
[ 20%] Built target scm-qif-import-links
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/invoice.scm[0m
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/reports/standard/balsheet-eg.scm[0m
[ 20%] Built target scm-reports-standard-links
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/report/stylesheets/css.scm[0m
[ 20%] [34m[1mGenerating ../../share/gnucash/pref_transformations.xml[0m
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/report/stylesheets/plain.scm[0m
[ 20%] Built target pref_transformations
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/report/stylesheets/footer.scm[0m
[ 20%] [34m[1mGenerating ../../../share/guile/site/3.0/gnucash/report/stylesheets/head-or-tail.scm[0m
[ 20%] Built target scm-report-stylesheets-1-links
[ 20%] [34m[1mGenerating org.gnucash.GnuCash.window.pages.gschema.valid[0m
[ 20%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.import.hbci.gschema.valid[0m
[ 20%] Built target org.gnucash.GnuCash.window.pages.gschema.valid-target
[ 20%] Built target org.gnucash.GnuCash.dialogs.import.hbci.gschema.valid-target
[ 20%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.flicker.gschema.valid[0m
[ 20%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.import.ofx.gschema.valid[0m
[ 20%] Built target org.gnucash.GnuCash.dialogs.flicker.gschema.valid-target
[ 20%] Built target org.gnucash.GnuCash.dialogs.import.ofx.gschema.valid-target
[ 20%] [34m[1mGenerating org.gnucash.GnuCash.deprecated.gschema.valid[0m
[ 20%] Built target org.gnucash.GnuCash.deprecated.gschema.valid-target
[ 20%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.business.gschema.valid[0m
[ 20%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.checkprinting.gschema.valid[0m
[ 20%] Built target org.gnucash.GnuCash.dialogs.business.gschema.valid-target
[ 20%] Built target org.gnucash.GnuCash.dialogs.checkprinting.gschema.valid-target
[ 20%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.commodities.gschema.valid[0m
[ 20%] Built target org.gnucash.GnuCash.dialogs.commodities.gschema.valid-target
[ 20%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.export.csv.gschema.valid[0m
[ 20%] Built target org.gnucash.GnuCash.dialogs.export.csv.gschema.valid-target
[ 21%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.gschema.valid[0m
[ 21%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.import.csv.gschema.valid[0m
[ 21%] Built target org.gnucash.GnuCash.dialogs.gschema.valid-target
[ 21%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.import.generic.gschema.valid[0m
[ 21%] Built target org.gnucash.GnuCash.dialogs.import.csv.gschema.valid-target
[ 21%] Built target org.gnucash.GnuCash.dialogs.import.generic.gschema.valid-target
[ 21%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.import.qif.gschema.valid[0m
[ 21%] Built target org.gnucash.GnuCash.dialogs.import.qif.gschema.valid-target
[ 21%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.reconcile.gschema.valid[0m
[ 21%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.sxs.gschema.valid[0m
[ 21%] Built target org.gnucash.GnuCash.dialogs.reconcile.gschema.valid-target
[ 21%] Built target org.gnucash.GnuCash.dialogs.sxs.gschema.valid-target
[ 21%] [34m[1mGenerating org.gnucash.GnuCash.dialogs.totd.gschema.valid[0m
[ 21%] [34m[1mGenerating org.gnucash.GnuCash.general.finance-quote.gschema.valid[0m
[ 21%] Built target org.gnucash.GnuCash.dialogs.totd.gschema.valid-target
[ 21%] Built target org.gnucash.GnuCash.general.finance-quote.gschema.valid-target
[ 21%] [34m[1mGenerating org.gnucash.GnuCash.gschema.valid[0m
[ 21%] [34m[1mGenerating org.gnucash.GnuCash.history.gschema.valid[0m
[ 21%] Built target org.gnucash.GnuCash.gschema.valid-target
[ 21%] Built target org.gnucash.GnuCash.history.gschema.valid-target
[ 23%] [34m[1mGenerating org.gnucash.GnuCash.warnings.gschema.valid[0m
[ 23%] [34m[1mGenerating org.gnucash.GnuCash.window.pages.account.tree.gschema.valid[0m
[ 23%] Built target org.gnucash.GnuCash.warnings.gschema.valid-target
[ 23%] Built target org.gnucash.GnuCash.window.pages.account.tree.gschema.valid-target
[ 23%] [34m[1mGenerating ../../share/guile/site/3.0/gnucash/app-utils/fin.scm[0m
[ 23%] Built target scm-expressions-links
[ 23%] [34m[1mGenerating ../../../lib/guile/3.0/site-ccache/gnucash/deprecated/gnucash/deprecated-module.go[0m
[ 23%] [34m[1mGenerating gnucash_core.c, gnucash_core_c.py[0m
wrote `/build/gnucash-5.11/build/lib/guile/3.0/site-ccache/gnucash/deprecated/gnucash/deprecated-module.go'
[ 23%] Built target scm-deprecated-gnucash-deprecated-module
[ 23%] [34m[1mGenerating swig-core-utils-python.c, sw_core_utils.py[0m
[ 23%] Built target swig-core-utils-python
[ 23%] [34m[1mGenerating swig-app-utils-python.c, sw_app_utils.py[0m
[ 23%] Built target swig-app-utils-python
[ 23%] Built target gnucash-core-c-py
[ 23%] Built target sw-core-utils-py
[ 23%] Built target sw-app-utils-py
[ 23%] [34m[1mGenerating ../../lib/guile/3.0/site-ccache/gnucash/json/builder.go[0m
wrote `/build/gnucash-5.11/build/lib/guile/3.0/site-ccache/gnucash/json/builder.go'
[ 23%] [34m[1mGenerating ../../lib/guile/3.0/site-ccache/gnucash/json/parser.go[0m
[ 23%] [32m[1mLinking CXX shared library ../../lib/libgnc-core-utils.so[0m
wrote `/build/gnucash-5.11/build/lib/guile/3.0/site-ccache/gnucash/json/parser.go'
[ 23%] [34m[1mGenerating ../../lib/guile/3.0/site-ccache/gnucash/json/syntax.go[0m
[ 23%] Built target gnc-core-utils
[ 23%] [34m[1mGenerating ../share/gnucash/gnucash.1[0m
[ 23%] Built target gnucash-manpage
[ 23%] [34m[1mGenerating ../share/gnucash/gnucash-cli.1[0m
[ 23%] Built target gnucash-cli-manpage
[ 23%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/Account.cpp.o[0m
[ 23%] Built target swig-gnucash-core
wrote `/build/gnucash-5.11/build/lib/guile/3.0/site-ccache/gnucash/json/syntax.go'
[ 23%] Built target guile-json-details
[ 23%] [34m[1mGenerating gnucash.appdata.xml[0m
[ 23%] [32mBuilding C object gnucash/python/CMakeFiles/gncmod-python.dir/gncmod-python.c.o[0m
[ 23%] Built target gnucash-appdata
[ 23%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/Recurrence.cpp.o[0m
[ 23%] [32m[1mLinking C shared library ../../lib/gnucash/libgncmod-python.so[0m
[ 23%] Built target gncmod-python
[ 23%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/Query.cpp.o[0m
[ 23%] [34m[1mGenerating ../../share/glib-2.0/schemas/gschemas.compiled[0m
[ 24%] Built target compiled-schemas
[ 24%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/SchedXaction.cpp.o[0m
[ 24%] [32mBuilding C object bindings/python/CMakeFiles/sw_core_utils.dir/swig-core-utils-python.c.o[0m
[ 24%] [34m[1mGenerating gnucash.desktop[0m
[ 24%] Built target gnucash-desktop
[ 24%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/SX-book.cpp.o[0m
[ 24%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/Scrub.cpp.o[0m
[ 24%] [32m[1mLinking C shared module ../../lib/gnucash/_sw_core_utils.so[0m
[ 24%] Built target sw_core_utils
[ 24%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/Scrub2.cpp.o[0m
[ 24%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/Scrub3.cpp.o[0m
[ 24%] [34m[1mGenerating ../../lib/guile/3.0/site-ccache/gnucash/json.go[0m
wrote `/build/gnucash-5.11/build/lib/guile/3.0/site-ccache/gnucash/json.go'
[ 24%] Built target guile-json
[ 24%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/ScrubBusiness.c.o[0m
[ 24%] Built target sw-core-utils-build
[ 25%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/ScrubBudget.c.o[0m
[ 25%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/Split.cpp.o[0m
[ 25%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/TransLog.cpp.o[0m
[ 25%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/Transaction.cpp.o[0m
[ 25%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/cap-gains.cpp.o[0m
[ 25%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/cashobjects.cpp.o[0m
[ 25%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-accounting-period.c.o[0m
[ 25%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-aqbanking-templates.cpp.o[0m
[ 25%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-budget.cpp.o[0m
[ 25%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-commodity.cpp.o[0m
[ 25%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-date.cpp.o[0m
[ 25%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-datetime.cpp.o[0m
[ 26%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-engine.cpp.o[0m
[ 26%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-euro.cpp.o[0m
[ 26%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-event.c.o[0m
[ 26%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-features.cpp.o[0m
[ 26%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-hooks.c.o[0m
[ 26%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-int128.cpp.o[0m
[ 26%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-lot.cpp.o[0m
[ 26%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-numeric.cpp.o[0m
[ 26%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-option-date.cpp.o[0m
[ 26%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-option.cpp.o[0m
[ 26%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-option-impl.cpp.o[0m
[ 28%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-optiondb.cpp.o[0m
[ 28%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-pricedb.cpp.o[0m
[ 28%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-rational.cpp.o[0m
[ 28%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-session.c.o[0m
[ 28%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-timezone.cpp.o[0m
[ 28%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gnc-uri-utils.c.o[0m
[ 28%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/engine-helpers.c.o[0m
[ 28%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/guid.cpp.o[0m
[ 28%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/policy.cpp.o[0m
[ 28%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncAddress.c.o[0m
[ 28%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncBillTerm.c.o[0m
[ 28%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncBusiness.c.o[0m
[ 29%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncCustomer.c.o[0m
[ 29%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncEmployee.c.o[0m
[ 29%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncEntry.c.o[0m
[ 29%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncIDSearch.c.o[0m
[ 29%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncInvoice.c.o[0m
[ 29%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncJob.c.o[0m
[ 29%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncOrder.c.o[0m
[ 29%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncOwner.c.o[0m
[ 29%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncTaxTable.c.o[0m
[ 29%] [32mBuilding C object libgnucash/engine/CMakeFiles/gnc-engine.dir/gncVendor.c.o[0m
[ 29%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/kvp-frame.cpp.o[0m
[ 30%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/kvp-value.cpp.o[0m
[ 30%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qof-backend.cpp.o[0m
[ 30%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qofbook.cpp.o[0m
[ 30%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qofclass.cpp.o[0m
[ 30%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qofevent.cpp.o[0m
[ 30%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qofid.cpp.o[0m
[ 30%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qofinstance.cpp.o[0m
[ 30%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qoflog.cpp.o[0m
[ 30%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qofobject.cpp.o[0m
[ 30%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qofquery.cpp.o[0m
[ 30%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qofquerycore.cpp.o[0m
[ 30%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qofsession.cpp.o[0m
[ 32%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qofutil.cpp.o[0m
[ 32%] [32mBuilding CXX object libgnucash/engine/CMakeFiles/gnc-engine.dir/qof-string-cache.cpp.o[0m
[ 32%] [32m[1mLinking CXX shared library ../../lib/libgnc-engine.so[0m
[ 32%] Built target gnc-engine
[ 32%] [32mBuilding C object common/test-core/CMakeFiles/test-core.dir/test-stuff.c.o[0m
[ 32%] [32mBuilding C object libgnucash/app-utils/CMakeFiles/gnc-app-utils.dir/QuickFill.c.o[0m
[ 32%] [32mBuilding CXX object libgnucash/backend/xml/CMakeFiles/gnc-backend-xml-utils.dir/gnc-account-xml-v2.cpp.o[0m
[ 32%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-account-sql.cpp.o[0m
In file included from [01m[K/build/gnucash-5.11/libgnucash/backend/xml/gnc-xml-helper.h:32[m[K,
                 from [01m[K/build/gnucash-5.11/libgnucash/backend/xml/gnc-account-xml-v2.cpp:33[m[K:
[01m[K/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include/libxml2/libxml/SAX.h:15:4:[m[K [01;31m[Kerror: [m[K#warning "libxml/SAX.h is deprecated" [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wcpp-Werror=cpp]8;;[m[K]
   15 |   #[01;31m[Kwarning[m[K "libxml/SAX.h is deprecated"
      |    [01;31m[K^~~~~~~[m[K
[ 32%] [32mBuilding C object libgnucash/app-utils/CMakeFiles/gnc-app-utils.dir/file-utils.c.o[0m
[ 32%] [32mBuilding C object common/test-core/CMakeFiles/test-core.dir/unittest-support.c.o[0m
[ 32%] [32mBuilding C object libgnucash/app-utils/CMakeFiles/gnc-app-utils.dir/gnc-account-merge.c.o[0m
[ 32%] [32m[1mLinking C static library libtest-core.a[0m
[ 32%] Built target test-core
[ 32%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-address-sql.cpp.o[0m
[ 33%] [32mBuilding C object libgnucash/app-utils/CMakeFiles/gnc-app-utils.dir/gnc-addr-quickfill.c.o[0m
[ 33%] [32mBuilding C object libgnucash/app-utils/CMakeFiles/gnc-app-utils.dir/gnc-entry-quickfill.c.o[0m
[ 33%] [32mBuilding CXX object libgnucash/app-utils/CMakeFiles/gnc-app-utils.dir/gnc-gsettings.cpp.o[0m
cc1plus: all warnings being treated as errors
make[2]: *** [libgnucash/backend/xml/CMakeFiles/gnc-backend-xml-utils.dir/build.make:80: libgnucash/backend/xml/CMakeFiles/gnc-backend-xml-utils.dir/gnc-account-xml-v2.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:4729: libgnucash/backend/xml/CMakeFiles/gnc-backend-xml-utils.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 34%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-bill-term-sql.cpp.o[0m
[ 34%] [32mBuilding C object libgnucash/app-utils/CMakeFiles/gnc-app-utils.dir/gnc-prefs-utils.c.o[0m
[ 34%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-book-sql.cpp.o[0m
[ 34%] [32mBuilding CXX object libgnucash/app-utils/CMakeFiles/gnc-app-utils.dir/gnc-quotes.cpp.o[0m
[ 34%] [32mBuilding C object libgnucash/app-utils/CMakeFiles/gnc-app-utils.dir/gnc-state.c.o[0m
[ 34%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-budget-sql.cpp.o[0m
[ 34%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-commodity-sql.cpp.o[0m
In file included from [01m[Kinclude/boost/config/header_deprecated.hpp:18[m[K,
                 from [01m[Kinclude/boost/process/environment.hpp:7[m[K,
                 from [01m[K/build/gnucash-5.11/libgnucash/app-utils/gnc-quotes.cpp:23[m[K:
[01m[Kinclude/boost/process/environment.hpp:8:1:[m[K [01;36m[Knote: [m[K'[01m[K#pragma message: This header is deprecated. Use <boost/process/v1/environment.hpp> instead.[m[K'
[ 34%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-customer-sql.cpp.o[0m
[ 34%] [32mBuilding CXX object libgnucash/app-utils/CMakeFiles/gnc-app-utils.dir/gnc-ui-util.cpp.o[0m
[ 34%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-employee-sql.cpp.o[0m
[ 34%] [32mBuilding CXX object libgnucash/app-utils/CMakeFiles/gnc-app-utils.dir/gnc-ui-balances.cpp.o[0m
[ 34%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-entry-sql.cpp.o[0m
[ 34%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-invoice-sql.cpp.o[0m
[ 34%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-job-sql.cpp.o[0m
[ 34%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-lots-sql.cpp.o[0m
[ 34%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-order-sql.cpp.o[0m
[ 34%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-owner-sql.cpp.o[0m
[ 35%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-price-sql.cpp.o[0m
[ 35%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-recurrence-sql.cpp.o[0m
[ 35%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-schedxaction-sql.cpp.o[0m
[ 35%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-slots-sql.cpp.o[0m
[ 35%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-tax-table-sql.cpp.o[0m
[ 35%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-transaction-sql.cpp.o[0m
[ 35%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-vendor-sql.cpp.o[0m
[ 35%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-sql-backend.cpp.o[0m
[ 35%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-sql-result.cpp.o[0m
[ 35%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-sql-column-table-entry.cpp.o[0m
[ 35%] [32m[1mLinking CXX shared library ../../lib/libgnc-app-utils.so[0m
[ 35%] Built target gnc-app-utils
[ 35%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/gnc-sql-object-backend.cpp.o[0m
[ 37%] [32mBuilding CXX object libgnucash/backend/sql/CMakeFiles/gnc-backend-sql.dir/escape.cpp.o[0m
[ 37%] [32m[1mLinking CXX shared library ../../../lib/libgnc-backend-sql.so[0m
[ 37%] Built target gnc-backend-sql
make: *** [Makefile:166: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05pre789333.f771eb401a46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/w80i0wg61fhys0d7l6vxnc357p806wh9-nixos/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418717
