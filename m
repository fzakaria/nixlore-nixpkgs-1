From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.smtcoq: expand to more supported versions
Date: Thu, 08 Feb 2024 19:19:36 +0000
Message-ID: <286807.c1934789858@nixpkgs.nixlore.dev>
In-Reply-To: <286807@nixpkgs.nixlore.dev>
References: <286807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286807#issuecomment-1934789858
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build fails on aarch64-darwin:

`nix build github:siraben/nixpkgs/smtcoq-versions#coqPackages_8_13.smtcoq`
```console
$ nix build github:siraben/nixpkgs/smtcoq-versions#coqPackages_8_13.smtcoq
note: keeping build directory '/private/tmp/nix-build-cvc4-1.6.drv-3'
error: builder for '/nix/store/sp1cmhhd998z5yd9v0a6qcsdpck81gbz-cvc4-1.6.drv' failed with exit code 2;
       last 10 log lines:
       > make[5]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src'
       > make[4]: *** [Makefile:1598: all] Error 2
       > make[4]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src'
       > make[3]: *** [Makefile:867: all-recursive] Error 1
       > make[3]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production'
       > make[2]: *** [Makefile:653: all] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production'
       > make[1]: *** [Makefile:62: all] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds'
       > make: *** [Makefile:12: all] Error 1
       For full logs, run 'nix log /nix/store/sp1cmhhd998z5yd9v0a6qcsdpck81gbz-cvc4-1.6.drv'.
error: 1 dependencies of derivation '/nix/store/9qzkcbzfj0mgsix5wp9zhpaq5wqlcwav-coq8.13-smtcoq-SMTCoq-2.1+8.13.drv' failed to build
$ nix log /nix/store/sp1cmhhd998z5yd9v0a6qcsdpck81gbz-cvc4-1.6.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/q0b6m62ij496dm8lg65ac1m9d7hsknkw-cvc4-1.6.tar.gz
source root is cvc4-1.6
setting SOURCE_DATE_EPOCH to timestamp 1529962475 of file cvc4-1.6/test/unit/expr/expr_public.cpp
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
patching file core/Main.cc
Hunk #1 succeeded at 80 (offset 2 lines).
patching file simp/Main.cc
Hunk #1 succeeded at 82 (offset 3 lines).
patching file utils/System.h
Hunk #1 succeeded at 22 with fuzz 1.
patching file core/Main.cc
Hunk #1 succeeded at 82 (offset 4 lines).
patching file simp/Main.cc
Hunk #1 succeeded at 82 (offset 3 lines).
patching file utils/System.h
Hunk #1 succeeded at 22 with fuzz 1.
applying patch /nix/store/b30yrbszgx731gfwfg0hv92x9hnjx509-cvc4-bash-patsub-replacement.patch
patching file src/expr/mkexpr
patching file src/expr/mkkind
patching file src/expr/mkmetakind
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I config
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'config'.
libtoolize: copying file 'config/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'config'.
libtoolize: copying file 'config/libtool.m4'
libtoolize: copying file 'config/ltoptions.m4'
libtoolize: copying file 'config/ltsugar.m4'
libtoolize: copying file 'config/ltversion.m4'
libtoolize: copying file 'config/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I config
autoreconf: running: /nix/store/64qfbi34apbyfpaq8v02bda6xajj09a3-autoconf-2.72/bin/autoconf --force
configure.ac:11: warning: The macro 'AC_ERROR' is obsolete.
configure.ac:11: You should run autoupdate.
./lib/autoconf/oldnames.m4:34: AC_ERROR is expanded from...
config/cvc4.m4:13: CVC4_REWRITE_ARGS_FOR_BUILD_PROFILE is expanded from...
config/cvc4.m4:4: CVC4_AC_INIT is expanded from...
configure.ac:11: the top level
configure.ac:296: warning: AC_LANG_CONFTEST: no AC_LANG_SOURCE call detected in body
./lib/autoconf/lang.m4:199: AC_LANG_CONFTEST is expanded from...
./lib/autoconf/general.m4:2960: _AC_RUN_IFELSE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2979: AC_RUN_IFELSE is expanded from...
configure.ac:296: the top level
configure.ac:450: warning: $as_echo is obsolete; use AS_ECHO(["message"]) instead
configure.ac:456: warning: $as_echo is obsolete; use AS_ECHO(["message"]) instead
configure.ac:458: warning: $as_echo is obsolete; use AS_ECHO(["message"]) instead
configure.ac:1170: warning: AC_LIBOBJ(strtok_r ffs): you should use literals
./lib/autoconf/general.m4:3238: AC_LIBOBJ is expanded from...
configure.ac:1170: the top level
configure.ac:1183: warning: back quotes and double quotes must not be escaped in: Language binding \`$binding' requested by user, but it cannot be built (the preceding few lines should give an indication why this is).
config/bindings.m4:28: CVC4_CHECK_BINDINGS is expanded from...
configure.ac:1183: the top level
configure.ac:1183: warning: back quotes and double quotes must not be escaped in: $as_me:${as_lineno-$LINENO}: WARNING: Language binding \`$binding' cannot be built (the preceding few lines should give an indication why this is).
config/bindings.m4:28: CVC4_CHECK_BINDINGS is expanded from...
configure.ac:1183: the top level
configure.ac:1183: warning: back quotes and double quotes must not be escaped in: $as_me: WARNING: Language binding \`$binding' cannot be built (the preceding few lines should give an indication why this is).
config/bindings.m4:28: CVC4_CHECK_BINDINGS is expanded from...
configure.ac:1183: the top level
configure.ac:1225: warning: The macro 'AC_HELP_STRING' is obsolete.
configure.ac:1225: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
./lib/autoconf/general.m4:1534: AC_ARG_ENABLE is expanded from...
config/boost.m4:229: BOOST_STATIC is expanded from...
config/boost.m4:290: BOOST_FIND_LIB is expanded from...
config/boost.m4:815: BOOST_SYSTEM is expanded from...
config/boost.m4:843: BOOST_THREADS is expanded from...
configure.ac:1225: the top level
configure.ac:1513: warning: The macro 'AC_ERROR' is obsolete.
configure.ac:1513: You should run autoupdate.
./lib/autoconf/oldnames.m4:34: AC_ERROR is expanded from...
configure.ac:1513: the top level
configure.ac:1522: warning: The macro 'AC_ERROR' is obsolete.
configure.ac:1522: You should run autoupdate.
./lib/autoconf/oldnames.m4:34: AC_ERROR is expanded from...
configure.ac:1522: the top level
autoreconf: running: /nix/store/64qfbi34apbyfpaq8v02bda6xajj09a3-autoconf-2.72/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:284: installing 'config/compile'
configure.ac:265: installing 'config/missing'
Makefile.am:17: warning: .PHONY was already defined in condition DX_COND_doc, which is included in condition TRUE ...
config/doxygen.am:163: ... '.PHONY' previously defined here
Makefile.am:1:   'config/doxygen.am' included from here
Makefile.am:21: warning: .PHONY was already defined in condition DX_COND_doc, which is included in condition TRUE ...
config/doxygen.am:163: ... '.PHONY' previously defined here
Makefile.am:1:   'config/doxygen.am' included from here
Makefile.am:25: warning: .PHONY was already defined in condition DX_COND_doc, which is included in condition TRUE ...
config/doxygen.am:163: ... '.PHONY' previously defined here
Makefile.am:1:   'config/doxygen.am' included from here
Makefile.am:42: warning: .PHONY was already defined in condition DX_COND_doc, which is included in condition TRUE ...
config/doxygen.am:163: ... '.PHONY' previously defined here
Makefile.am:1:   'config/doxygen.am' included from here
Makefile.am:51: warning: .PHONY was already defined in condition DX_COND_doc, which is included in condition TRUE ...
config/doxygen.am:163: ... '.PHONY' previously defined here
Makefile.am:1:   'config/doxygen.am' included from here
examples/Makefile.am: installing 'config/depcomp'
examples/api/java/Makefile.am:16: warning: '%'-style pattern rules are a GNU make extension
src/Makefile.am:786: warning: '%'-style pattern rules are a GNU make extension
src/Makefile.am:786: warning: dir $@: non-POSIX variable name
src/Makefile.am:786: (probably a GNU make extension)
src/base/Makefile.am:59: warning: '%'-style pattern rules are a GNU make extension
src/base/Makefile.am:65: warning: '%'-style pattern rules are a GNU make extension
src/bindings/Makefile.am:170: warning: patsubst %,%.d,$(filter-out c c++,$(CVC4_LANGUAGE_BINDINGS: non-POSIX variable name
src/bindings/Makefile.am:170: (probably a GNU make extension)
src/bindings/Makefile.am:222: warning: patsubst %,%.cpp,$(filter-out c c++,$(CVC4_LANGUAGE_BINDINGS: non-POSIX variable name
src/bindings/Makefile.am:222: (probably a GNU make extension)
src/bindings/Makefile.am:223: warning: patsubst %.cpp,%,$@: non-POSIX variable name
src/bindings/Makefile.am:223: (probably a GNU make extension)
src/bindings/Makefile.am:224: warning: patsubst %.cpp,%,$@: non-POSIX variable name
src/bindings/Makefile.am:224: (probably a GNU make extension)
src/bindings/Makefile.am:224: warning: $(subst .,_,$@: non-POSIX variable name
src/bindings/Makefile.am:224: (probably a GNU make extension)
src/bindings/Makefile.am:229: warning: patsubst %,%.d,$(filter-out c c++,$(CVC4_LANGUAGE_BINDINGS: non-POSIX variable name
src/bindings/Makefile.am:229: (probably a GNU make extension)
src/bindings/Makefile.am:230: warning: patsubst %.d,%,$@: non-POSIX variable name
src/bindings/Makefile.am:230: (probably a GNU make extension)
src/bindings/Makefile.am:230: warning: patsubst %.d,%.cpp,$@: non-POSIX variable name
src/bindings/Makefile.am:230: (probably a GNU make extension)
src/bindings/Makefile.am:232: warning: patsubst %,%.d,$(filter-out c c++,$(CVC4_LANGUAGE_BINDINGS: non-POSIX variable name
src/bindings/Makefile.am:232: (probably a GNU make extension)
src/bindings/Makefile.am:233: warning: patsubst %,%.d,$(filter-out c c++,$(CVC4_LANGUAGE_BINDINGS: non-POSIX variable name
src/bindings/Makefile.am:233: (probably a GNU make extension)
src/bindings/Makefile.am:239: warning: patsubst %.cpp,%,$(filter-out c c++,$(CVC4_LANGUAGE_BINDINGS: non-POSIX variable name
src/bindings/Makefile.am:239: (probably a GNU make extension)
src/bindings/compat/java/Makefile.am:137: warning: '%'-style pattern rules are a GNU make extension
src/expr/Makefile.am:9: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:9: (probably a GNU make extension)
src/expr/Makefile.am:9: warning: realpath @srcdir@: non-POSIX variable name
src/expr/Makefile.am:9: (probably a GNU make extension)
src/expr/Makefile.am:11: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:11: (probably a GNU make extension)
src/expr/Makefile.am:139: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:139: (probably a GNU make extension)
src/expr/Makefile.am:145: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:145: (probably a GNU make extension)
src/expr/Makefile.am:153: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:153: (probably a GNU make extension)
src/expr/Makefile.am:161: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:161: (probably a GNU make extension)
src/expr/Makefile.am:169: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:169: (probably a GNU make extension)
src/expr/Makefile.am:177: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:177: (probably a GNU make extension)
src/expr/Makefile.am:185: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:185: (probably a GNU make extension)
src/expr/Makefile.am:193: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:193: (probably a GNU make extension)
src/expr/Makefile.am:201: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:201: (probably a GNU make extension)
src/expr/Makefile.am:209: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:209: (probably a GNU make extension)
src/expr/Makefile.am:217: warning: if $(COVERAGE_ON: non-POSIX variable name
src/expr/Makefile.am:217: (probably a GNU make extension)
src/options/Makefile.am:9: warning: if $(COVERAGE_ON: non-POSIX variable name
src/options/Makefile.am:9: (probably a GNU make extension)
src/options/Makefile.am:9: warning: realpath @srcdir@: non-POSIX variable name
src/options/Makefile.am:9: (probably a GNU make extension)
src/options/Makefile.am:57: warning: if $(COVERAGE_ON: non-POSIX variable name
src/options/Makefile.am:57: (probably a GNU make extension)
src/options/Makefile.am:152: warning: addprefix @abs_srcdir@/, $(OPTIONS_CONFIG_FILES: non-POSIX variable name
src/options/Makefile.am:152: (probably a GNU make extension)
src/options/Makefile.am:158: warning: '%'-style pattern rules are a GNU make extension
src/options/Makefile.am:158: warning: dir $@: non-POSIX variable name
src/options/Makefile.am:158: (probably a GNU make extension)
src/parser/cvc/Makefile.am:8: warning: 'CFLAGS' is a user variable, you should not override it;
src/parser/cvc/Makefile.am:8: use 'AM_CFLAGS' instead
src/parser/smt1/Makefile.am:8: warning: 'CFLAGS' is a user variable, you should not override it;
src/parser/smt1/Makefile.am:8: use 'AM_CFLAGS' instead
src/parser/smt2/Makefile.am:8: warning: 'CFLAGS' is a user variable, you should not override it;
src/parser/smt2/Makefile.am:8: use 'AM_CFLAGS' instead
src/parser/tptp/Makefile.am:8: warning: 'CFLAGS' is a user variable, you should not override it;
src/parser/tptp/Makefile.am:8: use 'AM_CFLAGS' instead
test/regress/Makefile.am:19: warning: TESTS_ENVIRONMENT was already defined in condition TRUE, which includes condition AUTOMAKE_1_11 ...
configure.ac:1065: ... 'TESTS_ENVIRONMENT' previously defined here
test/system/Makefile.am:89: warning: filter-out %.class.lo,$(TESTS: non-POSIX variable name
test/system/Makefile.am:89: (probably a GNU make extension)
test/system/Makefile.am:91: warning: filter-out %.class,$(TESTS: non-POSIX variable name
test/system/Makefile.am:91: (probably a GNU make extension)
test/unit/Makefile.am:85: warning: CXXFLAGS was already defined in condition TRUE, which includes condition HAVE_CXXTESTGEN ...
configure.ac:288: ... 'CXXFLAGS' previously defined here
test/unit/Makefile.am:200: warning: $(UNIT_TESTS was already defined in condition HAVE_CXXTESTGEN, which is included in condition TRUE ...
test/unit/Makefile.am:146: ... '$(UNIT_TESTS' previously defined here
test/unit/Makefile.am:85: warning: 'CXXFLAGS' is a user variable, you should not override it;
test/unit/Makefile.am:85: use 'AM_CXXFLAGS' instead
autoreconf: 'config/install-sh' is updated
autoreconf: Leaving directory '.'
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
patching script interpreter paths in ./src/
./src/options/mkoptions.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/03q8gn91mj95y5bqbcl90hyvmpqpz738-python3-3.11.7/bin/python3"
./src/mksubdirs: interpreter directive changed from "#!/bin/bash" to "/nix/store/0wzb184kckhmggq1nlvy5xk6rykp0jl1-bash-5.2-p21/bin/bash"
./src/theory/mkrewriter: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0wzb184kckhmggq1nlvy5xk6rykp0jl1-bash-5.2-p21/bin/bash"
./src/theory/mktheorytraits: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0wzb184kckhmggq1nlvy5xk6rykp0jl1-bash-5.2-p21/bin/bash"
./src/expr/mkmetakind: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0wzb184kckhmggq1nlvy5xk6rykp0jl1-bash-5.2-p21/bin/bash"
./src/expr/mkkind: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0wzb184kckhmggq1nlvy5xk6rykp0jl1-bash-5.2-p21/bin/bash"
./src/expr/mkexpr: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0wzb184kckhmggq1nlvy5xk6rykp0jl1-bash-5.2-p21/bin/bash"
./src/base/mktagheaders: interpreter directive changed from "#!/bin/bash" to "/nix/store/0wzb184kckhmggq1nlvy5xk6rykp0jl1-bash-5.2-p21/bin/bash"
./src/base/mktags: interpreter directive changed from "#!/bin/bash" to "/nix/store/0wzb184kckhmggq1nlvy5xk6rykp0jl1-bash-5.2-p21/bin/bash"
fixing libtool script ./config/ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/0wzb184kckhmggq1nlvy5xk6rykp0jl1-bash-5.2-p21/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/9xjfhgmxwnlslzfrl06w7fidrj70pyi2-cvc4-1.6 --enable-language-bindings=c --enable-gpl --with-boost=/nix/store/h0pk8w1k8f3pmaxi4lbvrh663wiq356k-boost-1.81.0-dev
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... yes
checking build system type... aarch64-apple-darwin23.4.0
checking host system type... aarch64-apple-darwin23.4.0
checking target system type... aarch64-apple-darwin23.4.0
checking whether the C++ compiler works... yes
checking for C++ compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C++... yes
checking whether clang++ accepts -g... yes
checking for clang++ option to enable C++11 features... none needed
checking whether clang++ supports C++11 features by default... yes
checking for requested build profile... production
checking for a BSD-compatible install... /nix/store/05f94jq5l6kfs9s3gyzj28y1v4xf6hfm-coreutils-9.4/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/05f94jq5l6kfs9s3gyzj28y1v4xf6hfm-coreutils-9.4/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports the include directive... yes (GNU style)
checking how to create a pax tar archive... gnutar
checking dependency style of clang++... none
checking how to print strings... printf
checking for gcc... clang
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking whether clang understands -c and -o together... yes
checking dependency style of clang... none
checking for a sed that does not truncate output... /nix/store/v5mi2yzla9d240q8jfmrav754lqr3qha-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/08nb1wjqrmcr8x0g7l1p3i8j16in3606-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/08nb1wjqrmcr8x0g7l1p3i8j16in3606-gnugrep-3.11/bin/grep -E
checking for fgrep... /nix/store/08nb1wjqrmcr8x0g7l1p3i8j16in3606-gnugrep-3.11/bin/grep -F
checking for ld used by clang... ld
checking if the linker (ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 786432
checking how to convert aarch64-apple-darwin23.4.0 file names to aarch64-apple-darwin23.4.0 format... func_convert_file_noop
checking how to convert aarch64-apple-darwin23.4.0 file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for file... file
checking for objdump... no
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/05f94jq5l6kfs9s3gyzj28y1v4xf6hfm-coreutils-9.4/bin/dd
checking how to truncate binary pipes... /nix/store/05f94jq5l6kfs9s3gyzj28y1v4xf6hfm-coreutils-9.4/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for dsymutil... dsymutil
checking for nmedit... no
checking for lipo... lipo
checking for otool... otool
checking for otool64... no
checking for -single_module linker flag... yes
checking for -exported_symbols_list linker flag... yes
checking for -force_load linker flag... yes
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin23.4.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... clang++ -E
checking for ld used by clang++... ld
checking if the linker (ld) is GNU ld... no
checking whether the clang++ linker (ld) supports shared libraries... yes
checking for clang++ option to produce PIC... -fno-common -DPIC
checking if clang++ PIC flag -fno-common -DPIC works... yes
checking if clang++ static flag -static works... no
checking if clang++ supports -c -o file.o... yes
checking if clang++ supports -c -o file.o... (cached) yes
checking whether the clang++ linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin23.4.0 dyld
checking how to hardcode library paths into programs... immediate
checking for gcc... (cached) clang
checking whether the compiler supports GNU C... (cached) yes
checking whether clang accepts -g... (cached) yes
checking for clang option to enable C11 features... (cached) none needed
checking whether clang understands -c and -o together... (cached) yes
checking dependency style of clang... (cached) none
checking whether the compiler supports GNU C++... (cached) yes
checking whether clang++ accepts -g... (cached) yes
checking for clang++ option to enable C++11 features... (cached) none needed
checking whether C++ exceptions work... yes
checking for __gmpz_init in -lgmp... yes
checking pkg-config is at least version 0.9.0... yes
checking for CLN... no
configure: CLN not installed (or too old) or pkgconfig missing, will use gmp
checking for gmpxx.h... yes
checking for appropriate build string... production
checking what dir to configure... builds/aarch64-apple-darwin23.4.0/production

./config/mkbuilddir aarch64-apple-darwin23.4.0 production
configure: Setting up builds/aarch64-apple-darwin23.4.0/production...
configure: Creating builds/current...
configure: Linking builds/src...
configure: Linking builds/test...
cd builds/aarch64-apple-darwin23.4.0/production
/nix/store/0wzb184kckhmggq1nlvy5xk6rykp0jl1-bash-5.2-p21/bin/bash ../../../configure --disable-static --disable-dependency-tracking --prefix=/nix/store/9xjfhgmxwnlslzfrl06w7fidrj70pyi2-cvc4-1.6 --enable-language-bindings=c CVC4_BSD_LICENSED_CODE_ONLY=0 --with-boost=/nix/store/h0pk8w1k8f3pmaxi4lbvrh663wiq356k-boost-1.81.0-dev
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... yes
checking build system type... aarch64-apple-darwin23.4.0
checking host system type... aarch64-apple-darwin23.4.0
checking target system type... aarch64-apple-darwin23.4.0
checking whether the C++ compiler works... yes
checking for C++ compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C++... yes
checking whether clang++ accepts -g... yes
checking for clang++ option to enable C++11 features... none needed
checking whether clang++ supports C++11 features by default... yes
checking for requested build profile... production
checking for a BSD-compatible install... /nix/store/05f94jq5l6kfs9s3gyzj28y1v4xf6hfm-coreutils-9.4/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/05f94jq5l6kfs9s3gyzj28y1v4xf6hfm-coreutils-9.4/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports the include directive... yes (GNU style)
checking how to create a pax tar archive... gnutar
checking dependency style of clang++... none
checking how to print strings... printf
checking for gcc... clang
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking whether clang understands -c and -o together... yes
checking dependency style of clang... none
checking for a sed that does not truncate output... /nix/store/v5mi2yzla9d240q8jfmrav754lqr3qha-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/08nb1wjqrmcr8x0g7l1p3i8j16in3606-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/08nb1wjqrmcr8x0g7l1p3i8j16in3606-gnugrep-3.11/bin/grep -E
checking for fgrep... /nix/store/08nb1wjqrmcr8x0g7l1p3i8j16in3606-gnugrep-3.11/bin/grep -F
checking for ld used by clang... ld
checking if the linker (ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 786432
checking how to convert aarch64-apple-darwin23.4.0 file names to aarch64-apple-darwin23.4.0 format... func_convert_file_noop
checking how to convert aarch64-apple-darwin23.4.0 file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for file... file
checking for objdump... no
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/05f94jq5l6kfs9s3gyzj28y1v4xf6hfm-coreutils-9.4/bin/dd
checking how to truncate binary pipes... /nix/store/05f94jq5l6kfs9s3gyzj28y1v4xf6hfm-coreutils-9.4/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for dsymutil... dsymutil
checking for nmedit... no
checking for lipo... lipo
checking for otool... otool
checking for otool64... no
checking for -single_module linker flag... yes
checking for -exported_symbols_list linker flag... yes
checking for -force_load linker flag... yes
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin23.4.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... clang++ -E
checking for ld used by clang++... ld
checking if the linker (ld) is GNU ld... no
checking whether the clang++ linker (ld) supports shared libraries... yes
checking for clang++ option to produce PIC... -fno-common -DPIC
checking if clang++ PIC flag -fno-common -DPIC works... yes
checking if clang++ static flag -static works... no
checking if clang++ supports -c -o file.o... yes
checking if clang++ supports -c -o file.o... (cached) yes
checking whether the clang++ linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin23.4.0 dyld
checking how to hardcode library paths into programs... immediate
checking for gcc... (cached) clang
checking whether the compiler supports GNU C... (cached) yes
checking whether clang accepts -g... (cached) yes
checking for clang option to enable C11 features... (cached) none needed
checking whether clang understands -c and -o together... (cached) yes
checking dependency style of clang... (cached) none
checking whether the compiler supports GNU C++... (cached) yes
checking whether clang++ accepts -g... (cached) yes
checking for clang++ option to enable C++11 features... (cached) none needed
checking whether C++ exceptions work... yes
checking for __gmpz_init in -lgmp... yes
checking pkg-config is at least version 0.9.0... yes
checking for CLN... no
configure: CLN not installed (or too old) or pkgconfig missing, will use gmp
checking for gmpxx.h... yes
checking for appropriate build string... production
checking what dir to configure... this one (in builds/)
checking whether to build a static binary... no
checking whether to support proofs in libcvc4... yes
checking whether to optimize libcvc4... yes
checking whether to include debugging symbols in libcvc4... no
checking whether to enable Valgrind instrumentation... no
checking whether to use the debug context memory manager... no
checking whether to include statistics are turned on in libcvc4... yes
checking whether the replay feature should be turned on in libcvc4... no
checking whether to include assertions in build... no
checking whether to do a traceable build of CVC4... no
checking whether to do a dump-capable build of CVC4... yes
checking whether to do a muzzled build of CVC4... no
checking whether to do a gcov-enabled build of CVC4... no
checking whether to do a profiling-enabled build of CVC4... no
checking whether user requested glpk support... no, user didn't request glpk
checking whether user requested abc support... no, user didn't request abc
checking whether user requested CaDiCaL support... no, user didn't request CaDiCaL
checking whether user requested cryptominisat support... no, user didn't request cryptominisat
checking whether user requested LFSC support... no, user didn't request LFSC
checking whether user requested symfpu support... no, user didn't request symfpu
checking whether std::hash<uint64_t> is already specialized... yes
checking for the relationship between long and int64_t... no relationship detected
checking for antlr3... no
configure: WARNING: No usable antlr3 script found. Make sure that the parser code has
been generated already. To obtain ANTLR see <http://www.antlr3.org/>.
    
checking whether clang++ supports -Werror... yes
checking whether clang supports -Werror... yes
checking whether clang++ supports -Wno-deprecated... yes
checking whether clang supports -Wno-deprecated... yes
checking whether clang++ supports -Wno-conversion-null... yes
checking whether clang++ supports -Wno-tautological-compare... yes
checking whether clang++ supports -Wno-parentheses... yes
checking whether clang++ supports -Wno-uninitialized... yes
checking whether clang++ supports -Wno-unused-variable... yes
checking whether clang++ supports -Wsuggest-override... yes
checking whether clang++ supports -Wnon-virtual-dtor... yes
checking whether clang++ supports -fno-strict-aliasing... yes
checking for doxygen... no
configure: WARNING: doxygen not found - will not generate any doxygen documentation
checking for perl... no
configure: WARNING: perl not found - will not generate any doxygen documentation
checking for cxxtestgen.pl... no
checking for cxxtestgen.py... no
checking for cxxtestgen... no
../../../configure: line 27356: unit: command not found
basename: missing operand
Try 'basename --help' for more information.
checking for python... python
checking for library containing clock_gettime... none required
checking for strtok_r... yes
checking for ffs... yes
checking for sigaltstack... yes
checking for ANTLR3 C runtime library... found in /usr/local
checking for presence of older antlr3AsciiFileStreamNew()... failed
checking for presence of newer antlr3FileStreamNew()... found it (must be antlr3 3.4 or similar)
checking for swig... swig
checking compatibility with version of swig... compatible version
checking for requested user language bindings... c
checking for availability of c binding... C support will be built
checking for getopt.h... yes
checking for unistd.h... (cached) yes
checking for ext/stdio_filebuf.h... no
checking for clang options needed to detect all undeclared functions... none needed
checking whether optreset is declared... yes
checking whether strerror_r is declared... yes
checking whether strerror_r returns char *... no
checking how to run the C preprocessor... clang -E
checking for Boost headers version >= 0.0.0... /nix/store/h0pk8w1k8f3pmaxi4lbvrh663wiq356k-boost-1.81.0-dev/include
checking for Boost's header version... 1_81
checking for the flags needed to use pthreads... conftest.cpp:39:23: warning: null passed to a callee that requires a non-null argument [-Wnonnull]
    pthread_attr_init(0); pthread_cleanup_push(0, 0);
                      ^
conftest.cpp:40:20: warning: null passed to a callee that requires a non-null argument [-Wnonnull]
    pthread_create(0,0,0,0); pthread_cleanup_pop(0);
                   ^
conftest.cpp:40:24: warning: null passed to a callee that requires a non-null argument [-Wnonnull]
    pthread_create(0,0,0,0); pthread_cleanup_pop(0);
                       ^
3 warnings generated.
-pthread
checking for the toolset name used by Boost for clang++... xgcc42 -xgcc
checking for boost/system/error_code.hpp... yes
checking for the Boost system library... yes
checking for boost/thread.hpp... yes
checking for the Boost thread library... yes
checking whether user requested readline support... no preference by user, will auto-detect
checking for readline in -lreadline... no
checking for readline in -lreadline... no
checking for readline in -lreadline... no
checking for readline in -lreadline... no
checking for readline in -lreadline... no
checking for readline in -lreadline... no
checking for readline in -lreadline... no
checking for readline in -lreadline... no
checking whether to build compatibility library (CVC3 API layer)... yes
checking whether to link in google perftools libraries... no (user didn't request it)
checking for java... no
checking for javac... no
checking for gcj... no
checking for javah... no
checking for gcjh... no
checking for jar... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile.builds
config.status: creating Makefile
config.status: creating proofs/signatures/Makefile
config.status: creating contrib/Makefile
config.status: creating examples/Makefile
config.status: creating examples/api/Makefile
config.status: creating examples/api/java/Makefile
config.status: creating examples/hashsmt/Makefile
config.status: creating examples/nra-translate/Makefile
config.status: creating examples/sets-translate/Makefile
config.status: creating src/Makefile
config.status: creating src/base/Makefile
config.status: creating src/bindings/Makefile
config.status: creating src/bindings/compat/Makefile
config.status: creating src/bindings/compat/c/Makefile
config.status: creating src/bindings/compat/java/Makefile
config.status: creating src/compat/Makefile
config.status: creating src/expr/Makefile
config.status: creating src/lib/Makefile
config.status: creating src/main/Makefile
config.status: creating src/options/Makefile
config.status: creating src/parser/Makefile
config.status: creating src/parser/cvc/Makefile
config.status: creating src/parser/smt1/Makefile
config.status: creating src/parser/smt2/Makefile
config.status: creating src/parser/tptp/Makefile
config.status: creating src/prop/bvminisat/Makefile
config.status: creating src/prop/minisat/Makefile
config.status: creating src/smt_util/Makefile
config.status: creating src/util/Makefile
config.status: creating test/Makefile
config.status: creating test/regress/Makefile
config.status: creating test/system/Makefile
config.status: creating test/unit/Makefile
config.status: creating src/util/floatingpoint.h.tmp
config.status: creating src/util/integer.h.tmp
config.status: creating src/util/rational.h.tmp
config.status: creating doc/cvc4.1_template.tmp
config.status: creating doc/cvc4.5.tmp
config.status: creating doc/libcvc4.3.tmp
config.status: creating doc/SmtEngine.3cvc_template.tmp
config.status: creating doc/options.3cvc_template.tmp
config.status: creating doc/libcvc4parser.3.tmp
config.status: creating doc/libcvc4compat.3.tmp
config.status: creating cvc4autoconfig.h
config.status: executing depfiles commands
config.status: executing libtool commands

CVC4 1.6

Build profile: production
Build ID     : production
Optimized    : yes, at level 3
Debug symbols: no
Proofs       : yes
Statistics   : yes
Replay       : no
Assertions   : no
Tracing      : no
Dumping      : yes
Muzzle       : no

Unit tests   : cxxtest not found; unit tests not supported
gcov support : no
gprof support: no

Static libs  : no
Shared libs  : yes
Static binary: no
Compat lib   : yes
Bindings     : c

Multithreaded: with boost threading library
Portfolio    : no

ABC          : no
CaDiCaL      : no
Cryptominisat: no
GLPK         : no
LFSC         : no
MP library   : gmp
Readline     : no
SymFPU       : no

CPPFLAGS     : -I/nix/store/h0pk8w1k8f3pmaxi4lbvrh663wiq356k-boost-1.81.0-dev/include -pthread -DCVC4_PROOF -DCVC4_STATISTICS_ON -DNDEBUG -DCVC4_DUMPING -D_GLIBCXX_VISIBILITY_DEFAULT="__attribute__((__visibility__(\"default\")))"
CXXFLAGS     : -O3 -Wsuggest-override -Wnon-virtual-dtor -Wno-deprecated
CFLAGS       : -O3 -Wno-deprecated -fexceptions
LIBS         : -lgmp 
LDFLAGS      : 

libcvc4 version        : 5:0:0
libcvc4parser version  : 5:0:0
libcvc4compat version  : 5:0:0
libcvc4bindings version: 5:0:0

Install into : /nix/store/9xjfhgmxwnlslzfrl06w7fidrj70pyi2-cvc4-1.6

CVC4 license : modified BSD

Please note that this configuration is NOT built against any GPL'ed
libraries, so it is covered by the (modified) BSD license.  This is,
however, not the best-performing configuration of CVC4.  To build
against GPL'ed libraries which improve CVC4's performance, re-configure
with '--best --enable-gpl'.

Now just type make, followed by make check or make install, as you like.

configurePhase completed in 35 seconds
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j12 SHELL=/nix/store/0wzb184kckhmggq1nlvy5xk6rykp0jl1-bash-5.2-p21/bin/bash
cd builds
make all
make[1]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds'
make[2]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production'
make  all-recursive
make[3]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production'
Making all in proofs/signatures
make[4]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/proofs/signatures'
make  all-am
make[5]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/proofs/signatures'
  CXX      signatures.lo
  CXXLD    libsignatures.la
make[5]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/proofs/signatures'
make[4]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/proofs/signatures'
Making all in src
make[4]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src'
  GEN    ../src/.subdirs
  GEN      theory/rewriter_tables.h
  GEN      theory/type_enumerator.cpp
  GEN      theory/theory_traits.h
make  all-recursive
make[5]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src'
Making all in lib
make[6]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/lib'
  CC       strtok_r.lo
  CC       ffs.lo
  CCLD     libreplacements.la
warning: ranlib: archive library: .libs/libreplacements.a the table of contents is empty (no object file members in the library define global symbols)
make[6]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/lib'
Making all in base
make[6]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/base'
  GEN      Debug_tags.tmp
  GEN      Trace_tags.tmp
grep: grep: warning: stray \ before "warning: stray \ before "

grep: grep: warning: stray \ before "
warning: stray \ before "
  GEN      Debug_tags
  GEN      Trace_tags
  GEN      Debug_tags.h
  GEN      Trace_tags.h
make  all-am
make[7]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/base'
  CXX      exception.lo
  CXX      cvc4_check.lo
  CXX      configuration.lo
  CXX      cvc4_assert.lo
  CXX      listener.lo
  CXX      output.lo
  CXXLD    libbase.la
make[7]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/base'
make[6]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/base'
Making all in options
make[6]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/options'
../../../../../src/options/mkoptions.py /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options ../../doc . /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/arith_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/arrays_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/base_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/booleans_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/builtin_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/bv_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/datatypes_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/decision_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/expr_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/fp_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/idl_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/main_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/parser_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/printer_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/proof_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/prop_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/quantifiers_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/sep_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/sets_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/smt_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/strings_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/theory_options.toml /private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/../../../src/options/uf_options.toml
generated arith_options.h
generated arith_options.cpp
generated arrays_options.h
generated arrays_options.cpp
generated base_options.h
generated base_options.cpp
generated booleans_options.h
generated booleans_options.cpp
generated builtin_options.h
generated builtin_options.cpp
generated bv_options.h
generated bv_options.cpp
generated datatypes_options.h
generated datatypes_options.cpp
generated decision_options.h
generated decision_options.cpp
generated expr_options.h
generated expr_options.cpp
generated fp_options.h
generated fp_options.cpp
generated idl_options.h
generated idl_options.cpp
generated main_options.h
generated main_options.cpp
generated parser_options.h
generated parser_options.cpp
generated printer_options.h
generated printer_options.cpp
generated proof_options.h
generated proof_options.cpp
generated prop_options.h
generated prop_options.cpp
generated quantifiers_options.h
generated quantifiers_options.cpp
generated sep_options.h
generated sep_options.cpp
generated sets_options.h
generated sets_options.cpp
generated smt_options.h
generated smt_options.cpp
generated strings_options.h
generated strings_options.cpp
generated theory_options.h
generated theory_options.cpp
generated uf_options.h
generated uf_options.cpp
generated options_holder.h
generated options.cpp
generated cvc4.1
generated SmtEngine.3cvc
generated options.3cvc
make  all-am
make[7]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/options'
  CXX      arith_heuristic_pivot_rule.lo
  CXX      arith_propagation_mode.lo
  CXX      arith_unate_lemma_mode.lo
  CXX      argument_extender_implementation.lo
  CXX      bv_bitblast_mode.lo
  CXX      decision_mode.lo
  CXX      didyoumean.lo
  CXX      language.lo
  CXX      open_ostream.lo
  CXX      printer_modes.lo
  CXX      options_public_functions.lo
  CXX      options_handler.lo
  CXX      set_language.lo
  CXX      quantifiers_modes.lo
  CXX      theoryof_mode.lo
  CXX      simplification_mode.lo
  CXX      options.lo
  CXX      arith_options.lo
  CXX      arrays_options.lo
  CXX      base_options.lo
  CXX      booleans_options.lo
  CXX      builtin_options.lo
  CXX      bv_options.lo
  CXX      datatypes_options.lo
  CXX      expr_options.lo
  CXX      decision_options.lo
  CXX      fp_options.lo
  CXX      idl_options.lo
  CXX      main_options.lo
  CXX      parser_options.lo
  CXX      printer_options.lo
  CXX      proof_options.lo
  CXX      prop_options.lo
  CXX      quantifiers_options.lo
  CXX      sep_options.lo
  CXX      sets_options.lo
  CXX      smt_options.lo
  CXX      strings_options.lo
  CXX      theory_options.lo
  CXX      uf_options.lo
  CXXLD    liboptions.la
make[7]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/options'
make[6]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/options'
Making all in util
make[6]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/util'
make  all-am
make[7]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/util'
  CXX      abstract_value.lo
  CXX      divisible.lo
  CXX      bitvector.lo
  CXX      cardinality.lo
  CXX      floatingpoint.lo
  CXX      ostream_util.lo
  CXX      index.lo
  CXX      regexp.lo
  CXX      safe_print.lo
  CXX      result.lo
  CXX      random.lo
  CXX      resource_manager.lo
  CXX      sexpr.lo
  CXX      smt2_quote_string.lo
  CXX      statistics.lo
  CXX      statistics_registry.lo
  CXX      rational_gmp_imp.lo
  CXX      integer_gmp_imp.lo
  CXXLD    libutil.la
make[7]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/util'
make[6]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/util'
Making all in expr
make[6]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/expr'
  GEN    ../../src/expr/.subdirs
  GEN      expr.cpp
  GEN      metakind.h
  GEN      expr.h
  GEN      kind.h
  GEN      kind.cpp
  GEN      metakind.cpp
  GEN      type_properties.h
  GEN      expr_manager.h
  GEN      expr_manager.cpp
  GEN      type_checker.cpp
../../../../../src/expr/kind_template.cpp:67: warning: incorrect annotation "#line 51" (it should be "#line 68")
../../../../../src/expr/kind_template.cpp:80: warning: incorrect annotation "#line 64" (it should be "#line 81")
../../../../../src/expr/kind_template.cpp:94: warning: incorrect annotation "#line 78" (it should be "#line 95")
../../../../../src/expr/kind_template.cpp:104: warning: incorrect annotation "#line 88" (it should be "#line 105")
../../../../../src/expr/kind_template.cpp:114: warning: incorrect annotation "#line 98" (it should be "#line 115")
make  all-am
make[7]: Entering directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/expr'
  CXX      array_store_all.lo
  CXX      attribute.lo
  CXX      emptyset.lo
  CXX      expr_iomanip.lo
  CXX      node_manager.lo
  CXX      node.lo
  CXX      node_value.lo
  CXX      node_manager_listeners.lo
  CXX      pickler.lo
  CXX      pickle_data.lo
  CXX      symbol_table.lo
  CXX      type.lo
  CXX      type_node.lo
  CXX      datatype.lo
In file included from ../../../../../src/expr/node_value.cpp:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:33:30: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct first_equal_to : std::binary_function<std::pair<T, U>, T, bool> {
[0;1;32m                        ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                             __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/node_value.cpp:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:45:31: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct second_equal_to : std::binary_function<std::pair<T, U>, U, bool> {
[0;1;32m                         ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                              __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/symbol_table.cpp:26:
In file included from ../../../../../src/expr/../context/cdhashmap.h:91:
[1m../../../../../src/expr/../context/context.h:572:5: [0m[0;1;35mwarning: [0m[1m'operator delete' has a non-throwing exception specification but can still throw [-Wexceptions][0m
    AlwaysAssert(false, "It is not allowed to delete a ContextObj this way!");
[0;1;32m    ^
[0m[1m../../../../../src/expr/../base/cvc4_assert.h:266:7: [0m[0;1;30mnote: [0mexpanded from macro 'AlwaysAssert'[0m
      throw ::CVC4::AssertionException(#cond, __PRETTY_FUNCTION__, __FILE__, \
[0;1;32m      ^
[0m[1m../../../../../src/expr/../context/context.h:571:15: [0m[0;1;30mnote: [0mdeallocator has a implicit non-throwing exception specification[0m
  static void operator delete(void* pMem) {
[0;1;32m              ^
[0mIn file included from ../../../../../src/expr/attribute.cpp:16:
In file included from ../../../../../src/expr/../expr/attribute.h:21:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:33:30: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct first_equal_to : std::binary_function<std::pair<T, U>, T, bool> {
[0;1;32m                        ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                             __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/symbol_table.cpp:27:
In file included from ../../../../../src/expr/../context/cdhashset.h:24:
In file included from ../../../../../src/expr/../context/cdinsert_hashmap.h:45:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:33:30: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct first_equal_to : std::binary_function<std::pair<T, U>, T, bool> {
[0;1;32m                        ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                             __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/attribute.cpp:16:
In file included from ../../../../../src/expr/../expr/attribute.h:21:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:45:31: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct second_equal_to : std::binary_function<std::pair<T, U>, U, bool> {
[0;1;32m                         ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                              __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/symbol_table.cpp:27:
In file included from ../../../../../src/expr/../context/cdhashset.h:24:
In file included from ../../../../../src/expr/../context/cdinsert_hashmap.h:45:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:45:31: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct second_equal_to : std::binary_function<std::pair<T, U>, U, bool> {
[0;1;32m                         ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                              __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/pickler.cpp:26:
In file included from ../../../../../src/expr/../expr/pickle_data.h:32:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:33:30: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct first_equal_to : std::binary_function<std::pair<T, U>, T, bool> {
[0;1;32m                        ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                             __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/node_manager.cpp:18:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:33:30: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct first_equal_to : std::binary_function<std::pair<T, U>, T, bool> {
[0;1;32m                        ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                             __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/pickler.cpp:26:
In file included from ../../../../../src/expr/../expr/pickle_data.h:32:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:45:31: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct second_equal_to : std::binary_function<std::pair<T, U>, U, bool> {
[0;1;32m                         ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                              __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/node_manager.cpp:18:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:45:31: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct second_equal_to : std::binary_function<std::pair<T, U>, U, bool> {
[0;1;32m                         ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                              __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/pickle_data.cpp:26:
In file included from ../../../../../src/expr/../expr/pickle_data.h:32:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:33:30: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct first_equal_to : std::binary_function<std::pair<T, U>, T, bool> {
[0;1;32m                        ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                             __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/pickle_data.cpp:26:
In file included from ../../../../../src/expr/../expr/pickle_data.h:32:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:45:31: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct second_equal_to : std::binary_function<std::pair<T, U>, U, bool> {
[0;1;32m                         ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                              __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/type.cpp:23:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:33:30: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct first_equal_to : std::binary_function<std::pair<T, U>, T, bool> {
[0;1;32m                        ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                             __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/type.cpp:23:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:45:31: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct second_equal_to : std::binary_function<std::pair<T, U>, U, bool> {
[0;1;32m                         ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                              __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/node.cpp:16:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:33:30: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct first_equal_to : std::binary_function<std::pair<T, U>, T, bool> {
[0;1;32m                        ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                             __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/node.cpp:16:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:45:31: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct second_equal_to : std::binary_function<std::pair<T, U>, U, bool> {
[0;1;32m                         ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                              __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0m  CXX      record.lo
  CXX      uninterpreted_constant.lo
2 errors generated.
make[7]: *** [Makefile:726: node_value.lo] Error 1
make[7]: *** Waiting for unfinished jobs....
2 errors generated.
make[7]: *** [Makefile:726: pickle_data.lo] Error 1
2 errors generated.
make[7]: *** [Makefile:726: pickler.lo] Error 1
2 errors generated.
1 warning and 2 errors generated.
make[7]: *** [Makefile:726: type.lo] Error 1
make[7]: *** [Makefile:726: symbol_table.lo] Error 1
2 errors generated.
make[7]: *** [Makefile:726: node.lo] Error 1
In file included from ../../../../../src/expr/datatype.cpp:23:
In file included from ../../../../../src/expr/../expr/attribute.h:21:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:33:30: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct first_equal_to : std::binary_function<std::pair<T, U>, T, bool> {
[0;1;32m                        ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                             __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/datatype.cpp:23:
In file included from ../../../../../src/expr/../expr/attribute.h:21:
In file included from ../../../../../src/expr/../expr/node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:45:31: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct second_equal_to : std::binary_function<std::pair<T, U>, U, bool> {
[0;1;32m                         ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                              __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0m2 errors generated.
In file included from ../../../../../src/expr/type_node.cpp:16:
In file included from ../../../../../src/expr/../expr/type_node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:33:30: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct first_equal_to : std::binary_function<std::pair<T, U>, T, bool> {
[0;1;32m                        ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                             __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mIn file included from ../../../../../src/expr/type_node.cpp:16:
In file included from ../../../../../src/expr/../expr/type_node.h:20:
In file included from ../../../../../src/expr/../expr/node_value.h:24:
In file included from ./../expr/metakind.h:157:
In file included from ../../../../../src/expr/../expr/node_value.h:398:
In file included from ../../../../../src/expr/../expr/node_manager.h:23:
In file included from ../../../../../src/expr/../expr/node.h:48:
[1m../../../../../src/expr/../util/utility.h:45:31: [0m[0;1;31merror: [0m[1mno template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?[0m
struct second_equal_to : std::binary_function<std::pair<T, U>, U, bool> {
[0;1;32m                         ~~~~~^~~~~~~~~~~~~~~
[0m[0;32m                              __binary_function
[0m[1m/nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: [0m[0;1;30mnote: [0m'__binary_function' declared here[0m
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
[0;1;32m^
[0mmake[7]: *** [Makefile:726: attribute.lo] Error 1
2 errors generated.
make[7]: *** [Makefile:726: node_manager.lo] Error 1
In file included from ../../../../../src/expr/type_node.cpp:21:
In file included from ../../../../../src/theory/fp/kinds:53:
[1m../../../../../src/expr/../theory/fp/theory_fp_type_rules.h:624:19: [0m[0;1;31merror: [0m[1mISO C++17 does not allow dynamic exception specifications [-Wdynamic-exception-spec][0m
      bool check) throw(TypeCheckingExceptionPrivate, AssertionException)
[0;1;32m                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1m../../../../../src/expr/../theory/fp/theory_fp_type_rules.h:624:19: [0m[0;1;30mnote: [0muse 'noexcept(false)' instead[0m
      bool check) throw(TypeCheckingExceptionPrivate, AssertionException)
[0;1;32m                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[0;32m                  noexcept(false)
[0m[1m../../../../../src/expr/../theory/fp/theory_fp_type_rules.h:659:19: [0m[0;1;31merror: [0m[1mISO C++17 does not allow dynamic exception specifications [-Wdynamic-exception-spec][0m
      bool check) throw(TypeCheckingExceptionPrivate, AssertionException)
[0;1;32m                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1m../../../../../src/expr/../theory/fp/theory_fp_type_rules.h:659:19: [0m[0;1;30mnote: [0muse 'noexcept(false)' instead[0m
      bool check) throw(TypeCheckingExceptionPrivate, AssertionException)
[0;1;32m                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[0;32m                  noexcept(false)
[0m[1m../../../../../src/expr/../theory/fp/theory_fp_type_rules.h:707:19: [0m[0;1;31merror: [0m[1mISO C++17 does not allow dynamic exception specifications [-Wdynamic-exception-spec][0m
      bool check) throw(TypeCheckingExceptionPrivate, AssertionException)
[0;1;32m                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1m../../../../../src/expr/../theory/fp/theory_fp_type_rules.h:707:19: [0m[0;1;30mnote: [0muse 'noexcept(false)' instead[0m
      bool check) throw(TypeCheckingExceptionPrivate, AssertionException)
[0;1;32m                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[0;32m                  noexcept(false)
[0m[1m../../../../../src/expr/../theory/fp/theory_fp_type_rules.h:751:19: [0m[0;1;31merror: [0m[1mISO C++17 does not allow dynamic exception specifications [-Wdynamic-exception-spec][0m
      bool check) throw(TypeCheckingExceptionPrivate, AssertionException)
[0;1;32m                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1m../../../../../src/expr/../theory/fp/theory_fp_type_rules.h:751:19: [0m[0;1;30mnote: [0muse 'noexcept(false)' instead[0m
      bool check) throw(TypeCheckingExceptionPrivate, AssertionException)
[0;1;32m                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[0;32m                  noexcept(false)
[0m2 errors generated.
make[7]: *** [Makefile:726: datatype.lo] Error 1
6 errors generated.
make[7]: *** [Makefile:726: type_node.lo] Error 1
make[7]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/expr'
make[6]: *** [Makefile:622: all] Error 2
make[6]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src/expr'
make[5]: *** [Makefile:2771: all-recursive] Error 1
make[5]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src'
make[4]: *** [Makefile:1598: all] Error 2
make[4]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production/src'
make[3]: *** [Makefile:867: all-recursive] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production'
make[2]: *** [Makefile:653: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds/aarch64-apple-darwin23.4.0/production'
make[1]: *** [Makefile:62: all] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-cvc4-1.6.drv-3/cvc4-1.6/builds'
make: *** [Makefile:12: all] Error 1
```
