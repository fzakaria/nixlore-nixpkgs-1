From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: usbguard
Date: Tue, 06 May 2025 18:21:10 +0000
Message-ID: <404704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404704
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`curl https://hydra.nixos.org/build/296505955/reproduce | bash`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/296505955

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/hmggrnbrkykd77rllzdpj544v9k7k99v-source
source root is source
Running phase: patchPhase
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
autoreconf: configure.ac: creating directory config
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'config'.
libtoolize: copying file 'config/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/3m2741qdz8rgbl2mkx8rciwgav3gc7b4-autoconf-2.72/bin/autoconf --force
configure.ac:136: warning: The macro 'AC_PROG_CC_C99' is obsolete.
configure.ac:136: You should run autoupdate.
./lib/autoconf/c.m4:1662: AC_PROG_CC_C99 is expanded from...
configure.ac:136: the top level
configure.ac:203: warning: $as_echo is obsolete; use AS_ECHO(["message"]) instead
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/ax_pthread.m4:88: AX_PTHREAD is expanded from...
configure.ac:203: the top level
autoreconf: running: /nix/store/3m2741qdz8rgbl2mkx8rciwgav3gc7b4-autoconf-2.72/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:51: installing 'config/compile'
configure.ac:139: installing 'config/config.guess'
configure.ac:139: installing 'config/config.sub'
configure.ac:10: installing 'config/install-sh'
configure.ac:10: installing 'config/missing'
Makefile.am: installing 'config/depcomp'
parallel-tests: installing 'config/test-driver'
autoreconf: 'config/install-sh' is updated
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
Running phase: configurePhase
fixing libtool script ./config/ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/7szz7mdccsh4q3v4dxn5j7fabvd86p4p-usbguard-1.1.3 --with-bundled-catch --with-bundled-pegtl --with-dbus --with-crypto-library=sodium --with-polkit
checking for a BSD-compatible install... /nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking how to create a pax tar archive... gnutar
checking whether make supports nested variables... (cached) yes
checking whether make supports the include directive... yes (GNU style)
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
checking whether C compiler accepts -Wno-implicit-fallthrough... yes
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking for g++ option to enable C++11 features... none needed
checking dependency style of g++... none
checking whether make sets $(MAKE)... (cached) yes
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/1h8gf327cgid0jgjygrj31amp63mn7a7-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/2wni3gbcf6fqwlfb2h9sv7jvqlpf1ylq-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/2wni3gbcf6fqwlfb2h9sv7jvqlpf1ylq-gnugrep-3.11/bin/grep -E
checking for fgrep... /nix/store/2wni3gbcf6fqwlfb2h9sv7jvqlpf1ylq-gnugrep-3.11/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for file... file
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ranlib... ranlib
checking for archiver @FILE support... @
checking for strip... strip
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/dd
checking how to truncate binary pipes... /nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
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
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... g++ -E
checking for ld used by g++... ld -m elf_x86_64
checking if the linker (ld -m elf_x86_64) is GNU ld... yes
checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
checking for g++ option to produce PIC... -fPIC -DPIC
checking if g++ PIC flag -fPIC -DPIC works... yes
checking if g++ static flag -static works... no
checking if g++ supports -c -o file.o... yes
checking if g++ supports -c -o file.o... (cached) yes
checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for __atomic_add_fetch_8 in -latomic... yes
checking for basename function... GNU
checking for strerror_r function... GNU
checking how to run the C preprocessor... gcc -E
checking for egrep -e... (cached) /nix/store/2wni3gbcf6fqwlfb2h9sv7jvqlpf1ylq-gnugrep-3.11/bin/grep -E
checking whether gcc is Clang... no
checking whether pthreads work with -pthread... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking whether more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking for NETLINK_KOBJECT_UEVENT definition... yes
checking pkg-config is at least version 0.9.0... yes
checking for libqb >= 0.16.0... yes
checking for libsodium >= 0.4.5... yes
checking for libcrypto >= 1.0.0... no
checking for libgcrypt-config... no
checking for LIBGCRYPT - version >= 1.5.0... no
checking for gcc options needed to detect all undeclared functions... none needed
checking for audit >= 2.7.7... yes
checking whether audit_encode_nv_string is declared... yes
checking for libseccomp >= 2.0.0... yes
checking for libcap-ng >= 0.7.0... yes
checking for umockdev-1.0 >= 0.8.0... no
configure: umockdev development files not found! umockdev device manager won't be available
checking for protobuf >= 2.5.0... yes
checking for protoc... protoc
configure: Using bundled Catch library
checking whether we need to link to -lstdc++fs for PEGTL explicitly... no
configure: Using bundled PEGTL library
checking for tao/pegtl.hpp... yes
checking for dbus-1 gio-2.0 >= 2.46 polkit-gobject-1... yes
checking for xmllint... xmllint
checking for xsltproc... xsltproc
checking for gdbus-codegen... gdbus-codegen
checking for polkit-gobject-1... yes
checking for a2x... a2x
checking for aspell... no
configure: WARNING: Unable to find the Aspell spell checker. The test suite will skip spell checking of documentation related files.
checking for size_t... yes
checking for working alloca.h... yes
checking for alloca... yes
checking for arpa/inet.h... yes
checking for fcntl.h... yes
checking for inttypes.h... (cached) yes
checking for limits.hi... no
checking for locale.h... yes
checking for netdb.h... yes
checking for stdint.h... (cached) yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for sys/time.h... yes
checking for syslog.h... yes
checking for unistd.h... (cached) yes
checking for wchar.h... yes
checking for ext/stdio_filebuf.h... yes
checking for _Bool... no
checking for stdbool.h that conforms to C99 or later... yes
checking for inline... inline
checking for int16_t... yes
checking for int32_t... yes
checking for int64_t... yes
checking for int8_t... yes
checking for pid_t... yes
checking for size_t... (cached) yes
checking for ssize_t... yes
checking for uid_t... yes
checking for gid_t... yes
checking for uint16_t... yes
checking for uint32_t... yes
checking for uint64_t... yes
checking for uint8_t... yes
checking for vfork.h... no
checking for fork... yes
checking for vfork... yes
checking for working fork... yes
checking for working vfork... (cached) yes
checking whether lstat correctly handles trailing slash... yes
checking for GNU libc compatible malloc... yes
checking for GNU libc compatible realloc... yes
checking for dup2... yes
checking for gettimeofday... yes
checking for localtime_r... yes
checking for memset... yes
checking for mkdir... yes
checking for regcomp... yes
checking for setlocale... yes
checking for strerror... yes
checking for strstr... yes
checking for bash-completion >= 2.0... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating libusbguard.pc
config.status: creating src/Tests/Fuzzers/Makefile
config.status: creating src/Tests/Makefile
config.status: creating src/build-config.h.in
config.status: executing depfiles commands
config.status: executing libtool commands

    Build Configuration Summary    
===================================

 Run full test suite: no

## Libraries

      libqb: system-wide; -pthread -I/nix/store/frnb10gagdsa6g3py70rnrp4jzvidk7a-libqb-2.0.8/include -L/nix/store/frnb10gagdsa6g3py70rnrp4jzvidk7a-libqb-2.0.8/lib -lqb
     crypto: system-wide; -I/nix/store/cvp8kkqm17hr2jkbhdgmnh9ccsaw0a8r-libsodium-1.0.20-dev/include -L/nix/store/acia13s3psa6hyl0n3an25syz55qwwjp-libsodium-1.0.20/lib -lsodium
   libaudit: system-wide; -L/nix/store/dgcrhqkh3a9d4dnkyvrdnn89zl9bcqys-audit-4.0.3-lib/lib -laudit
    libldap: None; building without LDAP support
 libseccomp: system-wide; -L/nix/store/n57pk92cs22w8q47rnfy72kppc8m6f4a-libseccomp-2.6.0-lib/lib -lseccomp
  libcap-ng: system-wide; -L/nix/store/36qfxj7vrci9kfw69bvdpj2l8pz7jvyr-libcap-ng-0.8.5/lib -lcap-ng
   protobuf: system-wide; -DPROTOBUF_USE_DLLS -DNOMINMAX -I/nix/store/83m068npfi97jclcql4b0xy1220c4lh4-protobuf-30.2/include -I/nix/store/065kqc15942zsbjzlnfci0n71wrjlqh8-abseil-cpp-20250127.1/include -L/nix/store/83m068npfi97jclcql4b0xy1220c4lh4-protobuf-30.2/lib -L/nix/store/065kqc15942zsbjzlnfci0n71wrjlqh8-abseil-cpp-20250127.1/lib -lprotobuf -labsl_log_internal_check_op -labsl_die_if_null -labsl_log_internal_conditions -labsl_log_internal_message -labsl_examine_stack -labsl_log_internal_format -labsl_log_internal_nullguard -labsl_log_internal_structured_proto -labsl_log_internal_proto -labsl_log_internal_log_sink_set -labsl_log_sink -labsl_log_entry -labsl_flags_internal -labsl_flags_marshalling -labsl_flags_reflection -labsl_flags_private_handle_accessor -labsl_flags_commandlineflag -labsl_flags_commandlineflag_internal -labsl_flags_config -labsl_flags_program_name -labsl_log_initialize -labsl_log_internal_globals -labsl_log_globals -labsl_vlog_config_internal -labsl_log_internal_fnmatch -labsl_raw_hash_set -labsl_hash -labsl_city -labsl_low_level_hash -labsl_hashtablez_sampler -labsl_random_distributions -labsl_random_seed_sequences -labsl_random_internal_pool_urbg -labsl_random_internal_randen -labsl_random_internal_randen_hwaes -labsl_random_internal_randen_hwaes_impl -labsl_random_internal_randen_slow -labsl_random_internal_platform -labsl_random_internal_seed_material -labsl_random_seed_gen_exception -labsl_statusor -labsl_status -labsl_cord -labsl_cordz_info -labsl_cord_internal -labsl_cordz_functions -labsl_exponential_biased -labsl_cordz_handle -labsl_crc_cord_state -labsl_crc32c -labsl_crc_internal -labsl_crc_cpu_detect -labsl_leak_check -labsl_bad_optional_access -labsl_strerror -labsl_str_format_internal -labsl_synchronization -labsl_graphcycles_internal -labsl_kernel_timeout_internal -labsl_stacktrace -labsl_symbolize -labsl_debugging_internal -labsl_demangle_internal -labsl_demangle_rust -labsl_decode_rust_punycode -labsl_utf8_for_code_point -labsl_malloc_internal -labsl_tracing_internal -labsl_time -labsl_civil_time -labsl_time_zone -labsl_bad_variant_access -lutf8_validity -lutf8_range -labsl_strings -labsl_strings_internal -labsl_string_view -labsl_base -lrt -labsl_spinlock_wait -labsl_int128 -labsl_throw_delegate -labsl_raw_logging_internal -labsl_log_severity
      Catch: bundled; -I$(top_srcdir)/src/ThirdParty/Catch/single_include/catch2 
      PEGTL: bundled; -I$(top_srcdir)/src/ThirdParty/PEGTL/include 
      GDBus: system-wide; -I/nix/store/a9szq2a2218y6sja36517blgik5mhs3a-dbus-1.14.10-dev/include/dbus-1.0 -I/nix/store/ajb0irf6rhmhbwyzw68vhlk3rqb96am1-dbus-1.14.10-lib/lib/dbus-1.0/include -I/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/include/gio-unix-2.0 -I/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/include -I/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/ysm6ybv02ms2v6lzsx7fnqi2cy937l9x-glib-2.82.5/lib/glib-2.0/include -I/nix/store/gh4m2vj1prq70hn0k7spx87lra680qj3-polkit-126-dev/include/polkit-1 -L/nix/store/ajb0irf6rhmhbwyzw68vhlk3rqb96am1-dbus-1.14.10-lib/lib -L/nix/store/ysm6ybv02ms2v6lzsx7fnqi2cy937l9x-glib-2.82.5/lib -L/nix/store/lig9lzxxwf9nggkl36d5df7jjarq4vyw-polkit-126/lib -ldbus-1 -lpolkit-gobject-1 -lgio-2.0 -lgobject-2.0 -lglib-2.0
   umockdev: not found

## Directories

 D-Bus System Services: ${datadir}/dbus-1/system-services
       D-Bus Busconfig: ${datadir}/dbus-1/system.d
    PolicyKit Policies: ${prefix}/share/polkit-1/actions
      systemd unit dir: -
   Bash completion dir: ${datarootdir}/bash-completion/completions

## Compilation Flags

Debug Build: no
       DEFS: -DHAVE_CONFIG_H
   CXXFLAGS: -std=c++17   -fvisibility=hidden  -pedantic -Wno-unknown-pragmas -Wall -Wextra -Wformat=2 -Wredundant-decls -Wcast-align -Wmissing-declarations -Wmissing-include-dirs -Wmissing-format-attribute -Wswitch-enum -Wswitch-default -Winvalid-pch -Wformat-nonliteral -Wno-deprecated-register -Wno-missing-field-initializers -Wno-implicit-fallthrough 
     CFLAGS: -std=c99   -fvisibility=hidden  -pedantic -Wno-unknown-pragmas -Wall -Wextra -Wformat=2 -Wredundant-decls -Wcast-align -Wmissing-declarations -Wmissing-include-dirs -Wmissing-format-attribute -Wswitch-enum -Wswitch-default -Winvalid-pch -Wformat-nonliteral -Wno-deprecated-register -Wno-missing-field-initializers -Wno-implicit-fallthrough 
   CPPFLAGS: -DHAVE_BUILD_CONFIG_H 
    LDFLAGS: 
 ASAN_FLAGS: 
 TSAN_FLAGS: 

Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash
Makefile:3540: warning: overriding recipe for target 'check'
Makefile:3041: warning: ignoring old recipe for target 'check'
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p $(dirname doc/man/usbguard.1.roff)
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p $(dirname doc/man/usbguard-dbus.8.roff)
a2x -v -f manpage doc/man/usbguard.1.adoc -D ./$(dirname doc/man/usbguard.1.roff)
a2x -v -f manpage doc/man/usbguard-dbus.8.adoc -D ./$(dirname doc/man/usbguard-dbus.8.roff)
a2x: args: ['-v', '-f', 'manpage', 'doc/man/usbguard.1.adoc', '-D', './doc/man']
a2x: resource files: []
a2x: resource directories: ['/nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/stylesheets']
a2x: executing: asciidoc [('--doctype', 'manpage'), ('--verbose',), ('--backend', 'docbook'), ('-a', 'a2x-format=manpage'), ('--out-file', '/build/source/doc/man/usbguard.1.xml')]
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/asciidoc.conf
a2x: args: ['-v', '-f', 'manpage', 'doc/man/usbguard-dbus.8.adoc', '-D', './doc/man']
a2x: resource files: []
a2x: resource directories: ['/nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/stylesheets']
a2x: executing: asciidoc [('--doctype', 'manpage'), ('--verbose',), ('--backend', 'docbook'), ('-a', 'a2x-format=manpage'), ('--out-file', '/build/source/doc/man/usbguard-dbus.8.xml')]
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/asciidoc.conf
asciidoc: reading: /build/source/doc/man/usbguard.1.adoc
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/docbook45.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/music/music-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/source/source-highlight-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/graphviz/graphviz-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/latex/latex-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/code/code-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/lang-en.conf
asciidoc: reading: /build/source/doc/man/usbguard-dbus.8.adoc
asciidoc: writing: /build/source/doc/man/usbguard.1.xml
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/docbook45.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/music/music-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/source/source-highlight-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/graphviz/graphviz-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/latex/latex-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/code/code-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/lang-en.conf
asciidoc: writing: /build/source/doc/man/usbguard-dbus.8.xml
asciidoc: include: /build/source/doc/man/footer.adoc
asciidoc: usbguard-dbus.8.adoc: line 33: reading: /build/source/doc/man/footer.adoc
a2x: executing: "/nix/store/1h5xbh2b3f8m7863y3vkkjnpfzjhsi1z-libxml2-2.13.8-bin/bin/xmllint" --nonet --noout --valid "/build/source/doc/man/usbguard-dbus.8.xml"


a2x: chdir /build/source/doc/man
a2x: executing: "/nix/store/1gkvbdlr6b2iik1fd3ncyb83n73n8xjj-libxslt-1.1.43-bin/bin/xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/docbook-xsl/manpage.xsl" "/build/source/doc/man/usbguard-dbus.8.xml"
asciidoc: include: /build/source/doc/man/example-initial-policy.adoc
asciidoc: usbguard.1.adoc: line 311: reading: /build/source/doc/man/example-initial-policy.adoc
asciidoc: include: /build/source/doc/man/example-allow-device.adoc
asciidoc: usbguard.1.adoc: line 315: reading: /build/source/doc/man/example-allow-device.adoc
asciidoc: include: /build/source/doc/man/footer.adoc
asciidoc: usbguard.1.adoc: line 324: reading: /build/source/doc/man/footer.adoc
a2x: executing: "/nix/store/1h5xbh2b3f8m7863y3vkkjnpfzjhsi1z-libxml2-2.13.8-bin/bin/xmllint" --nonet --noout --valid "/build/source/doc/man/usbguard.1.xml"


a2x: chdir /build/source/doc/man
a2x: executing: "/nix/store/1gkvbdlr6b2iik1fd3ncyb83n73n8xjj-libxslt-1.1.43-bin/bin/xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/docbook-xsl/manpage.xsl" "/build/source/doc/man/usbguard.1.xml"

Note: Writing usbguard-dbus.8

a2x: chdir /build/source
a2x: deleting /build/source/doc/man/usbguard-dbus.8.xml
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/install -c -m 644 ./doc/man/usbguard-dbus.8 ./doc/man/usbguard-dbus.8.roff
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p $(dirname doc/man/usbguard-daemon.8.roff)
a2x -v -f manpage doc/man/usbguard-daemon.8.adoc -D ./$(dirname doc/man/usbguard-daemon.8.roff)

Note: Writing usbguard.1

a2x: chdir /build/source
a2x: deleting /build/source/doc/man/usbguard.1.xml
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/install -c -m 644 ./doc/man/usbguard.1 ./doc/man/usbguard.1.roff
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p $(dirname doc/man/usbguard-daemon.conf.5.roff)
a2x -v -f manpage doc/man/usbguard-daemon.conf.5.adoc -D ./$(dirname doc/man/usbguard-daemon.conf.5.roff)
a2x: args: ['-v', '-f', 'manpage', 'doc/man/usbguard-daemon.8.adoc', '-D', './doc/man']
a2x: resource files: []
a2x: resource directories: ['/nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/stylesheets']
a2x: executing: asciidoc [('--doctype', 'manpage'), ('--verbose',), ('--backend', 'docbook'), ('-a', 'a2x-format=manpage'), ('--out-file', '/build/source/doc/man/usbguard-daemon.8.xml')]
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/asciidoc.conf
asciidoc: reading: /build/source/doc/man/usbguard-daemon.8.adoc
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/docbook45.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/music/music-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/source/source-highlight-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/graphviz/graphviz-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/latex/latex-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/code/code-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/lang-en.conf
asciidoc: writing: /build/source/doc/man/usbguard-daemon.8.xml
a2x: args: ['-v', '-f', 'manpage', 'doc/man/usbguard-daemon.conf.5.adoc', '-D', './doc/man']
a2x: resource files: []
a2x: resource directories: ['/nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/stylesheets']
a2x: executing: asciidoc [('--doctype', 'manpage'), ('--verbose',), ('--backend', 'docbook'), ('-a', 'a2x-format=manpage'), ('--out-file', '/build/source/doc/man/usbguard-daemon.conf.5.xml')]
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/asciidoc.conf
asciidoc: include: /build/source/doc/man/footer.adoc
asciidoc: usbguard-daemon.8.adoc: line 73: reading: /build/source/doc/man/footer.adoc
a2x: executing: "/nix/store/1h5xbh2b3f8m7863y3vkkjnpfzjhsi1z-libxml2-2.13.8-bin/bin/xmllint" --nonet --noout --valid "/build/source/doc/man/usbguard-daemon.8.xml"
asciidoc: reading: /build/source/doc/man/usbguard-daemon.conf.5.adoc
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/docbook45.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/music/music-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/source/source-highlight-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/graphviz/graphviz-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/latex/latex-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/code/code-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/lang-en.conf
asciidoc: writing: /build/source/doc/man/usbguard-daemon.conf.5.xml


a2x: chdir /build/source/doc/man
a2x: executing: "/nix/store/1gkvbdlr6b2iik1fd3ncyb83n73n8xjj-libxslt-1.1.43-bin/bin/xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/docbook-xsl/manpage.xsl" "/build/source/doc/man/usbguard-daemon.8.xml"
asciidoc: include: /build/source/doc/man/footer.adoc
asciidoc: usbguard-daemon.conf.5.adoc: line 202: reading: /build/source/doc/man/footer.adoc
a2x: executing: "/nix/store/1h5xbh2b3f8m7863y3vkkjnpfzjhsi1z-libxml2-2.13.8-bin/bin/xmllint" --nonet --noout --valid "/build/source/doc/man/usbguard-daemon.conf.5.xml"


a2x: chdir /build/source/doc/man
a2x: executing: "/nix/store/1gkvbdlr6b2iik1fd3ncyb83n73n8xjj-libxslt-1.1.43-bin/bin/xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/docbook-xsl/manpage.xsl" "/build/source/doc/man/usbguard-daemon.conf.5.xml"

Note: Writing usbguard-daemon.8

a2x: chdir /build/source
a2x: deleting /build/source/doc/man/usbguard-daemon.8.xml
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/install -c -m 644 ./doc/man/usbguard-daemon.8 ./doc/man/usbguard-daemon.8.roff
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p $(dirname doc/man/usbguard-ldap.conf.5.roff)
a2x -v -f manpage doc/man/usbguard-ldap.conf.5.adoc -D ./$(dirname doc/man/usbguard-ldap.conf.5.roff)
a2x: args: ['-v', '-f', 'manpage', 'doc/man/usbguard-ldap.conf.5.adoc', '-D', './doc/man']
a2x: resource files: []
a2x: resource directories: ['/nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/stylesheets']
a2x: executing: asciidoc [('--doctype', 'manpage'), ('--verbose',), ('--backend', 'docbook'), ('-a', 'a2x-format=manpage'), ('--out-file', '/build/source/doc/man/usbguard-ldap.conf.5.xml')]
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/asciidoc.conf
asciidoc: reading: /build/source/doc/man/usbguard-ldap.conf.5.adoc
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/docbook45.conf

Note: Writing usbguard-daemon.conf.5

a2x: chdir /build/source
a2x: deleting /build/source/doc/man/usbguard-daemon.conf.5.xml
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/music/music-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/source/source-highlight-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/graphviz/graphviz-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/latex/latex-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/code/code-filter.conf
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/install -c -m 644 ./doc/man/usbguard-daemon.conf.5 ./doc/man/usbguard-daemon.conf.5.roff
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/lang-en.conf
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p $(dirname doc/man/usbguard-rules.conf.5.roff)
asciidoc: writing: /build/source/doc/man/usbguard-ldap.conf.5.xml
a2x -v -f manpage doc/man/usbguard-rules.conf.5.adoc -D ./$(dirname doc/man/usbguard-rules.conf.5.roff)
asciidoc: include: /build/source/doc/man/footer.adoc
asciidoc: usbguard-ldap.conf.5.adoc: line 68: reading: /build/source/doc/man/footer.adoc
a2x: executing: "/nix/store/1h5xbh2b3f8m7863y3vkkjnpfzjhsi1z-libxml2-2.13.8-bin/bin/xmllint" --nonet --noout --valid "/build/source/doc/man/usbguard-ldap.conf.5.xml"


a2x: chdir /build/source/doc/man
a2x: executing: "/nix/store/1gkvbdlr6b2iik1fd3ncyb83n73n8xjj-libxslt-1.1.43-bin/bin/xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/docbook-xsl/manpage.xsl" "/build/source/doc/man/usbguard-ldap.conf.5.xml"
a2x: args: ['-v', '-f', 'manpage', 'doc/man/usbguard-rules.conf.5.adoc', '-D', './doc/man']
a2x: resource files: []
a2x: resource directories: ['/nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/stylesheets']
a2x: executing: asciidoc [('--doctype', 'manpage'), ('--verbose',), ('--backend', 'docbook'), ('-a', 'a2x-format=manpage'), ('--out-file', '/build/source/doc/man/usbguard-rules.conf.5.xml')]
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/asciidoc.conf
asciidoc: reading: /build/source/doc/man/usbguard-rules.conf.5.adoc
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/docbook45.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/music/music-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/source/source-highlight-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/graphviz/graphviz-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/latex/latex-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/filters/code/code-filter.conf
asciidoc: reading: /nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/lang-en.conf
asciidoc: writing: /build/source/doc/man/usbguard-rules.conf.5.xml

Note: Writing usbguard-ldap.conf.5

a2x: chdir /build/source
a2x: deleting /build/source/doc/man/usbguard-ldap.conf.5.xml
asciidoc: include: /build/source/doc/man/example-initial-policy.adoc
asciidoc: usbguard-rules.conf.5.adoc: line 261: reading: /build/source/doc/man/example-initial-policy.adoc
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/install -c -m 644 ./doc/man/usbguard-ldap.conf.5 ./doc/man/usbguard-ldap.conf.5.roff
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p ./src/Library/IPC
protoc --cpp_out=./src/Library/IPC --proto_path=./src/Library/IPC "src/Library/IPC/Message.proto"
asciidoc: include: /build/source/doc/man/footer.adoc
asciidoc: usbguard-rules.conf.5.adoc: line 331: reading: /build/source/doc/man/footer.adoc
a2x: executing: "/nix/store/1h5xbh2b3f8m7863y3vkkjnpfzjhsi1z-libxml2-2.13.8-bin/bin/xmllint" --nonet --noout --valid "/build/source/doc/man/usbguard-rules.conf.5.xml"
sed -i -e '1i#ifndef __clang_analyzer__' -e '$a#endif' "src/Library/IPC/Message.pb.cc"
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p ./src/Library/IPC
protoc --cpp_out=./src/Library/IPC --proto_path=./src/Library/IPC "src/Library/IPC/Rule.proto"
sed -i -e '1i#ifndef __clang_analyzer__' -e '$a#endif' "src/Library/IPC/Rule.pb.cc"


a2x: chdir /build/source/doc/man
a2x: executing: "/nix/store/1gkvbdlr6b2iik1fd3ncyb83n73n8xjj-libxslt-1.1.43-bin/bin/xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/595vjg3hd7j9dgbnyva8q5yi595p2nz8-asciidoc-10.2.1/lib/python3.12/site-packages/asciidoc/resources/docbook-xsl/manpage.xsl" "/build/source/doc/man/usbguard-rules.conf.5.xml"
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p ./src/Library/IPC
protoc --cpp_out=./src/Library/IPC --proto_path=./src/Library/IPC "src/Library/IPC/Devices.proto"
sed -i -e '1i#ifndef __clang_analyzer__' -e '$a#endif' "src/Library/IPC/Devices.pb.cc"
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p ./src/Library/IPC
protoc --cpp_out=./src/Library/IPC --proto_path=./src/Library/IPC "src/Library/IPC/Exception.proto"
sed -i -e '1i#ifndef __clang_analyzer__' -e '$a#endif' "src/Library/IPC/Exception.pb.cc"
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p ./src/Library/IPC
protoc --cpp_out=./src/Library/IPC --proto_path=./src/Library/IPC "src/Library/IPC/Policy.proto"
sed -i -e '1i#ifndef __clang_analyzer__' -e '$a#endif' "src/Library/IPC/Policy.pb.cc"
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/mkdir -p ./src/Library/IPC
protoc --cpp_out=./src/Library/IPC --proto_path=./src/Library/IPC "src/Library/IPC/Parameter.proto"

Note: Writing usbguard-rules.conf.5

a2x: chdir /build/source
a2x: deleting /build/source/doc/man/usbguard-rules.conf.5.xml
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/install -c -m 644 ./doc/man/usbguard-rules.conf.5 ./doc/man/usbguard-rules.conf.5.roff
sed -i -e '1i#ifndef __clang_analyzer__' -e '$a#endif' "src/Library/IPC/Parameter.pb.cc"
XMLLINT_INDENT="" xmllint --noblanks --format "src/DBus/DBusInterface.xml" |\
  sed -n -e '/<!--/,/-->/ d; s|\"|\\"|g; s|.*|"&"|; p' > "./src/DBus/DBusInterface.xml.cstr"
sed -e "s|%{sbindir}%|/nix/store/7szz7mdccsh4q3v4dxn5j7fabvd86p4p-usbguard-1.1.3/sbin|" "src/DBus/org.usbguard1.service.in" > "./src/DBus/org.usbguard1.service"
sed -e "s|%{sbindir}%|/nix/store/7szz7mdccsh4q3v4dxn5j7fabvd86p4p-usbguard-1.1.3/sbin|" "src/DBus/usbguard-dbus.service.in" > "./src/DBus/usbguard-dbus.service"
/nix/store/1h8gf327cgid0jgjygrj31amp63mn7a7-gnused-4.9/bin/sed \
  -e "s|[$]{localstatedir}|/nix/store/7szz7mdccsh4q3v4dxn5j7fabvd86p4p-usbguard-1.1.3/var|g" \
  -e "s|[$]{exec_prefix}|/nix/store/7szz7mdccsh4q3v4dxn5j7fabvd86p4p-usbguard-1.1.3|g" \
  -e "s|[$]{datarootdir}|/nix/store/7szz7mdccsh4q3v4dxn5j7fabvd86p4p-usbguard-1.1.3/share|g" \
  -e "s|[$]{datadir}|/nix/store/7szz7mdccsh4q3v4dxn5j7fabvd86p4p-usbguard-1.1.3/share/usbguard|g" \
  -e "s|[$]{sysconfdir}|/nix/store/7szz7mdccsh4q3v4dxn5j7fabvd86p4p-usbguard-1.1.3/etc|g" \
  -e "s|[$]{prefix}|/nix/store/7szz7mdccsh4q3v4dxn5j7fabvd86p4p-usbguard-1.1.3|g" \
  -e "s|[$]{PACKAGE_TARNAME}|usbguard|g" \
  src/build-config.h.in > src/build-config.h || rm -f src/build-config.h
make  all-recursive
make[1]: Entering directory '/build/source'
Makefile:3540: warning: overriding recipe for target 'check'
Makefile:3041: warning: ignoring old recipe for target 'check'
Making all in src/Tests/
make[2]: Entering directory '/build/source/src/Tests'
Making all in Fuzzers
make[3]: Entering directory '/build/source/src/Tests/Fuzzers'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/source/src/Tests/Fuzzers'
make[3]: Entering directory '/build/source/src/Tests'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/source/src/Tests'
make[2]: Leaving directory '/build/source/src/Tests'
make[2]: Entering directory '/build/source'
Makefile:3540: warning: overriding recipe for target 'check'
Makefile:3041: warning: ignoring old recipe for target 'check'
  CXX      src/CLI/usbguard_rule_parser-usbguard-rule-parser.o
  CXX      src/Common/usbguard_daemon-Utility.o
  CXX      src/Daemon/usbguard_daemon-FileAuditBackend.o
  CXX      src/Daemon/usbguard_daemon-LinuxAuditBackend.o
  CXX      src/CLI/usbguard-usbguard.o
src/Daemon/LinuxAuditBackend.cpp: In member function 'virtual void usbguard::LinuxAuditBackend::write(const usbguard::AuditEvent&)':
src/Daemon/LinuxAuditBackend.cpp:317:27: warning: ignoring return value of 'int audit_log_user_message(int, int, const char*, const char*, const char*, const char*, int)' declared with attribute 'warn_unused_result' []
  317 |     audit_log_user_message(_audit_fd, AUDIT_USER_DEVICE, message.c_str(),
      |     ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  318 |       /*hostname=*/nullptr, /*addr=*/nullptr, /*tty=*/nullptr, result);
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  CXX      src/CLI/usbguard-usbguard-list-devices.o
At global scope:
cc1plus: note: unrecognized command-line option '-Wno-deprecated-register' may have been intended to silence earlier diagnostics
  CXX      src/CLI/usbguard-usbguard-allow-device.o
  CXX      src/CLI/usbguard-usbguard-block-device.o
  CXX      src/CLI/usbguard-usbguard-reject-device.o
  CXX      src/CLI/usbguard-usbguard-apply-device-policy.o
  CXX      src/CLI/usbguard-usbguard-list-rules.o
  CXX      src/CLI/usbguard-usbguard-append-rule.o
  CXX      src/CLI/usbguard-usbguard-remove-rule.o
  CXX      src/CLI/usbguard-usbguard-generate-policy.o
  CXX      src/CLI/usbguard-usbguard-watch.o
  CXX      src/CLI/usbguard-IPCSignalWatcher.o
  CXX      src/CLI/usbguard-PolicyGenerator.o
  CXX      src/CLI/usbguard-usbguard-read-descriptor.o
  CXX      src/CLI/usbguard-usbguard-set-parameter.o
  CXX      src/CLI/usbguard-usbguard-get-parameter.o
  CXX      src/CLI/usbguard-usbguard-add-user.o
  CXX      src/CLI/usbguard-usbguard-remove-user.o
  CXX      src/CLI/usbguard-usbguard-print-version.o
  CXX      src/Common/libusbguard_la-Utility.lo
  CXX      src/Common/libusbguard_la-LDAPUtil.lo
  CXX      src/Library/libusbguard_la-AllowedMatchesCondition.lo
  CXX      src/Library/libusbguard_la-Base64.lo
  CXX      src/Library/libusbguard_la-ConfigFilePrivate.lo
  CXX      src/Library/libusbguard_la-DeviceBase.lo
  CXX      src/Library/libusbguard_la-DeviceManagerBase.lo
  CXX      src/Library/libusbguard_la-DeviceManagerPrivate.lo
  CXX      src/Library/libusbguard_la-DevicePrivate.lo
  CXX      src/Library/libusbguard_la-FixedStateCondition.lo
  CXX      src/Library/libusbguard_la-Hash.lo
  CXX      src/Library/libusbguard_la-IPCClientPrivate.lo
  CXX      src/Library/libusbguard_la-IPCPrivate.lo
src/Library/IPCClientPrivate.cpp: In member function 'usbguard::IPC::MessagePointer usbguard::IPCClientPrivate::qbIPCSendRecvMessage(usbguard::IPC::MessageType&)':
src/Library/IPCClientPrivate.cpp:228:86: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
  228 |     hdr.id = QB_IPC_MSG_USER_START + IPC::messageTypeNameToNumber(message.GetTypeName());
      |                                                                   ~~~~~~~~~~~~~~~~~~~^~
In file included from src/Library/IPCClientPrivate.hpp:24,
                 from src/Library/IPCClientPrivate.cpp:24:
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::getParameter; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:77:39:   required from here
   77 |     registerHandler<IPC::getParameter>(&IPCClientPrivate::handleMethodResponse);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::setParameter; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:78:39:   required from here
   78 |     registerHandler<IPC::setParameter>(&IPCClientPrivate::handleMethodResponse);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::listRules; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:79:36:   required from here
   79 |     registerHandler<IPC::listRules>(&IPCClientPrivate::handleMethodResponse);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::appendRule; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:80:37:   required from here
   80 |     registerHandler<IPC::appendRule>(&IPCClientPrivate::handleMethodResponse);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::removeRule; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:81:37:   required from here
   81 |     registerHandler<IPC::removeRule>(&IPCClientPrivate::handleMethodResponse);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::applyDevicePolicy; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:82:44:   required from here
   82 |     registerHandler<IPC::applyDevicePolicy>(&IPCClientPrivate::handleMethodResponse);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::listDevices; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:83:38:   required from here
   83 |     registerHandler<IPC::listDevices>(&IPCClientPrivate::handleMethodResponse);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::checkIPCPermissions; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:84:46:   required from here
   84 |     registerHandler<IPC::checkIPCPermissions>(&IPCClientPrivate::handleMethodResponse);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::Exception; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:85:36:   required from here
   85 |     registerHandler<IPC::Exception>(&IPCClientPrivate::handleException);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::DevicePresenceChangedSignal; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:86:54:   required from here
   86 |     registerHandler<IPC::DevicePresenceChangedSignal>(&IPCClientPrivate::handleDevicePresenceChangedSignal);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::DevicePolicyChangedSignal; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:87:52:   required from here
   87 |     registerHandler<IPC::DevicePolicyChangedSignal>(&IPCClientPrivate::handleDevicePolicyChangedSignal);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::DevicePolicyAppliedSignal; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:88:52:   required from here
   88 |     registerHandler<IPC::DevicePolicyAppliedSignal>(&IPCClientPrivate::handleDevicePolicyAppliedSignal);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
src/Library/IPCClientPrivate.hpp: In instantiation of 'void usbguard::IPCClientPrivate::registerHandler(usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType) [with T = usbguard::IPC::PropertyParameterChangedSignal; usbguard::IPC::MessageHandler<usbguard::IPCClientPrivate>::HandlerType = void (usbguard::IPCClientPrivate::*)(std::unique_ptr<google::protobuf::Message>&, std::unique_ptr<google::protobuf::Message>&)]':
src/Library/IPCClientPrivate.cpp:89:57:   required from here
   89 |     registerHandler<IPC::PropertyParameterChangedSignal>(&IPCClientPrivate::handlePropertyParameterChangedSignal);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/Library/IPCClientPrivate.hpp:87:98: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::GetTypeNameReturnType' {aka 'std::basic_string_view<char>'}
   87 |       const uint32_t type_number = IPC::messageTypeNameToNumber(T::default_instance().GetTypeName());
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
src/Library/IPCPrivate.hpp:35:57: note: in passing argument 1 of 'uint32_t usbguard::IPC::messageTypeNameToNumber(const std::string&)'
   35 |     uint32_t messageTypeNameToNumber(const std::string& name);
      |                                      ~~~~~~~~~~~~~~~~~~~^~~~
At global scope:
cc1plus: note: unrecognized command-line option '-Wno-deprecated-register' may have been intended to silence earlier diagnostics
make[2]: *** [Makefile:1784: src/Library/libusbguard_la-IPCClientPrivate.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:2744: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:1059: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4, NixOS, 25.05 (Warbler), 25.05.20250503.7a2622e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250503-ca8d738
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ersei/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ersei/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ersei/etc/xdg/nix/nix.conf:/home/ersei/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ersei/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ersei/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xfrfaca7xhxjyx13q8bmd5jpiiis1kna-lix-2.93.0-dev-pre20250503-ca8d738/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/n5xdr9b74ni7iiqgbcv636a6d4ywfhbn-source`

### Notify maintainers

@tnias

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404704
