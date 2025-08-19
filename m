From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Tue, 19 Aug 2025 05:41:02 +0000
Message-ID: <386401.c3199278381@nixpkgs.nixlore.dev>
In-Reply-To: <386401@nixpkgs.nixlore.dev>
References: <386401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386401#issuecomment-3199278381
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like building this package from unstable still requires building spidermonkey for i686, causing a build failure when gjs fails to build. Are there any plans to fix it, hopefully by removing this dependency?

gjs build failure
```
building '/nix/store/zc5p2klln0qyh8aqgl7g2i984jfrxlsk-gjs-1.84.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/zizdhg6dcxzp72q1fp20kp7v4ka15v83-gjs-1.84.2.tar.xz
source root is gjs-1.84.2
separate-debug-info: recording checksum of source files for debug support...
setting SOURCE_DATE_EPOCH to timestamp 1744578736 of file "gjs-1.84.2/util/misc.h"
Running phase: patchPhase
applying patch /nix/store/cq348khrzgs730m5b0h7pg1kqjrndgf7-fix-paths.patch
patching file installed-tests/debugger-test.sh
Hunk #1 succeeded at 6 (offset 3 lines).
applying patch /nix/store/ww092vqlypsxzsrmwpn623is93kdkxbv-installed-tests-path.patch
patching file installed-tests/js/meson.build
Hunk #2 succeeded at 84 (offset 2 lines).
Hunk #3 succeeded at 124 (offset -1 lines).
patching file installed-tests/meson.build
Hunk #1 succeeded at 37 (offset 7 lines).
Hunk #2 succeeded at 91 (offset 6 lines).
patching file installed-tests/script.test.in
patching file meson.build
Hunk #2 succeeded at 569 (offset -8 lines).
patching file meson_options.txt
applying patch /nix/store/q6awgw6mfswn4l1r1cb59m549znf6zps-disable-introspection-test.patch
patching file installed-tests/js/meson.build
Hunk #1 succeeded at 34 (offset -89 lines).
patching script interpreter paths in build/choose-tests-locale.sh
build/choose-tests-locale.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bghscrfsaxhrpknl5g78xx3hh9xffimd-bash-5.3p0/bin/sh"
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2 --libdir=/nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/lib --libexecdir=/nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/libexec --bindir=/nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/bin --sbindir=/nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/sbin --includedir=/nix/store/7v61vmibfrcla5c8pmb034j3r3yd2134-gjs-1.84.2-dev/include --mandir=/nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/share/man --infodir=/nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/share/info --localedir=/nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dinstalled_test_prefix=/nix/store/08367b10626rxa5rgwsh4l020s0h85da-gjs-1.84.2-installedTests
The Meson build system
Version: 1.8.2
Source dir: /build/gjs-1.84.2
Build dir: /build/gjs-1.84.2/build
Build type: native build
Project name: gjs
Project version: 1.84.2
C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: gcc ld.bfd 2.44
C++ compiler for the host machine: g++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
C++ linker for the host machine: g++ ld.bfd 2.44
Host machine cpu family: x86
Host machine cpu: i686
Compiler for C++ supports arguments -fno-strict-aliasing: YES 
Compiler for C++ supports arguments -Wno-variadic-macros: YES 
Compiler for C++ supports arguments -Wno-missing-field-initializers: YES 
Compiler for C++ supports arguments -Wno-dangling-pointer: YES 
Compiler for C supports arguments -Wno-typedef-redefinition: NO 
Compiler for C++ supports link arguments -Bsymbolic-functions: YES 
Compiler for C supports arguments -fno-semantic-interposition: YES 
Compiler for C++ supports arguments -fno-semantic-interposition: YES 
Found pkg-config: YES (/nix/store/libhn5ps6lm6qcxgb822mw4905nqvc3n-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency glib-2.0 found: YES 2.84.3
Run-time dependency gthread-2.0 found: YES 2.84.3
Run-time dependency gobject-2.0 found: YES 2.84.3
Run-time dependency gio-2.0 found: YES 2.84.3
Run-time dependency libffi found: YES 3.5.1
Run-time dependency gobject-introspection-1.0 found: YES 1.84.0
Run-time dependency cairo found: YES 1.18.4
Run-time dependency cairo-gobject found: YES 1.18.4
Run-time dependency cairo-xlib found: YES 1.18.4
Run-time dependency mozjs-128 found: YES 128.5.0
Run-time dependency sysprof-capture-4 found: YES 48.0
Library readline found: YES
Checking if "64-bit atomics built-in" links: YES 
Checking for function "timer_settime" : YES 
Checking if "SpiderMonkey is a non-debug build" with dependency mozjs-128 compiles: YES 
Checking if "SpiderMonkey sanity check" with dependency mozjs-128 runs: YES
Program dtrace found: NO
Program dbus-run-session found: YES (/nix/store/4wx87c6nlydiyiygxff47fnr7l4ab5ka-dbus-1.14.10/bin/dbus-run-session)
Program glib-compile-schemas found: YES (/nix/store/adi78jnawkq5bi44r8xmq6i35byskv03-glib-2.84.3-dev/bin/glib-compile-schemas)
Check usable header "readline/readline.h" : YES 
Check usable header "sys/syscall.h" : YES 
Check usable header "unistd.h" : YES 
Check usable header "signal.h" : YES 
Configuring config.h using configuration
Configuring gjs.stp using configuration
Dependency gio-2.0 found: YES 2.84.3 (cached)
Program /nix/store/adi78jnawkq5bi44r8xmq6i35byskv03-glib-2.84.3-dev/bin/glib-compile-resources found: YES (/nix/store/adi78jnawkq5bi44r8xmq6i35byskv03-glib-2.84.3-dev/bin/glib-compile-resources)
Run-time dependency gio-unix-2.0 found: YES 2.84.3
Compiler for C++ supports link arguments -Wl,--version-script,/build/gjs-1.84.2/libgjs.map: YES 
Compiler for C++ supports link arguments -Wl,-exported_symbols_list,/build/gjs-1.84.2/libgjs.symbols: NO 
Dependency gobject-introspection-1.0 found: YES 1.84.0 (cached)
Dependency gobject-introspection-1.0 found: YES 1.84.0 (cached)
Program /nix/store/ns6i3wjx93vz8qhwwkc0x098qs5d040w-gobject-introspection-1.84.0-dev/bin/g-ir-scanner found: YES (/nix/store/ns6i3wjx93vz8qhwwkc0x098qs5d040w-gobject-introspection-1.84.0-dev/bin/g-ir-scanner)
Dependency gobject-introspection-1.0 found: YES 1.84.0 (cached)
Program /nix/store/ns6i3wjx93vz8qhwwkc0x098qs5d040w-gobject-introspection-1.84.0-dev/bin/g-ir-compiler found: YES (/nix/store/ns6i3wjx93vz8qhwwkc0x098qs5d040w-gobject-introspection-1.84.0-dev/bin/g-ir-compiler)

Executing subproject gobject-introspection-tests 

gobject-introspection-tests| Project name: gobject-introspection-tests
gobject-introspection-tests| Project version: unversioned
gobject-introspection-tests| C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
gobject-introspection-tests| C linker for the host machine: gcc ld.bfd 2.44
gobject-introspection-tests| Dependency glib-2.0 found: YES 2.84.3 (cached)
gobject-introspection-tests| Dependency gobject-2.0 found: YES 2.84.3 (cached)
gobject-introspection-tests| Dependency gio-2.0 found: YES 2.84.3 (cached)
gobject-introspection-tests| Dependency cairo found: YES 1.18.4 (cached)
gobject-introspection-tests| Dependency cairo-gobject found: YES 1.18.4 (cached)
gobject-introspection-tests| Build targets in project: 23
gobject-introspection-tests| Subproject gobject-introspection-tests finished.

Run-time dependency gtk4 found: YES 4.18.6
Configuring testCommandLine.sh.test using configuration
Configuring testCommandLineModules.sh.test using configuration
Configuring testWarnings.sh.test using configuration
Configuring testGtk4Warnings.sh.test using configuration
Dependency gio-2.0 found: YES 2.84.3 (cached)
Program /nix/store/adi78jnawkq5bi44r8xmq6i35byskv03-glib-2.84.3-dev/bin/glib-compile-resources found: YES (/nix/store/adi78jnawkq5bi44r8xmq6i35byskv03-glib-2.84.3-dev/bin/glib-compile-resources)
Dependency gio-2.0 found: YES 2.84.3 (cached)
Program /nix/store/adi78jnawkq5bi44r8xmq6i35byskv03-glib-2.84.3-dev/bin/glib-compile-schemas found: YES (/nix/store/adi78jnawkq5bi44r8xmq6i35byskv03-glib-2.84.3-dev/bin/glib-compile-schemas)
Configuring testself.test using configuration
Configuring testCairo.test using configuration
Configuring testExceptions.test using configuration
Configuring testFormat.test using configuration
Configuring testFundamental.test using configuration
Configuring testGettext.test using configuration
Configuring testGIMarshalling.test using configuration
Configuring testGio.test using configuration
Configuring testGLib.test using configuration
Configuring testGObject.test using configuration
Configuring testGObjectClass.test using configuration
Configuring testGObjectInterface.test using configuration
Configuring testGObjectValue.test using configuration
Configuring testGTypeClass.test using configuration
Configuring testImporter.test using configuration
Configuring testImporter2.test using configuration
Configuring testLang.test using configuration
Configuring testLegacyByteArray.test using configuration
Configuring testLegacyClass.test using configuration
Configuring testLegacyGObject.test using configuration
Configuring testMainloop.test using configuration
Configuring testNamespace.test using configuration
Configuring testPackage.test using configuration
Configuring testParamSpec.test using configuration
Configuring testPrint.test using configuration
Configuring testPromise.test using configuration
Configuring testRegress.test using configuration
Configuring testSignals.test using configuration
Configuring testSystem.test using configuration
Configuring testTweener.test using configuration
Configuring testWarnLib.test using configuration
Configuring testGtk3.test using configuration
Configuring testGObjectDestructionAccess.test using configuration
Configuring testLegacyGtk.test using configuration
Configuring testGDBus.test using configuration
Configuring testGtk4.test using configuration
Configuring testAsync.test using configuration
Configuring testCairoModule.test using configuration
Configuring testConsole.test using configuration
Configuring testESModules.test using configuration
Configuring testAsyncMainloop.test using configuration
Configuring testEncoding.test using configuration
Configuring testGLibLogWriter.test using configuration
Configuring testGlobal.test using configuration
Configuring testTimers.test using configuration
Configuring testUtility.test using configuration
Configuring testWeakRef.test using configuration
Program debugger-test.sh found: YES (/build/gjs-1.84.2/installed-tests/debugger-test.sh)
Configuring backtrace.test using configuration
Configuring breakpoint.test using configuration
Configuring continue.test using configuration
Configuring delete.test using configuration
Configuring detach.test using configuration
Configuring down-up.test using configuration
Configuring finish.test using configuration
Configuring frame.test using configuration
Configuring keys.test using configuration
Configuring lastvalues.test using configuration
Configuring list.test using configuration
Configuring next.test using configuration
Configuring print.test using configuration
Configuring quit.test using configuration
Configuring return.test using configuration
Configuring set.test using configuration
Configuring step.test using configuration
Configuring throw.test using configuration
Configuring until.test using configuration
Configuring sourcemap-dynamic-module.test using configuration
Configuring sourcemap-separate-module.test using configuration
Configuring sourcemap-separate.test using configuration
Configuring sourcemap-inlined.test using configuration
Configuring sourcemap-inlined-module.test using configuration
Configuring throw-ignored.test using configuration
Dependency gio-2.0 found: YES 2.84.3 (cached)
Program /nix/store/adi78jnawkq5bi44r8xmq6i35byskv03-glib-2.84.3-dev/bin/glib-compile-resources found: YES (/nix/store/adi78jnawkq5bi44r8xmq6i35byskv03-glib-2.84.3-dev/bin/glib-compile-resources)
Build targets in project: 36

gobject-introspection-tests unversioned

    Build type            : plain
    Install test libraries: YES
    GLib                  : 2.84.3 (in /nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3)
    Cairo support         : YES
    Cairo                 : 1.18.4 (in /nix/store/wqzfpzcxfsdphl84yzmify3f6ycajgmb-cairo-1.18.4)
    Cairo-gobject         : 1.18.4 (in /nix/store/wqzfpzcxfsdphl84yzmify3f6ycajgmb-cairo-1.18.4)
    Install location      : /nix/store/08367b10626rxa5rgwsh4l020s0h85da-gjs-1.84.2-installedTests/libexec/installed-tests/gjs

gjs 1.84.2

  Directories
    prefix                     : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2
    bindir                     : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/bin
    libdir                     : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/lib
    datadir                    : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/share
    libexecdir                 : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/libexec

  Dependencies
    libffi                     : 3.5.1 (in /nix/store/f19p9li5xjcbvqyg6df7j4aq2bz9avw0-libffi-3.5.1)
    GLib                       : 2.84.3 (in /nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3)
    GObject introspection      : 1.84.0 (in /nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0)
    SpiderMonkey               : 128.5.0 (in /nix/store/wd0cw20c83sm5iysp42drqj5a4df4xyc-spidermonkey-128.5.0, release build)
    Readline                   : (library)
    Sysprof                    : 48.0 (in /nix/store/hjf7660q9jv8kb9zdri2xdh65js3wkxg-libsysprof-capture-48.0)

  Build options
    Build type                 : plain
    Installed tests            : YES
    -Bsymbolic-functions       : YES
    Skip DBus tests            : NO
    Skip GTK tests             : NO
    Extra debug logs           : NO
    Precompiled headers        : YES

  Optional features
    Use readline for input     : YES
    Profiler (Linux only)      : YES
    Dtrace debugging           : NO
    Systemtap debugging        : NO

  Subprojects
    gobject-introspection-tests: YES

  User defined options
    auto_features              : enabled
    bindir                     : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/bin
    buildtype                  : plain
    includedir                 : /nix/store/7v61vmibfrcla5c8pmb034j3r3yd2134-gjs-1.84.2-dev/include
    infodir                    : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/share/info
    installed_test_prefix      : /nix/store/08367b10626rxa5rgwsh4l020s0h85da-gjs-1.84.2-installedTests
    libdir                     : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/lib
    libexecdir                 : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/libexec
    localedir                  : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/share/locale
    mandir                     : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/share/man
    prefix                     : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2
    sbindir                    : /nix/store/j5fsgm301k365nzfcg6w3yl2l56z08n3-gjs-1.84.2/sbin
    wrap_mode                  : nodownload

Found ninja-1.12.1 at /nix/store/f2k34qw2ss5hvxg9z4jcfqhb8lpbddp6-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j72
[1/137] Compiling gschemas installed-tests/js/gsettings-compile-installed-tests_js
[2/137] Generating js-resources_h with a custom command
[3/137] Generating test/mock-js-resources_c with a custom command
[4/137] Generating test/mock-js-resources_h with a custom command
[5/137] Generating installed-tests/js/jsunit-resources_h with a custom command
[6/137] Generating installed-tests/js/jsunit-resources_c with a custom command
[7/137] Generating js-resources_c with a custom command
[8/137] Compiling C object subprojects/gobject-introspection-tests/libregress.so.p/regress-unix.c.o
[9/137] Compiling C object subprojects/gobject-introspection-tests/libwarnlib.so.p/warnlib.c.o
[10/137] Compiling C object subprojects/gobject-introspection-tests/libutility.so.p/utility.c.o
[11/137] Compiling C object subprojects/gobject-introspection-tests/libgimarshallingtests.so.p/gimarshallingtestsextra.c.o
[12/137] Compiling C object test/gjs-tests.p/meson-generated_.._mock-js-resources.c.o
[13/137] Linking target subprojects/gobject-introspection-tests/libwarnlib.so
[14/137] Linking target subprojects/gobject-introspection-tests/libutility.so
[15/137] Compiling C object subprojects/gobject-introspection-tests/libregress.so.p/drawable.c.o
[16/137] Compiling C object libgjs.so.0.0.0.p/libgjs-private_gjs-match-info.c.o
[17/137] Compiling C++ object test/gjs-tests.p/gjs-test-no-introspection-object.cpp.o
[18/137] Compiling C object subprojects/gobject-introspection-tests/libregress.so.p/annotation.c.o
[19/137] Compiling C object libjs-resources.a.p/meson-generated_.._js-resources.c.o
[20/137] Linking static target libjs-resources.a
[21/137] Compiling C object test/gjs-tests-internal.p/meson-generated_.._.._js-resources.c.o
[22/137] Compiling C object libgjs.so.0.0.0.p/libgjs-private_gjs-gdbus-wrapper.c.o
[23/137] Compiling C object subprojects/gobject-introspection-tests/libregress.so.p/regressextra.c.o
[24/137] Compiling C object libgjs.so.0.0.0.p/libgjs-private_gjs-util.c.o
[25/137] Compiling C object installed-tests/js/minijasmine.p/meson-generated_.._jsunit-resources.c.o
[26/137] Compiling C object subprojects/gobject-introspection-tests/libregress.so.p/foo.c.o
[27/137] Compiling C++ object installed-tests/js/minijasmine.p/.._minijasmine.cpp.o
[28/137] Compiling C++ object test/gjs-tests-internal.p/gjs-tests-internal.cpp.o
[29/137] Compiling C object subprojects/gobject-introspection-tests/libregress.so.p/regress.c.o
[30/137] Generating subprojects/gobject-introspection-tests/Utility-1.0.gir with a custom command (wrapped by meson to set env)
[31/137] Linking target subprojects/gobject-introspection-tests/libregress.so
[32/137] Generating subprojects/gobject-introspection-tests/Utility-1.0.typelib with a custom command
[33/137] Generating subprojects/gobject-introspection-tests/WarnLib-1.0.gir with a custom command (wrapped by meson to set env)
../subprojects/gobject-introspection-tests/warnlib.h:37: Warning: WarnLib: symbol='do_moo': missing parameter name; undocumentable
../subprojects/gobject-introspection-tests/warnlib.h:37: Warning: WarnLib: symbol='do_moo': missing parameter name; undocumentable
../subprojects/gobject-introspection-tests/warnlib.h:43: Warning: WarnLib: symbol='warnlib_whatever_do_moo': missing parameter name; undocumentable
../subprojects/gobject-introspection-tests/warnlib.h:43: Warning: WarnLib: symbol='warnlib_whatever_do_moo': missing parameter name; undocumentable
../subprojects/gobject-introspection-tests/warnlib.h:45: Warning: WarnLib: symbol='warnlib_whatever_do_boo': missing parameter name; undocumentable
../subprojects/gobject-introspection-tests/warnlib.h:45: Warning: WarnLib: symbol='warnlib_whatever_do_boo': missing parameter name; undocumentable
../subprojects/gobject-introspection-tests/warnlib.c:41: Warning: WarnLib: warnlib_whatever_do_boo: unknown parameter 'y' in documentation comment, should be one of 'arg1', 'arg2'
../subprojects/gobject-introspection-tests/warnlib.c:40: Warning: WarnLib: warnlib_whatever_do_boo: unknown parameter 'x' in documentation comment, should be one of 'arg1', 'arg2'
<unknown>:: Warning: WarnLib: (ErrorQuarkFunction)unpaired_error_quark: warnlib_unpaired_error_quark: Couldn't find corresponding enumeration
[34/137] Compiling C++ object test/libgjs-tests-common.a.p/gjs-test-common.cpp.o
[35/137] Compiling C++ object gjs-console.p/gjs_console.cpp.o
[36/137] Generating subprojects/gobject-introspection-tests/WarnLib-1.0.typelib with a custom command
[37/137] Compiling C++ object test/libgjs-tests-common.a.p/gjs-test-utils.cpp.o
[38/137] Linking static target test/libgjs-tests-common.a
[39/137] Compiling C++ object installed-tests/js/libgjstesttools/libgjstesttools.so.p/gjs-test-tools.cpp.o
[40/137] Compiling C++ object test/gjs-tests.p/gjs-test-coverage.cpp.o
[41/137] Compiling C++ object test/gjs-tests-internal.p/gjs-test-rooting.cpp.o
[42/137] Compiling C++ object test/gjs-tests-internal.p/gjs-test-jsapi-utils.cpp.o
[43/137] Compiling C object subprojects/gobject-introspection-tests/libgimarshallingtests.so.p/gimarshallingtests.c.o
[44/137] Linking target subprojects/gobject-introspection-tests/libgimarshallingtests.so
[45/137] Compiling C++ object test/gjs-tests-internal.p/gjs-test-call-args.cpp.o
[46/137] Generating subprojects/gobject-introspection-tests/RegressUnix-1.0.gir with a custom command (wrapped by meson to set env)
[47/137] Generating subprojects/gobject-introspection-tests/RegressUnix-1.0.typelib with a custom command
[48/137] Generating subprojects/gobject-introspection-tests/Regress-1.0.gir with a custom command (wrapped by meson to set env)
[49/137] Generating subprojects/gobject-introspection-tests/Regress-1.0.typelib with a custom command
[50/137] Compiling C++ object test/gjs-tests.p/gjs-tests.cpp.o
[51/137] Precompiling header ../gjs/gjs_pch.hh
[52/137] Precompiling header ../gjs/gjs_pch.hh
[53/137] Compiling C++ object test/gjs-tests-internal.p/gjs-test-toggle-queue.cpp.o
[54/137] Generating subprojects/gobject-introspection-tests/GIMarshallingTests-1.0.gir with a custom command (wrapped by meson to set env)
[55/137] Compiling C++ object libgjs-internal.a.p/gjs_error-types.cpp.o
[56/137] Generating subprojects/gobject-introspection-tests/GIMarshallingTests-1.0.typelib with a custom command
[57/137] Compiling C++ object libgjs-internal.a.p/gjs_mem.cpp.o
[58/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-path.cpp.o
[59/137] Compiling C++ object libgjs-internal.a.p/gjs_mainloop.cpp.o
[60/137] Compiling C++ object libgjs-jsapi.a.p/util_console.cpp.o
[61/137] Compiling C++ object libgjs-jsapi.a.p/util_misc.cpp.o
[62/137] Compiling C++ object libgjs-internal.a.p/gi_cwrapper.cpp.o
[63/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-radial-gradient.cpp.o
[64/137] Compiling C++ object libgjs-internal.a.p/gjs_engine.cpp.o
[65/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-ps-surface.cpp.o
[66/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-linear-gradient.cpp.o
[67/137] Compiling C++ object libgjs-internal.a.p/gi_enumeration.cpp.o
[68/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-svg-surface.cpp.o
[69/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-gradient.cpp.o
[70/137] Compiling C++ object libgjs-jsapi.a.p/gjs_jsapi-simple-wrapper.cpp.o
[71/137] Compiling C++ object libgjs-internal.a.p/gi_closure.cpp.o
[72/137] Compiling C++ object libgjs-internal.a.p/modules_print.cpp.o
[73/137] Compiling C++ object libgjs-internal.a.p/gjs_objectbox.cpp.o
[74/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-pdf-surface.cpp.o
[75/137] Compiling C++ object libgjs-internal.a.p/gjs_native.cpp.o
[76/137] Compiling C++ object libgjs-internal.a.p/gjs_promise.cpp.o
[77/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-solid-pattern.cpp.o
[78/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-pattern.cpp.o
[79/137] Compiling C++ object libgjs-internal.a.p/gjs_stack.cpp.o
[80/137] Compiling C++ object libgjs-jsapi.a.p/gjs_jsapi-dynamic-class.cpp.o
[81/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-image-surface.cpp.o
[82/137] Compiling C++ object libgjs-internal.a.p/gjs_atoms.cpp.o
[83/137] Compiling C++ object libgjs-internal.a.p/gjs_deprecation.cpp.o
[84/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-surface-pattern.cpp.o
[85/137] Compiling C++ object libgjs-internal.a.p/gi_wrapperutils.cpp.o
[86/137] Compiling C++ object libgjs-internal.a.p/gjs_debugger.cpp.o
[87/137] Compiling C++ object libgjs-internal.a.p/gjs_coverage.cpp.o
[88/137] Compiling C++ object libgjs-jsapi.a.p/util_log.cpp.o
[89/137] Compiling C++ object libgjs-internal.a.p/gi_gtype.cpp.o
[90/137] Compiling C++ object libgjs-internal.a.p/gjs_profiler.cpp.o
[91/137] Compiling C++ object libgjs-internal.a.p/gi_param.cpp.o
[92/137] Compiling C++ object libgjs-internal.a.p/gi_interface.cpp.o
[93/137] Compiling C++ object libgjs-internal.a.p/modules_console.cpp.o
[94/137] Compiling C++ object libgjs-internal.a.p/gi_ns.cpp.o
[95/137] Compiling C++ object libgjs-internal.a.p/gjs_global.cpp.o
[96/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-surface.cpp.o
[97/137] Compiling C++ object libgjs-internal.a.p/gjs_text-encoding.cpp.o
[98/137] Compiling C++ object libgjs-jsapi.a.p/gjs_jsapi-util-error.cpp.o
[99/137] Compiling C++ object libgjs-internal.a.p/gi_toggle.cpp.o
[100/137] Compiling C++ object libgjs-internal.a.p/gi_union.cpp.o
[101/137] Compiling C++ object libgjs-internal.a.p/gjs_byteArray.cpp.o
[102/137] Compiling C++ object libgjs-internal.a.p/modules_cairo.cpp.o
[103/137] Compiling C++ object libgjs-internal.a.p/gi_gobject.cpp.o
[104/137] Compiling C++ object libgjs-internal.a.p/modules_system.cpp.o
[105/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-region.cpp.o
[106/137] Compiling C++ object libgjs-internal.a.p/gi_foreign.cpp.o
[107/137] Compiling C++ object libgjs-internal.a.p/gjs_internal.cpp.o
[108/137] Compiling C++ object libgjs-internal.a.p/gi_fundamental.cpp.o
[109/137] Compiling C++ object libgjs-internal.a.p/gi_repo.cpp.o
[110/137] Compiling C++ object libgjs-jsapi.a.p/gjs_jsapi-util-string.cpp.o
[111/137] Compiling C++ object libgjs-internal.a.p/gi_gerror.cpp.o
[112/137] Compiling C++ object libgjs-internal.a.p/gjs_module.cpp.o
[113/137] Compiling C++ object libgjs-jsapi.a.p/gjs_jsapi-util.cpp.o
[114/137] Linking static target libgjs-jsapi.a
[115/137] Compiling C++ object libgjs-internal.a.p/gi_private.cpp.o
[116/137] Compiling C++ object libgjs-internal.a.p/gjs_importer.cpp.o
[117/137] Compiling C++ object libgjs-internal.a.p/gi_value.cpp.o
[118/137] Compiling C++ object libgjs-internal.a.p/gi_function.cpp.o
[119/137] Compiling C++ object libgjs-internal.a.p/gi_boxed.cpp.o
[120/137] Compiling C++ object libgjs-internal.a.p/modules_cairo-context.cpp.o
[121/137] Compiling C++ object libgjs-internal.a.p/gjs_context.cpp.o
[122/137] Compiling C++ object libgjs-internal.a.p/gi_arg.cpp.o
[123/137] Compiling C++ object libgjs-internal.a.p/gi_arg-cache.cpp.o
[124/137] Compiling C++ object libgjs-internal.a.p/gi_object.cpp.o
[125/137] Linking static target libgjs-internal.a
[126/137] Linking target libgjs.so.0.0.0
[127/137] Generating symbol file libgjs.so.0.0.0.p/libgjs.so.0.0.0.symbols
[128/137] Linking target installed-tests/js/libgjstesttools/libgjstesttools.so
[129/137] Linking target installed-tests/js/minijasmine
[130/137] Linking target gjs-console
[131/137] Generating symbol file installed-tests/js/libgjstesttools/libgjstesttools.so.p/libgjstesttools.so.symbols
[132/137] Generating GjsPrivate-1.0.gir with a custom command (wrapped by meson to set env)
[133/137] Linking target test/gjs-tests
[134/137] Generating GjsPrivate-1.0.typelib with a custom command
[135/137] Generating installed-tests/js/libgjstesttools/GjsTestTools-1.0.gir with a custom command (wrapped by meson to set env)
[136/137] Generating installed-tests/js/libgjstesttools/GjsTestTools-1.0.typelib with a custom command
[137/137] Linking target test/gjs-tests-internal
Running phase: checkPhase
ninja: Entering directory `/build/gjs-1.84.2/build'
ninja: no work to do.
 1/78 gjs:Scripts / CommandLineModules                 OK              0.40s   3 subtests passed
 2/78 gjs:JS / self                                    OK              0.39s   6 subtests passed
 3/78 gjs:JS / Exceptions                              OK              0.38s   27 subtests passed
 4/78 gjs:JS / Format                                  OK              0.38s   12 subtests passed
 5/78 gjs:JS / Fundamental                             OK              0.37s   10 subtests passed
 6/78 gjs:JS / Gettext                                 OK              0.37s   1 subtests passed
 7/78 gjs:JS / Gio                                     OK              0.36s   40 subtests passed
 8/78 gjs:JS / GLib                                    OK              0.36s   49 subtests passed
 9/78 gjs:JS / GObject                                 OK              0.36s   25 subtests passed
10/78 gjs:JS / GObjectInterface                        OK              0.35s   37 subtests passed
11/78 gjs:JS / GTypeClass                              OK              0.35s   8 subtests passed
12/78 gjs:JS / Importer                                OK              0.34s   38 subtests passed
13/78 gjs:JS / Importer2                               OK              0.34s   4 subtests passed
14/78 gjs:JS / Lang                                    OK              0.34s   9 subtests passed
15/78 gjs:JS / LegacyByteArray                         OK              0.33s   29 subtests passed
16/78 gjs:JS / LegacyClass                             OK              0.33s   62 subtests passed
17/78 gjs:JS / LegacyGObject                           OK              0.33s   60 subtests passed
18/78 gjs:JS / Namespace                               OK              0.32s   1 subtests passed
19/78 gjs:JS / Package                                 OK              0.32s   20 subtests passed
20/78 gjs:JS / ParamSpec                               OK              0.32s   29 subtests passed
21/78 gjs:JS / Print                                   OK              0.31s   49 subtests passed
22/78 gjs:JS / Promise                                 OK              0.31s   3 subtests passed
23/78 gjs:JS / Signals                                 OK              0.30s   42 subtests passed
24/78 gjs:JS / System                                  OK              0.30s   13 subtests passed
25/78 gjs:JS / Tweener                                 OK              0.30s   17 subtests passed
26/78 gjs:JS / WarnLib                                 OK              0.29s   3 subtests passed
27/78 gjs:JS / Async                                   OK              0.26s   10 subtests passed
28/78 gjs:JS / CairoModule                             OK              0.26s   3 subtests passed
29/78 gjs:JS / GLibLogWriter                           OK              0.23s   4 subtests passed
30/78 gjs:JS / Global                                  OK              0.23s   10 subtests passed
31/78 gjs:JS / Mainloop                                OK              0.38s   8 subtests passed
32/78 gjs:JS / GObjectClass                            OK              0.43s   130 subtests passed
▶ 33/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/next.debugger FAIL          
▶ 34/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/finish.debugger FAIL          
▶ 35/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/frame.debugger FAIL          
▶ 36/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/keys.debugger FAIL          
▶ 37/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/print.debugger FAIL          
▶ 38/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/quit.debugger FAIL          
▶ 39/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/list.debugger FAIL          
▶ 40/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/return.debugger FAIL          
▶ 41/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/set.debugger FAIL          
42/78 gjs:JS / WeakRef                                 OK              0.26s   5 subtests passed
43/78 gjs:JS / GObjectValue                            OK              0.43s   183 subtests passed
44/78 gjs:JS / AsyncMainloop                           OK              0.30s   1 subtests passed
45/78 gjs:JS / Utility                                 OK              0.28s   5 subtests passed
46/78 gjs:JS / ESModules                               OK              0.31s   36 subtests passed
33/78 gjs:Debugger / next command                      FAIL            0.22s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 MALLOC_PERTURB_=216 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/next.debugger
 ✀  
stderr:

(gjs-console:2072): Gjs-WARNING **: 05:35:04.609: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


34/78 gjs:Debugger / finish command                    FAIL            0.24s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals MALLOC_PERTURB_=70 LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/finish.debugger
 ✀  
stderr:

(gjs-console:1961): Gjs-WARNING **: 05:35:04.597: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


35/78 gjs:Debugger / frame command                     FAIL            0.24s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MALLOC_PERTURB_=225 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/frame.debugger
 ✀  
stderr:

(gjs-console:1998): Gjs-WARNING **: 05:35:04.605: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


36/78 gjs:Debugger / keys command                      FAIL            0.24s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 MALLOC_PERTURB_=58 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/keys.debugger
 ✀  
stderr:

(gjs-console:2016): Gjs-WARNING **: 05:35:04.605: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


37/78 gjs:Debugger / print command                     FAIL            0.22s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 MALLOC_PERTURB_=26 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/print.debugger
 ✀  
stderr:

(gjs-console:2079): Gjs-WARNING **: 05:35:04.612: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


38/78 gjs:Debugger / quit command                      FAIL            0.22s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MALLOC_PERTURB_=225 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/quit.debugger
 ✀  
stderr:

(gjs-console:2093): Gjs-WARNING **: 05:35:04.612: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


39/78 gjs:Debugger / list command                      FAIL            0.23s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 MALLOC_PERTURB_=190 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/list.debugger
 ✀  
stderr:

(gjs-console:2045): Gjs-WARNING **: 05:35:04.615: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


40/78 gjs:Debugger / return command                    FAIL            0.22s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 MALLOC_PERTURB_=181 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/return.debugger
 ✀  
stderr:

(gjs-console:2103): Gjs-WARNING **: 05:35:04.619: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


47/78 gjs:Scripts / Warnings                           OK              0.53s   3 subtests passed
41/78 gjs:Debugger / set command                       FAIL            0.21s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes MALLOC_PERTURB_=73 LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/set.debugger
 ✀  
stderr:

(gjs-console:2130): Gjs-WARNING **: 05:35:04.624: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


48/78 gjs:Debugger / throw command                     OK              0.21s   1 subtests passed
49/78 gjs:JS / Encoding                                OK              0.33s   56 subtests passed
50/78 gjs:dbus / GDBus                                 OK              0.37s   63 subtests passed
51/78 gjs:JS / LegacyGtk                               OK              0.38s   8 subtests passed
52/78 gjs:Debugger / until command                     OK              0.22s   1 subtests passed
53/78 gjs:Scripts / Gtk4Warnings                       OK              0.54s   1 subtests passed
54/78 gjs:JS / Gtk3                                    OK              0.39s   28 subtests passed
▶ 55/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/backtrace.debugger FAIL          
▶ 56/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/continue.debugger FAIL          
57/78 gjs:JS / Console                                 OK              0.36s   68 subtests passed
58/78 gjs:JS / Cairo                                   OK              0.54s   45 subtests passed
▶ 59/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/breakpoint.debugger FAIL          
▶ 60/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/detach.debugger FAIL          
▶ 61/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/lastvalues.debugger FAIL          
55/78 gjs:Debugger / backtrace command                 FAIL            0.32s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 MALLOC_PERTURB_=231 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/backtrace.debugger
 ✀  
stderr:

(gjs-console:1857): Gjs-WARNING **: 05:35:04.550: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


56/78 gjs:Debugger / continue command                  FAIL            0.31s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MALLOC_PERTURB_=194 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/continue.debugger
 ✀  
stderr:

(gjs-console:1897): Gjs-WARNING **: 05:35:04.559: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


62/78 gjs:dbus / Gtk4                                  OK              0.39s   33 subtests passed
▶ 63/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/step.debugger FAIL          
▶ 64/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/delete.debugger FAIL          
▶ 65/78 - /build/gjs-1.84.2/build/../installed-tests/debugger/down-up.debugger FAIL          
59/78 gjs:Debugger / breakpoint command                FAIL            0.32s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=187 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/breakpoint.debugger
 ✀  
stderr:

(gjs-console:1876): Gjs-WARNING **: 05:35:04.550: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


60/78 gjs:Debugger / detach command                    FAIL            0.31s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MALLOC_PERTURB_=183 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/detach.debugger
 ✀  
stderr:

(gjs-console:1930): Gjs-WARNING **: 05:35:04.571: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


61/78 gjs:Debugger / lastvalues command                FAIL            0.28s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 MALLOC_PERTURB_=1 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/lastvalues.debugger
 ✀  
stderr:

(gjs-console:2031): Gjs-WARNING **: 05:35:04.595: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


66/78 gjs:Debugger / sourcemap inlined module          OK              0.10s   1 subtests passed
67/78 gjs:Debugger / throw ignored                     OK              0.10s   1 subtests passed
63/78 gjs:Debugger / step command                      FAIL            0.26s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 MALLOC_PERTURB_=44 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/step.debugger
 ✀  
stderr:

(gjs-console:2159): Gjs-WARNING **: 05:35:04.628: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


64/78 gjs:Debugger / delete command                    FAIL            0.32s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 MALLOC_PERTURB_=218 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/delete.debugger
 ✀  
stderr:

(gjs-console:1912): Gjs-WARNING **: 05:35:04.566: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


65/78 gjs:Debugger / down-up command                   FAIL            0.31s   0/1 subtests passed
>>> ASAN_OPTIONS=intercept_tls_get_addr=0 MALLOC_PERTURB_=174 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GJS_USE_UNINSTALLED_FILES=1 GJS_PATH='' G_SLICE=always-malloc GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js ENABLE_GTK=yes LC_ALL=C.utf8 GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/ncnl0m9gr17ixp48hph09yailhi1vppa-glib-2.84.3/lib/girepository-1.0:/nix/store/36cr7iq1agn6pqbmyksm4iddfbwlicch-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/abhqlsydvx8cyfciqwcaa22w16i1prqp-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/85d02hpw5jralp3p3i9y59idyrpxh2gy-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/p51f6kybs7dvqb5m6msgm47i6ql5y39k-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/iy05w3i5m4w73kf87iza38bflgfp3did-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/4vm5f1p1b45pw6j6h6hmv9c77sxv1z19-pango-1.56.3/lib/girepository-1.0:/nix/store/jvj35x8985wv90hhzjc8myb2p78d10jk-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/jvjj4f8ksr395zk152g4nrhnwnakns5k-graphene-1.10.8/lib/girepository-1.0:/nix/store/80sk90kywk9fhv4nnsvqnwgac3aax37v-gtk4-4.18.6/lib/girepository-1.0:/nix/store/xvg57fcxssdwg9c1afikhrj9m54mv5xc-gobject-introspection-1.84.0/lib/girepository-1.0 NO_AT_BRIDGE=1 GJS_DEBUG_TOPICS='' G_FILENAME_ENCODING=latin1 G_DEBUG=fatal-warnings,fatal-criticals LD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GJS_DEBUG_OUTPUT=stderr DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp TOP_BUILDDIR=/build/gjs-1.84.2/build MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gjs-1.84.2/installed-tests/debugger-test.sh /build/gjs-1.84.2/build/../installed-tests/debugger/down-up.debugger
 ✀  
stderr:

(gjs-console:1948): Gjs-WARNING **: 05:35:04.578: Could not persist history to defined file /build/tmp.h68V9vGBTi/.cache/gjs_repl_history: No such file or directory
Trace/breakpoint trap (core dumped)


68/78 gjs:Debugger / sourcemap dynamic module          OK              0.13s   1 subtests passed
69/78 gjs:Debugger / sourcemap separate                OK              0.12s   1 subtests passed
70/78 gjs:Debugger / sourcemap inlined                 OK              0.12s   1 subtests passed
71/78 gjs:Debugger / sourcemap separate module         OK              0.13s   1 subtests passed
72/78 gjs:JS / Regress                                 OK              0.47s   335 subtests passed
73/78 gjs:JS / GIMarshalling                           OK              0.87s   731 subtests passed
74/78 gjs:JS / GObjectDestructionAccess                OK              1.82s   53 subtests passed
75/78 gjs:C / API tests                                OK              2.78s   74 subtests passed
76/78 gjs:C / Internal API tests                       OK              3.14s   119 subtests passed
77/78 gjs:JS / Timers                                  OK              2.92s   16 subtests passed
78/78 gjs:Scripts / CommandLine                        OK              5.41s   53 subtests passed

Summary of Failures:

33/78 gjs:Debugger / next command              FAIL            0.22s   0/1 subtests passed
34/78 gjs:Debugger / finish command            FAIL            0.24s   0/1 subtests passed
35/78 gjs:Debugger / frame command             FAIL            0.24s   0/1 subtests passed
36/78 gjs:Debugger / keys command              FAIL            0.24s   0/1 subtests passed
37/78 gjs:Debugger / print command             FAIL            0.22s   0/1 subtests passed
38/78 gjs:Debugger / quit command              FAIL            0.22s   0/1 subtests passed
39/78 gjs:Debugger / list command              FAIL            0.23s   0/1 subtests passed
40/78 gjs:Debugger / return command            FAIL            0.22s   0/1 subtests passed
41/78 gjs:Debugger / set command               FAIL            0.21s   0/1 subtests passed
55/78 gjs:Debugger / backtrace command         FAIL            0.32s   0/1 subtests passed
56/78 gjs:Debugger / continue command          FAIL            0.31s   0/1 subtests passed
59/78 gjs:Debugger / breakpoint command        FAIL            0.32s   0/1 subtests passed
60/78 gjs:Debugger / detach command            FAIL            0.31s   0/1 subtests passed
61/78 gjs:Debugger / lastvalues command        FAIL            0.28s   0/1 subtests passed
63/78 gjs:Debugger / step command              FAIL            0.26s   0/1 subtests passed
64/78 gjs:Debugger / delete command            FAIL            0.32s   0/1 subtests passed
65/78 gjs:Debugger / down-up command           FAIL            0.31s   0/1 subtests passed

Ok:                61  
Fail:              17  

Full log written to /build/gjs-1.84.2/build/meson-logs/testlog.txt
```
