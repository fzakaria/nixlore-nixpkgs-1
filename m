From: "Marin-Kitagawa" <Marin-Kitagawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libsearpc
Date: Sat, 28 Dec 2024 04:42:21 +0000
Message-ID: <368718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368718
X-GitHub-Login: Marin-Kitagawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Steps to reproduce

1. Build `seafile-client`

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/mf85nrszdqdpid4m5za1x3alh9pw7789-source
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
autoreconf: running: /nix/store/m0knd99ncm7kbpffm10gsdmgv1j6mgy6-autoconf-2.72/bin/autoconf --force
configure.ac:42: warning: The macro 'AC_HELP_STRING' is obsolete.
configure.ac:42: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
configure.ac:42: the top level
autoreconf: running: /nix/store/m0knd99ncm7kbpffm10gsdmgv1j6mgy6-autoconf-2.72/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:15: installing './compile'
configure.ac:13: installing './config.guess'
configure.ac:13: installing './config.sub'
configure.ac:11: installing './install-sh'
configure.ac:11: installing './missing'
demo/Makefile.am: installing './depcomp'
pysearpc/Makefile.am:4: installing './py-compile'
parallel-tests: installing './test-driver'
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
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/jl9pykfrmcin2aflkrz7jq4k9kszlp0b-libsearpc-3.3-20230626
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking build system type... x86_64-pc-linux-gnu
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
checking host system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/abm77lnrkrkb58z6xp1qwjcr1xgkcfwm-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -E
checking for fgrep... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -F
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
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/dd
checking how to truncate binary pipes... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/dd bs=4096 count=1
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
checking for WIN32... checking for Mac... checking for FreeBSD... checking pkg-config is at least version 0.9.0... yes
checking for gobject-2.0 >= 2.26.0... yes
checking for jansson >= 2.2.1... yes
checking for a Python interpreter with version >= 2.7... python
checking for python... /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python
checking for python version... 3.12
checking for python platform... linux
checking for GNU default python prefix... ${prefix}
checking for GNU default python exec_prefix... ${exec_prefix}
checking for python script directory (pythondir)... ${PYTHON_PREFIX}/lib/python3.12/site-packages
checking for python extension module directory (pyexecdir)... ${PYTHON_EXEC_PREFIX}/lib/python3.12/site-packages
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating lib/Makefile
config.status: creating demo/Makefile
config.status: creating pysearpc/Makefile
config.status: creating libsearpc.pc
config.status: creating tests/Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in lib
make[2]: Entering directory '/build/source/lib'
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..    -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/w6m5cy8q4ly9b48dikim68vka2xg4n4j-jansson-2.14-dev/include -I../lib -I../lib  -g -O2 -c -o searpc-client.lo searpc-client.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/w6m5cy8q4ly9b48dikim68vka2xg4n4j-jansson-2.14-dev/include -I../lib -I../lib -g -O2 -c searpc-client.c  -fPIC -DPIC -o .libs/searpc-client.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..    -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/w6m5cy8q4ly9b48dikim68vka2xg4n4j-jansson-2.14-dev/include -I../lib -I../lib  -g -O2 -c -o searpc-server.lo searpc-server.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/w6m5cy8q4ly9b48dikim68vka2xg4n4j-jansson-2.14-dev/include -I../lib -I../lib -g -O2 -c searpc-server.c  -fPIC -DPIC -o .libs/searpc-server.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..    -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/w6m5cy8q4ly9b48dikim68vka2xg4n4j-jansson-2.14-dev/include -I../lib -I../lib  -g -O2 -c -o searpc-utils.lo searpc-utils.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/w6m5cy8q4ly9b48dikim68vka2xg4n4j-jansson-2.14-dev/include -I../lib -I../lib -g -O2 -c searpc-utils.c  -fPIC -DPIC -o .libs/searpc-utils.o
[01m[Ksearpc-utils.c:[m[K In function '[01m[Kjson_gobject_deserialize[m[K':
[01m[Ksearpc-utils.c:199:5:[m[K [01;35m[Kwarning: [m[K'[01m[KGParameter[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  199 |     [01;35m[Kconstruct_params[m[K = g_array_sized_new (FALSE, FALSE, sizeof (GParameter), n_members);
      |     [01;35m[K^~~~~~~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:28[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gbinding.h:31[m[K,
                 from [01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib-object.h:24[m[K,
                 from [01m[Ksearpc-utils.c:3[m[K:
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gparam.h:278:8:[m[K [01;36m[Knote: [m[Kdeclared here
  278 | struct [01;36m[K_GParameter[m[K /* auxiliary structure for _setv() variants */
      |        [01;36m[K^~~~~~~~~~~[m[K
[01m[Ksearpc-utils.c:204:9:[m[K [01;35m[Kwarning: [m[K'[01m[KGParameter[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  204 |         [01;35m[KGParameter[m[K param = { NULL, };
      |         [01;35m[K^~~~~~~~~~[m[K
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gparam.h:278:8:[m[K [01;36m[Knote: [m[Kdeclared here
  278 | struct [01;36m[K_GParameter[m[K /* auxiliary structure for _setv() variants */
      |        [01;36m[K^~~~~~~~~~~[m[K
[01m[Ksearpc-utils.c:230:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_object_newv[m[K' is deprecated: Use 'g_object_new_with_properties' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  230 |     [01;35m[Kret[m[K = g_object_newv (gtype, construct_params->len, (GParameter *) construct_params->data);
      |     [01;35m[K^~~[m[K
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gobject.h:444:13:[m[K [01;36m[Knote: [m[Kdeclared here
  444 | gpointer    [01;36m[Kg_object_newv[m[K                     (GType           object_type,
      |             [01;36m[K^~~~~~~~~~~~~[m[K
[01m[Ksearpc-utils.c:230:5:[m[K [01;35m[Kwarning: [m[K'[01m[KGParameter[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  230 |     [01;35m[Kret[m[K = g_object_newv (gtype, construct_params->len, (GParameter *) construct_params->data);
      |     [01;35m[K^~~[m[K
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gparam.h:278:8:[m[K [01;36m[Knote: [m[Kdeclared here
  278 | struct [01;36m[K_GParameter[m[K /* auxiliary structure for _setv() variants */
      |        [01;36m[K^~~~~~~~~~~[m[K
[01m[Ksearpc-utils.c:233:9:[m[K [01;35m[Kwarning: [m[K'[01m[KGParameter[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  233 |         [01;35m[KGParameter[m[K *param = &g_array_index (construct_params, GParameter, i);
      |         [01;35m[K^~~~~~~~~~[m[K
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gparam.h:278:8:[m[K [01;36m[Knote: [m[Kdeclared here
  278 | struct [01;36m[K_GParameter[m[K /* auxiliary structure for _setv() variants */
      |        [01;36m[K^~~~~~~~~~~[m[K
[01m[Ksearpc-utils.c:233:9:[m[K [01;35m[Kwarning: [m[K'[01m[KGParameter[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  233 |         [01;35m[KGParameter[m[K *param = &g_array_index (construct_params, GParameter, i);
      |         [01;35m[K^~~~~~~~~~[m[K
[01m[K/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gobject/gparam.h:278:8:[m[K [01;36m[Knote: [m[Kdeclared here
  278 | struct [01;36m[K_GParameter[m[K /* auxiliary structure for _setv() variants */
      |        [01;36m[K^~~~~~~~~~~[m[K
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..    -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/w6m5cy8q4ly9b48dikim68vka2xg4n4j-jansson-2.14-dev/include -I../lib -I../lib  -g -O2 -c -o searpc-named-pipe-transport.lo searpc-named-pipe-transport.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/w6m5cy8q4ly9b48dikim68vka2xg4n4j-jansson-2.14-dev/include -I../lib -I../lib -g -O2 -c searpc-named-pipe-transport.c  -fPIC -DPIC -o .libs/searpc-named-pipe-transport.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=link gcc -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I/nix/store/w6m5cy8q4ly9b48dikim68vka2xg4n4j-jansson-2.14-dev/include -I../lib -I../lib  -g -O2 -version-info 1:2:0  -no-undefined  -o libsearpc.la -rpath /nix/store/jl9pykfrmcin2aflkrz7jq4k9kszlp0b-libsearpc-3.3-20230626/lib searpc-client.lo searpc-server.lo searpc-utils.lo searpc-named-pipe-transport.lo -L/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib -lgobject-2.0 -lglib-2.0 -L/nix/store/xjlf3f093ksq9wjlnxyvf1blfifninzb-jansson-2.14/lib -ljansson -lpthread 
libtool: link: gcc -shared  -fPIC -DPIC  .libs/searpc-client.o .libs/searpc-server.o .libs/searpc-utils.o .libs/searpc-named-pipe-transport.o   -L/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib -lgobject-2.0 -lglib-2.0 -L/nix/store/xjlf3f093ksq9wjlnxyvf1blfifninzb-jansson-2.14/lib -ljansson -lpthread  -g -O2   -Wl,-soname -Wl,libsearpc.so.1 -o .libs/libsearpc.so.1.0.2
libtool: link: (cd ".libs" && rm -f "libsearpc.so.1" && ln -s "libsearpc.so.1.0.2" "libsearpc.so.1")
libtool: link: (cd ".libs" && rm -f "libsearpc.so" && ln -s "libsearpc.so.1.0.2" "libsearpc.so")
libtool: link: ( cd ".libs" && rm -f "libsearpc.la" && ln -s "../libsearpc.la" "libsearpc.la" )
make[2]: Leaving directory '/build/source/lib'
Making all in pysearpc
make[2]: Entering directory '/build/source/pysearpc'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/source/pysearpc'
Making all in demo
make[2]: Entering directory '/build/source/demo'
[libsearpc]: generating rpc header files
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python ../lib/searpc-codegen.py ../demo/rpc_table.py
loaded func_table from /build/source/demo/rpc_table.py
[libsearpc]: done
make  all-am
make[3]: Entering directory '/build/source/demo'
gcc -DHAVE_CONFIG_H -I. -I..    -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I../lib -g -O2 -c -o test-object.o test-object.c
gcc -DHAVE_CONFIG_H -I. -I..    -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include -I/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0 -I/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1/lib/glib-2.0/include -I../lib -g -O2 -c -o searpc-demo-server.o searpc-demo-server.c
In file included from [01m[Ksearpc-demo-server.c:12[m[K:
[01m[Ksearpc-demo-server.c:[m[K In function '[01m[Ksearpc_objlisttest[m[K':
[01m[Ktest-object.h:7:38:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Ktest_object_get_type[m[K'; did you mean '[01m[Kg_object_get_type[m[K'? [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
    7 | #define TEST_OBJECT_TYPE            ([01;31m[Ktest_object_get_type[m[K())
      |                                      [01;31m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Ksearpc-demo-server.c:43:39:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KTEST_OBJECT_TYPE[m[K'
   43 |         TestObject *obj=g_object_new ([01;36m[KTEST_OBJECT_TYPE[m[K, NULL);
      |                                       [01;36m[K^~~~~~~~~~~~~~~~[m[K
make[3]: *** [Makefile:428: searpc-demo-server.o] Error 1
make[3]: Leaving directory '/build/source/demo'
make[2]: *** [Makefile:351: all] Error 2
make[2]: Leaving directory '/build/source/demo'
make[1]: *** [Makefile:477: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:386: all] Error 2

```
## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11-xanmod1, NixOS, 25.05 (Warbler), 25.05.20241213.71a6392`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/djws0nzaa2g7xz9iv90ja8yxqddm37yy-source`
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368718
