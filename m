From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libirecovery
Date: Fri, 04 Jul 2025 15:09:41 +0000
Message-ID: <422441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422441
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Add idevicerestore, libirecovery or similar to your systemPackages
- Rebuild
- Get error

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/301556739

### Relevant log output

```console
✘ luana@Luana-X670E  ~/nixos-config   strawberry ±  sudo nixos-rebuild --flake ~/nixos-config --option eval-cache false --impure --show-trace boot -j 4 --cores 8
warning: Git tree '/home/luana/nixos-config' is dirty
building the system configuration...
warning: Git tree '/home/luana/nixos-config' is dirty
error: builder for '/nix/store/ipq996c0kad95bky98nqdqvhvpnmkhsg-libirecovery-1.2.1.drv' failed with exit code 1;
       last 25 log lines:
       > make[2]: Nothing to be done for 'install-exec-am'.
       > make[2]: Nothing to be done for 'install-data-am'.
       > make[2]: Leaving directory '/build/source'
       > make[1]: Leaving directory '/build/source'
       > Running phase: fixupPhase
       > Patching '/nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev/lib/pkgconfig/libirecovery-1.0.pc' includedir to output /nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev
       > shrinking RPATHs of ELF executables and libraries in /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1
       > shrinking /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/libirecovery-1.0.so.5.0.1
       > shrinking /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/bin/irecovery
       > checking for references to /build/ in /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1...
       > patching script interpreter paths in /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1
       > stripping (with command strip and flags -S -p) in  /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/bin
       > shrinking RPATHs of ELF executables and libraries in /nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev
       > checking for references to /build/ in /nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev...
       > patching script interpreter paths in /nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev
       > stripping (with command strip and flags -S -p) in  /nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev/lib
       > Running phase: installCheckPhase
       > Executing udevCheckPhase
       > /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/udev/rules.d/39-libirecovery.rules:4 Invalid key/value pair, ignoring.
       > /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/udev/rules.d/39-libirecovery.rules:7 Invalid key/value pair, ignoring.
       > /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/udev/rules.d/39-libirecovery.rules: udev rules check failed.
       >
       > 1 udev rules files have been checked.
       >   Success: 0
       >   Fail:    1
       For full logs, run:
         nix log /nix/store/ipq996c0kad95bky98nqdqvhvpnmkhsg-libirecovery-1.2.1.drv
error: 1 dependencies of derivation '/nix/store/mgpxskzvd7knbajsa63i9zrkzs1wfwz2-idevicerestore-1.0.0+date=2023-05-23.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yf57dgjpgibv1pyv3py2k1rhihxcvbhb-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hr54gn1k545wi6mzply4vdbv4hmpp3qi-nixos-system-Luana-X670E-25.11.20250630.3016b4b.drv' failed to build
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file:///home/luana/nixos-config#nixosConfigurations."Luana-X670E".config.system.build.toplevel', '--max-jobs', '4', '--cores', '8', '--option', 'eval-cache', 'false', '--show-trace', '--impure', '--no-link']' returned non-zero exit status 1.
```


Full build log:

```console
Using udevCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8ss0r3qzp5ld0hg2mb94qpq7ikbjln10-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/xk2imnmfvs9i6nngdy7vasd4i543bjw6-autoconf-2.72/bin/autoconf --force
autoreconf: running: /nix/store/xk2imnmfvs9i6nngdy7vasd4i543bjw6-autoconf-2.72/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:28: installing './compile'
configure.ac:31: installing './config.guess'
configure.ac:31: installing './config.sub'
configure.ac:6: installing './install-sh'
configure.ac:6: installing './missing'
src/Makefile.am: installing './depcomp'
autoreconf: './install-sh' is updated
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1 --bindir=/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/bin --sbindir=/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/sbin --includedir=/nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev/include --mandir=/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/share/man --infodir=/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/share/info --docdir=/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/share/doc/libirecovery --libdir=/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib --libexecdir=/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/libexec --localedir=/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/share/locale --with-udevrulesdir=/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/udev/rules.d --with-udevrule=\"OWNER=\\\"root\\\"\, GROUP=\\\"myusergroup\\\"\, MODE=\\\"0660\\\"\"
checking for a BSD-compatible install... /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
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
checking whether make supports the include directive... yes (GNU style)
checking dependency style of gcc... none
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/pr318zsl44jdwpk9wk0sdrn19b6in7ah-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/bc6zxzjnkjp4r9nhz5imy3cypvdh6r4n-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/bc6zxzjnkjp4r9nhz5imy3cypvdh6r4n-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/bc6zxzjnkjp4r9nhz5imy3cypvdh6r4n-gnugrep-3.12/bin/grep -F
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
checking for a working dd... /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/dd
checking how to truncate binary pipes... /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/dd bs=4096 count=1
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
checking pkg-config is at least version 0.9.0... yes
checking for libimobiledevice-glue-1.0 >= 1.2.0... yes
checking for stdint.h... (cached) yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for an ANSI C-conforming const... yes
checking for size_t... yes
checking for ssize_t... yes
checking for uint16_t... yes
checking for uint32_t... yes
checking for uint8_t... yes
checking for strdup... yes
checking for strerror... yes
checking for strcasecmp... yes
checking for strndup... yes
checking for malloc... yes
checking for realloc... yes
checking for calloc... yes
checking for platform-specific build settings... linux-gnu
checking wether the C compiler supports constructor/destructor attributes... yes
checking for readline/readline.h... yes
checking for libusb-1.0 >= 1.0.3... yes
checking for supported compiler flags...  -Wall -Wextra -Wmissing-declarations -Wredundant-decls -Wshadow -Wpointer-arith -Wwrite-strings -Wswitch-default -Wno-unused-parameter -fvisibility=hidden
checking for gcc option to enable large file support... none needed
checking whether make supports nested variables... (cached) yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating src/libirecovery-1.0.pc
config.status: creating udev/39-libirecovery.rules
config.status: creating include/Makefile
config.status: creating tools/Makefile
config.status: creating udev/Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands

Configuration for libirecovery 1.2.1:
-------------------------------------------

  Install prefix: .........: /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1
  USB backend: ............: libusb 1.0.29

  Now type 'make' to build libirecovery 1.2.1,
  and then 'make install' for installation.

Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in src
make[2]: Entering directory '/build/source/src'
  CC       libirecovery_1_0_la-libirecovery.lo
  CCLD     libirecovery-1.0.la
make[2]: Leaving directory '/build/source/src'
Making all in include
make[2]: Entering directory '/build/source/include'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/source/include'
Making all in tools
make[2]: Entering directory '/build/source/tools'
  CC       irecovery-irecovery.o
[01m[Kirecovery.c:[m[K In function '[01m[Kbuffer_read_from_filename[m[K':
[01m[Kirecovery.c:127:9:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kfread[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  127 |         [01;35m[Kfread(*buffer, sizeof(char), size, f)[m[K;
      |         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
  CCLD     irecovery
make[2]: Leaving directory '/build/source/tools'
Making all in udev
make[2]: Entering directory '/build/source/udev'
Makefile:530: warning: overriding recipe for target '39-libirecovery.rules'
Makefile:339: warning: ignoring old recipe for target '39-libirecovery.rules'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/source/udev'
make[2]: Entering directory '/build/source'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash pkgconfigdir=/nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev/lib/pkgconfig m4datadir=/nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev/share/aclocal aclocaldir=/nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev/share/aclocal install
Making install in src
make[1]: Entering directory '/build/source/src'
make[2]: Entering directory '/build/source/src'
 /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/mkdir -p '/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib'
 /nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash ../libtool   --mode=install /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c   libirecovery-1.0.la '/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib'
libtool: install: /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c .libs/libirecovery-1.0.so.5.0.1 /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/libirecovery-1.0.so.5.0.1
libtool: install: (cd /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib && { ln -s -f libirecovery-1.0.so.5.0.1 libirecovery-1.0.so.5 || { rm -f libirecovery-1.0.so.5 && ln -s libirecovery-1.0.so.5.0.1 libirecovery-1.0.so.5; }; })
libtool: install: (cd /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib && { ln -s -f libirecovery-1.0.so.5.0.1 libirecovery-1.0.so || { rm -f libirecovery-1.0.so && ln -s libirecovery-1.0.so.5.0.1 libirecovery-1.0.so; }; })
libtool: install: /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c .libs/libirecovery-1.0.lai /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/libirecovery-1.0.la
libtool: finish: PATH="/nix/store/xk2imnmfvs9i6nngdy7vasd4i543bjw6-autoconf-2.72/bin:/nix/store/j2dakc0rx113qhwacrnhyq16faqd73w6-automake-1.16.5/bin:/nix/store/zs5crhr67zp8cxn7dh4mwq08zw3sb31m-gettext-0.22.5/bin:/nix/store/a86k6s8rl5la895vgsnpb6bwsn9k8m4a-libtool-2.5.4/bin:/nix/store/iv9c9j00j8ffg7j1ph8h72r1clzhlpzr-gnum4-1.4.19/bin:/nix/store/yirz847gkfz0gl00xqrb6xvbngr0xfbl-file-5.45/bin:/nix/store/h5khrpnjj3fb182sc32fx1z75w0lhksy-pkg-config-wrapper-0.29.2/bin:/nix/store/1c8sm86wj45vwkb3ww2b870h9i9wna6r-patchelf-0.15.0/bin:/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin:/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/bin:/nix/store/mdmsnfcvxyk5ynz7nx8nhss1wig0gljx-glibc-2.40-66-bin/bin:/nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin:/nix/store/cadx5p7c0i06gf6h84iw9mrhx56imbv0-binutils-wrapper-2.44/bin:/nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin:/nix/store/a9nkmnva7vam9awlkn8ri3fa0kq93frn-ncurses-6.5-dev/bin:/nix/store/in8rmhvx0zxk7n76yfp0gsadvgj7pxaf-ncurses-6.5/bin:/nix/store/zl2k2ayhk22q2s6pvgm7qb8f07zzhq6p-readline-8.2p13/bin:/nix/store/lknn1nm3yd6mrrkmzhz129vr8q7dnhix-libplist-2.6.0-bin/bin:/nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin:/nix/store/c14zwgl8hf1wm0izij2i16xvk8ak70cy-findutils-4.10.0/bin:/nix/store/ibx4jfwlhjg4g0s6rrxrpaxa3ka8ns4m-diffutils-3.12/bin:/nix/store/pr318zsl44jdwpk9wk0sdrn19b6in7ah-gnused-4.9/bin:/nix/store/bc6zxzjnkjp4r9nhz5imy3cypvdh6r4n-gnugrep-3.12/bin:/nix/store/nv3y7zb1cwz1h9qy7nwz0s54j8dl1kqj-gawk-5.3.2/bin:/nix/store/lp82dcnrzljyix6yigwzrlpr1smvpmb0-gnutar-1.35/bin:/nix/store/6ag5dhk7sma61p6vl0kazfmpbrq08nqh-gzip-1.14/bin:/nix/store/ykdv4id6893gmkqwdmbimq237c1xqvq7-bzip2-1.0.8-bin/bin:/nix/store/6bwp1y45zlyvpr4ja2sk1yi9v5mrs94x-gnumake-4.4.1/bin:/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin:/nix/store/c9xmgszbf6i4dfq9r953khk9d7fdqigw-patch-2.8/bin:/nix/store/ikfwx7kbwz9zr7fziiac7f57jgbh3bnv-xz-5.8.1-bin/bin:/nix/store/3pdmbqy86wsbjdazxv1n3vrmj60vn0ri-file-5.45/bin:/sbin" ldconfig -n /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib
----------------------------------------------------------------------
Libraries have been installed in:
   /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib

If you ever happen to want to link against installed libraries
in a given directory, LIBDIR, you must either use libtool, and
specify the full pathname of the library, or use the '-LLIBDIR'
flag during linking and do at least one of the following:
   - add LIBDIR to the 'LD_LIBRARY_PATH' environment variable
     during execution
   - add LIBDIR to the 'LD_RUN_PATH' environment variable
     during linking
   - use the '-Wl,-rpath -Wl,LIBDIR' linker flag

See any operating system documentation about shared libraries for
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
 /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/mkdir -p '/nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev/lib/pkgconfig'
 /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c -m 644 libirecovery-1.0.pc '/nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev/lib/pkgconfig'
make[2]: Leaving directory '/build/source/src'
make[1]: Leaving directory '/build/source/src'
Making install in include
make[1]: Entering directory '/build/source/include'
make[2]: Entering directory '/build/source/include'
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/mkdir -p '/nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev/include'
 /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c -m 644  libirecovery.h '/nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev/include/.'
make[2]: Leaving directory '/build/source/include'
make[1]: Leaving directory '/build/source/include'
Making install in tools
make[1]: Entering directory '/build/source/tools'
make[2]: Entering directory '/build/source/tools'
 /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/mkdir -p '/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/bin'
  /nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash ../libtool   --mode=install /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c irecovery '/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/bin'
libtool: install: /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c .libs/irecovery /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/bin/irecovery
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/source/tools'
make[1]: Leaving directory '/build/source/tools'
Making install in udev
make[1]: Entering directory '/build/source/udev'
Makefile:530: warning: overriding recipe for target '39-libirecovery.rules'
Makefile:339: warning: ignoring old recipe for target '39-libirecovery.rules'
make[2]: Entering directory '/build/source/udev'
Makefile:530: warning: overriding recipe for target '39-libirecovery.rules'
Makefile:339: warning: ignoring old recipe for target '39-libirecovery.rules'
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/mkdir -p '/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/udev/rules.d'
 /nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin/install -c -m 644 39-libirecovery.rules '/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/udev/rules.d'
make[2]: Leaving directory '/build/source/udev'
make[1]: Leaving directory '/build/source/udev'
make[1]: Entering directory '/build/source'
make[2]: Entering directory '/build/source'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Patching '/nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev/lib/pkgconfig/libirecovery-1.0.pc' includedir to output /nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1
shrinking /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/libirecovery-1.0.so.5.0.1
shrinking /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/bin/irecovery
checking for references to /build/ in /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1...
patching script interpreter paths in /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1
stripping (with command strip and flags -S -p) in  /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib /nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev
checking for references to /build/ in /nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev...
patching script interpreter paths in /nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev
stripping (with command strip and flags -S -p) in  /nix/store/0kqmjww7fx9h70a4pbrw1a6khwml0gk7-libirecovery-1.2.1-dev/lib
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing udevCheckPhase
[0;1;31m/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/udev/rules.d/39-libirecovery.rules:4 Invalid key/value pair, ignoring.[0m
[0;1;31m/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/udev/rules.d/39-libirecovery.rules:7 Invalid key/value pair, ignoring.[0m
[0;1;31m/nix/store/6ghs9kx0a109vdm0jclf7nd9j0ishlp5-libirecovery-1.2.1/lib/udev/rules.d/39-libirecovery.rules: udev rules check failed.[0m

[0;1;39m1 udev rules files have been checked.[0m
  Success: 0
[0;1;31m  Fail:    1[0m
```

### Additional context

Related packages have been waiting for an update for a while:

- https://github.com/NixOS/nixpkgs/pull/349567
- https://github.com/NixOS/nixpkgs/pull/342961
- https://github.com/NixOS/nixpkgs/issues/342728

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`

### Notify maintainers

@nh2 

Also @-ing @Frontear since they seem to be the last person to have touched this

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
GitHub: https://github.com/NixOS/nixpkgs/issues/422441
