From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: epson-201401w
Date: Wed, 23 Apr 2025 18:41:20 +0000
Message-ID: <401193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401193
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce


I am using nix flakes, and tried to migrate to unstable via flake.nix when the issue occured

---

Used via 

```
services = {
    printing = {
      enable = true;
      drivers = [ pkgs.epson-201401w ];
      browsing = true;
    };
};
```

Hydra gave me an internal error when I tried to search for related jobs:

![500 Internal Server Error :: Screenshot of error message on Hydra website](https://github.com/user-attachments/assets/ae19d2b9-f73f-4419-8f12-c682999c3192)

500 Internal Server Error
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%epson-201401w%', 2='10'] at /nix/store/r19f90fzbnkcazbjxw7ciylcw4jkyfkp-hydra-0.1.20250415.6fcfa9e/libexec/hydra/lib/Hydra/Controller/Root.pm line 518
[Hydra](http://nixos.org/hydra) 0.1.20250415.6fcfa9e (using nix-2.28.2 and nix-eval-jobs-2.28.0).

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
./epson-inkjet-printer-201401w-1.0.0.tar.gz
./epson-inkjet-printer-201401w.spec
./epson-inkjet-printer-filter-1.0.0.tar.gz
5567 blocks
substituteStream() in derivation epson-201401w-1.0.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'epson-inkjet-printer-201401w-1.0.0/pp>
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/k0shlbyxpn1vmkmnmb209h916cadrck7-fixbuild.patch
patching file src/pagemanager/pagemanager.c
Hunk #1 succeeded at 24 with fuzz 2 (offset 2 lines).
Hunk #2 succeeded at 48 (offset 3 lines).
Hunk #3 succeeded at 216 (offset 4 lines).
patching file src/pagemanager/pagemanager.h
patching file src/raster/raster.c
patching file src/raster/raster.h
patching file src/raster_to_epson.c
Hunk #2 succeeded at 76 (offset 1 line).
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force 
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: Consider adding 'AC_CONFIG_MACRO_DIRS([m4])' to configure.ac,
libtoolize: and rerunning libtoolize and aclocal.
libtoolize: Consider adding '-I m4' to ACLOCAL_AMFLAGS in Makefile.am.
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force 
autoreconf: running: /nix/store/kz7dz3kz0w2hzdq1rixh5qr90w3sn3gj-autoconf-2.72/bin/autoconf --force
configure.ac:9: warning: The macro 'AC_CONFIG_HEADER' is obsolete.
configure.ac:9: You should run autoupdate.
./lib/autoconf/status.m4:719: AC_CONFIG_HEADER is expanded from...
configure.ac:9: the top level
configure.ac:15: warning: The macro 'AC_PROG_LIBTOOL' is obsolete.
configure.ac:15: You should run autoupdate.
aclocal.m4:122: AC_PROG_LIBTOOL is expanded from...
configure.ac:15: the top level
configure.ac:22: warning: The macro 'AC_HELP_STRING' is obsolete.
configure.ac:22: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
configure.ac:22: the top level
configure.ac:72: warning: The macro 'AC_HEADER_STDC' is obsolete.
configure.ac:72: You should run autoupdate.
./lib/autoconf/headers.m4:663: AC_HEADER_STDC is expanded from...
configure.ac:72: the top level
configure.ac:80: warning: The macro 'AC_TYPE_SIGNAL' is obsolete.
configure.ac:80: You should run autoupdate.
./lib/autoconf/types.m4:805: AC_TYPE_SIGNAL is expanded from...
configure.ac:80: the top level
autoreconf: running: /nix/store/kz7dz3kz0w2hzdq1rixh5qr90w3sn3gj-autoconf-2.72/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:12: installing './compile'
configure.ac:6: installing './missing'
src/Makefile.am:5: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
src/Makefile.am: installing './depcomp'
src/filteropt/Makefile.am:3: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
src/memory/Makefile.am:3: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
src/pagemanager/Makefile.am:3: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
src/raster/Makefile.am:5: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
src/raster/blendSource/Makefile.am:3: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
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
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/qdi9mrnzpqzvpxgi36n2vvn4zi6i1a21-epson-201401w-1.0.0
checking for a BSD-compatible install... /nix/store/h5rn37dd6vfvr9xb0jq85sq8hf6xchry-coreutils-9.6/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/h5rn37dd6vfvr9xb0jq85sq8hf6xchry-coreutils-9.6/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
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
checking whether ln -s works... yes
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/bz6z6c26ajk870qxipxkkp8a6cympj3l-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/8i12gp78n1m9z794miwbsclgyyp5nm5s-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/8i12gp78n1m9z794miwbsclgyyp5nm5s-gnugrep-3.11/bin/grep -E
checking for fgrep... /nix/store/8i12gp78n1m9z794miwbsclgyyp5nm5s-gnugrep-3.11/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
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
checking for a working dd... /nix/store/h5rn37dd6vfvr9xb0jq85sq8hf6xchry-coreutils-9.6/bin/dd
checking how to truncate binary pipes... /nix/store/h5rn37dd6vfvr9xb0jq85sq8hf6xchry-coreutils-9.6/bin/dd bs=4096 count=1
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
checking for dlopen in -ldl... yes
checking for egrep... (cached) /nix/store/8i12gp78n1m9z794miwbsclgyyp5nm5s-gnugrep-3.11/bin/grep -E
checking for fcntl.h... yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for unistd.h... (cached) yes
checking for an ANSI C-conforming const... yes
checking for size_t... yes
checking return type of signal handlers... void
checking for vprintf... yes
checking for memset... yes
checking for strdup... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating src/raster/Makefile
config.status: creating src/raster/blendSource/Makefile
config.status: creating src/memory/Makefile
config.status: creating src/pagemanager/Makefile
config.status: creating src/filteropt/Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash
make  all-recursive
make[1]: Entering directory '/build/epson-inkjet-printer-filter-1.0.0'
Making all in src
make[2]: Entering directory '/build/epson-inkjet-printer-filter-1.0.0/src'
Making all in memory
make[3]: Entering directory '/build/epson-inkjet-printer-filter-1.0.0/src/memory'
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I../   -fsigned-char -O2 -c >
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -fsigned-char -O2 -c memory.c  -fPIC -DPIC -o .libs/memory.o
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=link gcc -fsigned-char -O2   -o libmemory.la  memory.lo  -ldl 
libtool: link: ar cr .libs/libmemory.a .libs/memory.o 
libtool: link: ranlib .libs/libmemory.a
libtool: link: ( cd ".libs" && rm -f "libmemory.la" && ln -s "../libmemory.la" "libmemory.la" )
make[3]: Leaving directory '/build/epson-inkjet-printer-filter-1.0.0/src/memory'
Making all in raster
make[3]: Entering directory '/build/epson-inkjet-printer-filter-1.0.0/src/raster'
Making all in blendSource
make[4]: Entering directory '/build/epson-inkjet-printer-filter-1.0.0/src/raster/blendSource'
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../.. -I../ -I../../ -I../../>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../.. -I../ -I../../ -I../../memory -fsigned-char -O2 -c blend-watermark.c  -fPIC -DPIC -o .libs/blend-watermark.o
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../.. -I../ -I../../ -I../../>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../.. -I../ -I../../ -I../../memory -fsigned-char -O2 -c blend-watermark-wbf-reader.c  -fPIC -DPIC -o .libs/blend-water>
blend-watermark-wbf-reader.c: In function 'wbfReaderOpen':
blend-watermark-wbf-reader.c:215:25: warning: ignoring return value of 'fread' declared with attribute 'warn_unused_result' [-Wunused-result]
  215 |                         fread(&data->palettes[i], sizeof(RGBQUAD), 1, data->stream);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../.. -I../ -I../../ -I../../>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../.. -I../ -I../../ -I../../memory -fsigned-char -O2 -c blend-source.c  -fPIC -DPIC -o .libs/blend-source.o
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../../libtool  --tag=CC   --mode=link gcc -fsigned-char -O2   -o libblendSource.la  blend-watermark>
libtool: link: (cd .libs/libblendSource.lax/libmemory.a && ar x "/build/epson-inkjet-printer-filter-1.0.0/src/raster/blendSource/../../memory/.libs/libmemory.a")
libtool: link: ar cr .libs/libblendSource.a .libs/blend-watermark.o .libs/blend-watermark-wbf-reader.o .libs/blend-source.o   .libs/libblendSource.lax/libmemory.a/memo>
libtool: link: ranlib .libs/libblendSource.a
libtool: link: rm -fr .libs/libblendSource.lax
libtool: link: ( cd ".libs" && rm -f "libblendSource.la" && ln -s "../libblendSource.la" "libblendSource.la" )
make[4]: Leaving directory '/build/epson-inkjet-printer-filter-1.0.0/src/raster/blendSource'
make[4]: Entering directory '/build/epson-inkjet-printer-filter-1.0.0/src/raster'
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSo>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSource -fsigned-char -O2 -c mirror.c  -fPIC -DPIC -o .libs/mirror.o
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSo>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSource -fsigned-char -O2 -c fetch-pool.c  -fPIC -DPIC -o .libs/fetch-pool.o
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSo>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSource -fsigned-char -O2 -c raster-helper.c  -fPIC -DPIC -o .libs/raster-helper.o
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSo>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSource -fsigned-char -O2 -c raster.c  -fPIC -DPIC -o .libs/raster.o
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSo>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSource -fsigned-char -O2 -c reverse.c  -fPIC -DPIC -o .libs/reverse.o
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSo>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSource -fsigned-char -O2 -c blend.c  -fPIC -DPIC -o .libs/blend.o
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSo>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../ -I../memory -I./blendSource -fsigned-char -O2 -c scale.c  -fPIC -DPIC -o .libs/scale.o
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=link gcc -fsigned-char -O2   -o libraster.la  mirror.lo fetch-pool.lo>
libtool: link: (cd .libs/libraster.lax/libblendSource.a && ar x "/build/epson-inkjet-printer-filter-1.0.0/src/raster/./blendSource/.libs/libblendSource.a")
libtool: link: (cd .libs/libraster.lax/libmemory.a && ar x "/build/epson-inkjet-printer-filter-1.0.0/src/raster/../memory/.libs/libmemory.a")
copying selected object files to avoid basename conflicts...
libtool: link: ln .libs/libraster.lax/libmemory.a/memory.o .libs/libraster.lax/lt1-memory.o || cp .libs/libraster.lax/libmemory.a/memory.o .libs/libraster.lax/lt1-memo>
libtool: link: ar cr .libs/libraster.a .libs/mirror.o .libs/fetch-pool.o .libs/raster-helper.o .libs/raster.o .libs/reverse.o .libs/blend.o .libs/scale.o .libs/librast>
libtool: link: ranlib .libs/libraster.a
libtool: link: rm -fr .libs/libraster.lax .libs/libraster.lax
libtool: link: ( cd ".libs" && rm -f "libraster.la" && ln -s "../libraster.la" "libraster.la" )
make[4]: Leaving directory '/build/epson-inkjet-printer-filter-1.0.0/src/raster'
make[3]: Leaving directory '/build/epson-inkjet-printer-filter-1.0.0/src/raster'
Making all in pagemanager
make[3]: Entering directory '/build/epson-inkjet-printer-filter-1.0.0/src/pagemanager'
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I.. -I../../include -I../mem>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I.. -I../../include -I../memory -I../filteropt -I../raster -O2 -c subpage.c  -fPIC -DPIC -o .libs/subpage.o
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I.. -I../../include -I../mem>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I.. -I../../include -I../memory -I../filteropt -I../raster -O2 -c subpagemanager.c  -fPIC -DPIC -o .libs/subpageman>
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I.. -I../../include -I../mem>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I.. -I../../include -I../memory -I../filteropt -I../raster -O2 -c pagemanager.c  -fPIC -DPIC -o .libs/pagemanager.o
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -O2   -o libpagemanager.la  subpage.lo subpagemanager.lo pa>
libtool: link: (cd .libs/libpagemanager.lax/libmemory.a && ar x "/build/epson-inkjet-printer-filter-1.0.0/src/pagemanager/../memory/.libs/libmemory.a")
libtool: link: (cd .libs/libpagemanager.lax/libraster.a && ar x "/build/epson-inkjet-printer-filter-1.0.0/src/pagemanager/../raster/.libs/libraster.a")
copying selected object files to avoid basename conflicts...
libtool: link: ln .libs/libpagemanager.lax/libraster.a/memory.o .libs/libpagemanager.lax/lt2-memory.o || cp .libs/libpagemanager.lax/libraster.a/memory.o .libs/libpage>
libtool: link: ar cr .libs/libpagemanager.a .libs/subpage.o .libs/subpagemanager.o .libs/pagemanager.o .libs/libpagemanager.lax/libmemory.a/memory.o .libs/libpagemanag>
libtool: link: ranlib .libs/libpagemanager.a
libtool: link: rm -fr .libs/libpagemanager.lax .libs/libpagemanager.lax
libtool: link: ( cd ".libs" && rm -f "libpagemanager.la" && ln -s "../libpagemanager.la" "libpagemanager.la" )
make[3]: Leaving directory '/build/epson-inkjet-printer-filter-1.0.0/src/pagemanager'
Making all in filteropt
make[3]: Entering directory '/build/epson-inkjet-printer-filter-1.0.0/src/filteropt'
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I.. -I../raster   -fsigned-c>
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I.. -I../raster -fsigned-char -O2 -c filter_option.c  -fPIC -DPIC -o .libs/filter_option.o
filter_option.c: In function 'get_ppd_attr':
filter_option.c:133:17: warning: 'ppdFindAttr' is deprecated: Use cupsCopyDestInfo and friends instead. [-Wdeprecated-declarations]
  133 |                 attr = ppdFindAttr(PPD, name, NULL);
      |                 ^~~~
In file included from filter_option.h:22,
                 from filter_option.c:21:
/nix/store/xfkv57bbl0jmr8zvaw57sj40p7wl97a0-cups-2.4.11-dev/include/cups/ppd.h:400:26: note: declared here
  400 | extern ppd_attr_t       *ppdFindAttr(ppd_file_t *ppd, const char *name,
      |                          ^~~~~~~~~~~
filter_option.c:135:17: warning: 'ppdFindNextAttr' is deprecated: Use cupsCopyDestInfo and friends instead. [-Wdeprecated-declarations]
  135 |                 attr = ppdFindNextAttr(PPD, name, NULL);
      |                 ^~~~
/nix/store/xfkv57bbl0jmr8zvaw57sj40p7wl97a0-cups-2.4.11-dev/include/cups/ppd.h:402:26: note: declared here
  402 | extern ppd_attr_t       *ppdFindNextAttr(ppd_file_t *ppd, const char *name,
      |                          ^~~~~~~~~~~~~~~
filter_option.c: In function 'get_default_choice':
filter_option.c:152:9: warning: 'ppdFindOption' is deprecated: Use cupsCopyDestInfo and friends instead. [-Wdeprecated-declarations]
  152 |         option = ppdFindOption (PPD, key);
      |         ^~~~~~
/nix/store/xfkv57bbl0jmr8zvaw57sj40p7wl97a0-cups-2.4.11-dev/include/cups/ppd.h:381:26: note: declared here
  381 | extern ppd_option_t     *ppdFindOption(ppd_file_t *ppd, const char *keyword)
      |                          ^~~~~~~~~~~~~
filter_option.c:158:9: warning: 'ppdFindChoice' is deprecated: Use cupsCopyDestInfo and friends instead. [-Wdeprecated-declarations]
  158 |         choice = ppdFindChoice (option, option->defchoice);
      |         ^~~~~~
/nix/store/xfkv57bbl0jmr8zvaw57sj40p7wl97a0-cups-2.4.11-dev/include/cups/ppd.h:376:26: note: declared here
  376 | extern ppd_choice_t     *ppdFindChoice(ppd_option_t *o, const char *option)
      |                          ^~~~~~~~~~~~~
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=link gcc -fsigned-char -O2   -o libfilteropt.la  filter_option.lo  -l>
libtool: link: ar cr .libs/libfilteropt.a .libs/filter_option.o 
libtool: link: ranlib .libs/libfilteropt.a
libtool: link: ( cd ".libs" && rm -f "libfilteropt.la" && ln -s "../libfilteropt.la" "libfilteropt.la" )
make[3]: Leaving directory '/build/epson-inkjet-printer-filter-1.0.0/src/filteropt'
make[3]: Entering directory '/build/epson-inkjet-printer-filter-1.0.0/src'
gcc -DHAVE_CONFIG_H -I. -I.. -I../include -I./raster -I./memory -I./pagemanager -I./filteropt    -O2 -c -o main.o main.c
main.c: In function 'main':
main.c:120:17: warning: 'cupsGetPPD' is deprecated: Use cupsCopyDestInfo and friends instead. [-Wdeprecated-declarations]
  120 |                 ppd_path = (char *) cupsGetPPD (argv[0]);
      |                 ^~~~~~~~
In file included from main.c:23:
/nix/store/xfkv57bbl0jmr8zvaw57sj40p7wl97a0-cups-2.4.11-dev/include/cups/ppd.h:359:26: note: declared here
  359 | extern const char       *cupsGetPPD(const char *name) _CUPS_DEPRECATED_1_6_MSG("Use cupsCopyDestInfo and friends instead.");
      |                          ^~~~~~~~~~
main.c:121:17: warning: 'ppdOpenFile' is deprecated: Use cupsCopyDestInfo and friends instead. [-Wdeprecated-declarations]
  121 |                 PPD = ppdOpenFile (ppd_path);
      |                 ^~~
/nix/store/xfkv57bbl0jmr8zvaw57sj40p7wl97a0-cups-2.4.11-dev/include/cups/ppd.h:390:26: note: declared here
  390 | extern ppd_file_t       *ppdOpenFile(const char *filename) _CUPS_DEPRECATED_1_6_MSG("Use cupsCopyDestInfo and friends instead.");
      |                          ^~~~~~~~~~~
main.c:136:17: warning: 'ppdClose' is deprecated: Use cupsCopyDestInfo and friends instead. [-Wdeprecated-declarations]
  136 |                 ppdClose (PPD);
      |                 ^~~~~~~~
/nix/store/xfkv57bbl0jmr8zvaw57sj40p7wl97a0-cups-2.4.11-dev/include/cups/ppd.h:365:25: note: declared here
  365 | extern void             ppdClose(ppd_file_t *ppd) _CUPS_DEPRECATED_1_6_MSG("Use cupsCopyDestInfo and friends instead.");
      |                         ^~~~~~~~
gcc -DHAVE_CONFIG_H -I. -I.. -I../include -I./raster -I./memory -I./pagemanager -I./filteropt    -O2 -c -o raster_to_epson.o raster_to_epson.c
raster_to_epson.c: In function 'print_page':
raster_to_epson.c:384:9: warning: 'cupsRasterReadHeader' is deprecated: Use cupsRasterReadHeader2 instead. [-Wdeprecated-declarations]
  384 |         while (JobCanceled == 0 && error == 0 && cupsRasterReadHeader (Raster, &header)) {
      |         ^~~~~
In file included from /nix/store/xfkv57bbl0jmr8zvaw57sj40p7wl97a0-cups-2.4.11-dev/include/cups/ppd.h:28,
                 from raster_to_epson.c:33:
/nix/store/xfkv57bbl0jmr8zvaw57sj40p7wl97a0-cups-2.4.11-dev/include/cups/raster.h:378:25: note: declared here
  378 | extern unsigned         cupsRasterReadHeader(cups_raster_t *r, cups_page_header_t *h) _CUPS_DEPRECATED_MSG("Use cupsRasterReadHeader2 instead.") _CUPS_PUBLIC;
      |                         ^~~~~~~~~~~~~~~~~~~~
raster_to_epson.c:442:118: error: passing argument 5 of 'eps_raster_print' from incompatible pointer type [-Wincompatible-pointer-types]
  442 |                                 if (eps_raster_print(raster_h, image_raw, pageRegion.bytesPerLine, pageRegion.width, (int *)&nraster)) {
      |                                                                                                                      ^~~~~~~~~~~~~~~
      |                                                                                                                      |
      |                                                                                                                      int *
In file included from ./raster/raster-helper.h:22,
                 from raster_to_epson.c:36:
./raster/raster.h:146:49: note: expected 'size_t *' {aka 'long unsigned int *'} but argument is of type 'int *'
  146 | int eps_raster_print (RASTER, char *, int, int, size_t *);
      |                                                 ^~~~~~~~
raster_to_epson.c:449:64: error: passing argument 5 of 'eps_raster_print' from incompatible pointer type [-Wincompatible-pointer-types]
  449 |                         eps_raster_print(raster_h, NULL, 0, 0, (int *)&nraster);
      |                                                                ^~~~~~~~~~~~~~~
      |                                                                |
      |                                                                int *
./raster/raster.h:146:49: note: expected 'size_t *' {aka 'long unsigned int *'} but argument is of type 'int *'
  146 | int eps_raster_print (RASTER, char *, int, int, size_t *);
      |                                                 ^~~~~~~~
make[3]: *** [Makefile:482: raster_to_epson.o] Error 1
make[3]: Leaving directory '/build/epson-inkjet-printer-filter-1.0.0/src'
make[2]: *** [Makefile:511: all-recursive] Error 1
make[2]: Leaving directory '/build/epson-inkjet-printer-filter-1.0.0/src'
make[1]: *** [Makefile:462: all-recursive] Error 1
make[1]: Leaving directory '/build/epson-inkjet-printer-filter-1.0.0'
make: *** [Makefile:373: all] Error 2

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05.20250423.8a2f738`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/2ab9ljvsgkmn3zizflwf61207a23q6q1-source`


### Notify maintainers

@Lunarequest 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401193
