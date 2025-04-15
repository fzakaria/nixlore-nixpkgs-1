From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sooperlooper: unbreak, moderinize
Date: Tue, 15 Apr 2025 20:58:37 +0000
Message-ID: <398722.c2807491934@nixpkgs.nixlore.dev>
In-Reply-To: <398722@nixpkgs.nixlore.dev>
References: <398722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398722#issuecomment-2807491934
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```log
slconsole.cpp: In function 'int main(int, char**)':
slconsole.cpp:421:54: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  421 |     lo_server_add_method(osc_server, "/ctrl", "isf", ctrl_handler, NULL);
      |                                                      ^~~~~~~~~~~~
      |                                                      |
      |                                                      int (*)(const char*, const char*, lo_arg**, int, void*, void*)
In file included from /nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo.h:32,
                 from slconsole.cpp:32:
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
slconsole.cpp:424:57: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  424 |     lo_server_add_method(osc_server, "/pingack", "ssi", pingack_handler, NULL);
      |                                                         ^~~~~~~~~~~~~~~
      |                                                         |
      |                                                         int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
jack_audio_driver.cpp: In member function 'virtual SooperLooper::nframes_t SooperLooper::JackAudioDriver::get_input_port_latency(SooperLooper::port_id_t)':
jack_audio_driver.cpp:346:44: warning: 'jack_nframes_t jack_port_get_total_latency(jack_client_t*, jack_port_t*)' is deprecated [-Wdeprecated-declarations[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations]]
  346 |         return jack_port_get_total_latency (_jack, _input_ports[port-1]);
      |                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
...
make[3]: *** [Makefile:621: control_osc.o] Error 1
make[3]: Leaving directory '/build/source/src'
make[2]: *** [Makefile:658: all-recursive] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:428: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:367: all] Error 2
```
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/n710cimnipdd7nzi6hypww8s69pqxlll-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/nbz9w1lvmw4fcq2mgijd40fmm6f7rbn4-10-build_with_wx_32.patch
patching file src/gui/check_box.cpp
patching file src/gui/main_panel.cpp
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
patching script interpreter paths in ./autogen.sh
./autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/sh"

----------------------------------------------------------------------
Checking basic compilation tools ...

	pkg-config: found.
	autoconf: found.
	aclocal: found.
	automake: found.
	libtool: found.
	gettext: found.
	autopoint: found.

----------------------------------------------------------------------
linking autoconf macros to /build/source/aclocal ... 


----------------------------------------------------------------------
Bootstrapping makefiles etc.

Ignore any warnings about AC_TRY_RUN, AC_PROG_LEX, and AC_DEFINE ...

Building autoconf files for libs ...
configure.ac:4: warning: AM_INIT_AUTOMAKE: two- and three-arguments forms are deprecated.  For more info, see:
configure.ac:4: https://www.gnu.org/software/automake/manual/automake.html#Modernize-AM_005fINIT_005fAUTOMAKE-invocation
configure.ac:4: warning: AM_INIT_AUTOMAKE: two- and three-arguments forms are deprecated.
./lib/autoconf/general.m4:2434: AC_DIAGNOSE is expanded from...
aclocal.m4:139: AM_INIT_AUTOMAKE is expanded from...
configure.ac:4: the top level
configure.ac:8: warning: AC_OUTPUT should be used without arguments.
configure.ac:8: You should run autoupdate.
Building autoconf files for libs/pbd ...
configure.ac:24: warning: AM_INIT_AUTOMAKE: two- and three-arguments forms are deprecated.  For more info, see:
configure.ac:24: https://www.gnu.org/software/automake/manual/automake.html#Modernize-AM_005fINIT_005fAUTOMAKE-invocation
configure.ac:29: installing './compile'
configure.ac:5: installing './config.guess'
configure.ac:5: installing './config.sub'
configure.ac:24: installing './install-sh'
configure.ac:24: installing './missing'
Makefile.am: installing './depcomp'
configure.ac:7: warning: The macro 'AC_VALIDATE_CACHED_SYSTEM_TUPLE' is obsolete.
configure.ac:7: You should run autoupdate.
./lib/autoconf/general.m4:2089: AC_VALIDATE_CACHED_SYSTEM_TUPLE is expanded from...
configure.ac:7: the top level
configure.ac:24: warning: AM_INIT_AUTOMAKE: two- and three-arguments forms are deprecated.
./lib/autoconf/general.m4:2434: AC_DIAGNOSE is expanded from...
aclocal.m4:705: AM_INIT_AUTOMAKE is expanded from...
configure.ac:24: the top level
configure.ac:49: warning: The macro 'AC_LANG_CPLUSPLUS' is obsolete.
configure.ac:49: You should run autoupdate.
./lib/autoconf/c.m4:270: AC_LANG_CPLUSPLUS is expanded from...
configure.ac:49: the top level
configure.ac:164: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:164: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:164: the top level
configure.ac:169: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:169: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:169: the top level
configure.ac:178: warning: The macro 'AC_HEADER_STDC' is obsolete.
configure.ac:178: You should run autoupdate.
./lib/autoconf/headers.m4:663: AC_HEADER_STDC is expanded from...
configure.ac:178: the top level
configure.ac:186: warning: The macro 'AC_HEADER_TIME' is obsolete.
configure.ac:186: You should run autoupdate.
./lib/autoconf/headers.m4:702: AC_HEADER_TIME is expanded from...
configure.ac:186: the top level
configure.ac:190: warning: The macro 'AC_TYPE_SIGNAL' is obsolete.
configure.ac:190: You should run autoupdate.
./lib/autoconf/types.m4:805: AC_TYPE_SIGNAL is expanded from...
configure.ac:190: the top level
configure.ac:210: warning: AC_OUTPUT should be used without arguments.
configure.ac:210: You should run autoupdate.
Building autoconf files for libs/midi++ ...
configure.ac:29: warning: AM_INIT_AUTOMAKE: two- and three-arguments forms are deprecated.  For more info, see:
configure.ac:29: https://www.gnu.org/software/automake/manual/automake.html#Modernize-AM_005fINIT_005fAUTOMAKE-invocation
configure.ac:36: installing './compile'
configure.ac:4: installing './config.guess'
configure.ac:4: installing './config.sub'
configure.ac:29: installing './install-sh'
configure.ac:29: installing './missing'
Makefile.am:10: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
Makefile.am: installing './depcomp'
configure.ac:6: warning: The macro 'AC_VALIDATE_CACHED_SYSTEM_TUPLE' is obsolete.
configure.ac:6: You should run autoupdate.
./lib/autoconf/general.m4:2089: AC_VALIDATE_CACHED_SYSTEM_TUPLE is expanded from...
configure.ac:6: the top level
configure.ac:29: warning: AM_INIT_AUTOMAKE: two- and three-arguments forms are deprecated.
./lib/autoconf/general.m4:2434: AC_DIAGNOSE is expanded from...
aclocal.m4:705: AM_INIT_AUTOMAKE is expanded from...
configure.ac:29: the top level
configure.ac:48: warning: The macro 'AC_LANG_CPLUSPLUS' is obsolete.
configure.ac:48: You should run autoupdate.
./lib/autoconf/c.m4:270: AC_LANG_CPLUSPLUS is expanded from...
configure.ac:48: the top level
configure.ac:176: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:176: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:176: the top level
configure.ac:181: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:181: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:181: the top level
configure.ac:230: warning: The macro 'AC_HEADER_STDC' is obsolete.
configure.ac:230: You should run autoupdate.
./lib/autoconf/headers.m4:663: AC_HEADER_STDC is expanded from...
configure.ac:230: the top level
configure.ac:238: warning: The macro 'AC_TYPE_SIGNAL' is obsolete.
configure.ac:238: You should run autoupdate.
./lib/autoconf/types.m4:805: AC_TYPE_SIGNAL is expanded from...
configure.ac:238: the top level
configure.ac:248: warning: AC_OUTPUT should be used without arguments.
configure.ac:248: You should run autoupdate.
Building autoconf/automake files for the top level ...
configure.ac:27: warning: AM_INIT_AUTOMAKE: two- and three-arguments forms are deprecated.  For more info, see:
configure.ac:27: https://www.gnu.org/software/automake/manual/automake.html#Modernize-AM_005fINIT_005fAUTOMAKE-invocation
configure.ac:34: installing './compile'
configure.ac:5: installing './config.guess'
configure.ac:5: installing './config.sub'
configure.ac:7: warning: The macro 'AC_VALIDATE_CACHED_SYSTEM_TUPLE' is obsolete.
configure.ac:7: You should run autoupdate.
./lib/autoconf/general.m4:2089: AC_VALIDATE_CACHED_SYSTEM_TUPLE is expanded from...
configure.ac:7: the top level
configure.ac:27: warning: AM_INIT_AUTOMAKE: two- and three-arguments forms are deprecated.
./lib/autoconf/general.m4:2434: AC_DIAGNOSE is expanded from...
aclocal.m4:705: AM_INIT_AUTOMAKE is expanded from...
configure.ac:27: the top level
configure.ac:72: warning: The macro 'AC_LANG_CPLUSPLUS' is obsolete.
configure.ac:72: You should run autoupdate.
./lib/autoconf/c.m4:270: AC_LANG_CPLUSPLUS is expanded from...
configure.ac:72: the top level
configure.ac:185: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:185: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:185: the top level
configure.ac:190: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:190: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
configure.ac:190: the top level
configure.ac:357: warning: The macro 'AC_LANG_CPLUSPLUS' is obsolete.
configure.ac:357: You should run autoupdate.
./lib/autoconf/c.m4:270: AC_LANG_CPLUSPLUS is expanded from...
configure.ac:357: the top level
configure.ac:390: warning: AC_OUTPUT should be used without arguments.
configure.ac:390: You should run autoupdate.



----------------------------------------------------------------------
Bootstrapping is complete. 

You can now run:

    ./configure
    make
    make install


Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/rv6jckz8k4bl2fv17b5w40y2id8zdb2d-sooperlooper-1.7.8
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
checking for a BSD-compatible install... /nix/store/h5rn37dd6vfvr9xb0jq85sq8hf6xchry-coreutils-9.6/bin/install -c
checking whether build environment is sane... yes
/build/source/missing: Unknown `--is-lightweight' option
Try `/build/source/missing --help' for more information
configure: WARNING: 'missing' script is too old or missing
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
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking for g++ option to enable C++11 features... none needed
checking dependency style of g++... none
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking whether byte ordering is bigendian... no
checking whether g++ supports C++11 features with -std=c++11... yes
OPT_CXXFLAGS is set based on -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE
checking for ranlib... ranlib
checking for --with-macosx-sdk... 
checking for --with-macosx-version-min... yes
checking pkg-config is at least version 0.9.0... yes
checking for jack >= 0.80.0... yes
JACKLIBS is -L/nix/store/yvx8rgsylr7y9v44sxh4099l3ii7vhxr-libjack2-1.9.22/lib -ljack
checking for jack_client_open in -ljack... yes
checking for liblo >= 0.10... yes
checking for initscr in -lncurses... yes
checking for nodelay in -ltinfo... yes
checking for sigc++-2.0 >= 2.2.10... yes
checking for libxml-2.0 >= 2.5... yes
checking for sndfile >= 1.0.2... yes
checking for samplerate >= 0.0.13... yes
checking for rubberband >= 0.0.13... yes
checking for fftw3 >= 3.0... yes
WXCONFIG IS ""
checking for wx-config-2.6... no
checking for wxgtk2-2.5-config... no
checking for wxgtk2-2.4-config... no
checking for wxgtk-2.4-config... no
checking for wx-config... /nix/store/g7r69nciv8d0lrq56kh0dfbk5664nrm7-wxwidgets-3.2.7.1/bin/wx-config
checking for alsa/asoundlib.h... yes
checking for /System/Library/Frameworks/CoreMIDI.framework... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating src/gui/Makefile
config.status: creating version.h
config.status: creating config.h
config.status: executing depfiles commands
=== configuring in libs (/build/source/libs)
configure: running /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ./configure --disable-option-checking '--prefix=/nix/store/rv6jckz8k4bl2fv17b5w40y2id8zdb2d-sooperlooper-1.7.8'  '--disable-dependency-tracking' 'CC=gcc' 'CFLAGS=-fpermissive' 'CXX=g++' 'PKG_CONFIG=pkg-config' 'PKG_CONFIG_PATH=/nix/store/q8gwka9wkm6amdhqf922z2rq48ld6dac-file-5.46-dev/lib/pkgconfig:/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/lib/pkgconfig:/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/lib/pkgconfig:/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/lib/pkgconfig:/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/lib/pkgconfig:/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/lib/pkgconfig:/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/lib/pkgconfig:/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/lib/pkgconfig:/nix/store/sd53azq9cmycvrz1x7c5wnmbb8isz8jg-ncurses-6.5-dev/lib/pkgconfig:/nix/store/8a8c7khfdpiwbl7jc8lnwlpsbafq59vl-alsa-lib-1.2.13-dev/lib/pkgconfig:/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/lib/pkgconfig' --cache-file=/dev/null --srcdir=.
checking for a BSD-compatible install... /nix/store/h5rn37dd6vfvr9xb0jq85sq8hf6xchry-coreutils-9.6/bin/install -c
checking whether build environment is sane... yes
/build/source/missing: Unknown `--is-lightweight' option
Try `/build/source/missing --help' for more information
configure: WARNING: 'missing' script is too old or missing
checking for a race-free mkdir -p... /nix/store/h5rn37dd6vfvr9xb0jq85sq8hf6xchry-coreutils-9.6/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
=== configuring in pbd (/build/source/libs/pbd)
configure: running /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ./configure --disable-option-checking '--prefix=/nix/store/rv6jckz8k4bl2fv17b5w40y2id8zdb2d-sooperlooper-1.7.8'  '--disable-dependency-tracking' 'CC=gcc' 'CFLAGS=-fpermissive' 'CXX=g++' 'PKG_CONFIG=pkg-config' 'PKG_CONFIG_PATH=/nix/store/q8gwka9wkm6amdhqf922z2rq48ld6dac-file-5.46-dev/lib/pkgconfig:/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/lib/pkgconfig:/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/lib/pkgconfig:/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/lib/pkgconfig:/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/lib/pkgconfig:/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/lib/pkgconfig:/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/lib/pkgconfig:/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/lib/pkgconfig:/nix/store/sd53azq9cmycvrz1x7c5wnmbb8isz8jg-ncurses-6.5-dev/lib/pkgconfig:/nix/store/8a8c7khfdpiwbl7jc8lnwlpsbafq59vl-alsa-lib-1.2.13-dev/lib/pkgconfig:/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/lib/pkgconfig' --cache-file=/dev/null --srcdir=.
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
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
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking for g++ option to enable C++11 features... none needed
checking dependency style of g++... none
checking for ranlib... ranlib
checking whether g++ supports C++11 features with -std=c++11... yes
checking for --with-macosx-sdk... 
checking for --with-macosx-version-min... yes
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for sys/time.h... yes
checking for grep that handles long lines and -e... /nix/store/8i12gp78n1m9z794miwbsclgyyp5nm5s-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/8i12gp78n1m9z794miwbsclgyyp5nm5s-gnugrep-3.11/bin/grep -E
checking for fcntl.h... yes
checking for limits.h... yes
checking for sys/time.h... (cached) yes
checking for unistd.h... (cached) yes
checking for off_t... yes
checking for pid_t... yes
checking for working memcmp... yes
checking return type of signal handlers... void
checking for vprintf... yes
checking for library containing getmntent... none required
checking for regcomp... yes
checking for select... yes
checking for strdup... yes
checking for strerror... yes
checking for strtol... yes
checking for pthread_create in -lpthread... yes
checking pkg-config is at least version 0.9.0... yes
checking for libxml-2.0 >= 2.5... yes
checking for sigc++-2.0 >= 2.2.10... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating version.cc
config.status: creating pbd/Makefile
config.status: creating config.h
config.status: executing depfiles commands
=== configuring in midi++ (/build/source/libs/midi++)
configure: running /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ./configure --disable-option-checking '--prefix=/nix/store/rv6jckz8k4bl2fv17b5w40y2id8zdb2d-sooperlooper-1.7.8'  '--disable-dependency-tracking' 'CC=gcc' 'CFLAGS=-fpermissive' 'CXX=g++' 'PKG_CONFIG=pkg-config' 'PKG_CONFIG_PATH=/nix/store/q8gwka9wkm6amdhqf922z2rq48ld6dac-file-5.46-dev/lib/pkgconfig:/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/lib/pkgconfig:/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/lib/pkgconfig:/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/lib/pkgconfig:/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/lib/pkgconfig:/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/lib/pkgconfig:/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/lib/pkgconfig:/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/lib/pkgconfig:/nix/store/sd53azq9cmycvrz1x7c5wnmbb8isz8jg-ncurses-6.5-dev/lib/pkgconfig:/nix/store/8a8c7khfdpiwbl7jc8lnwlpsbafq59vl-alsa-lib-1.2.13-dev/lib/pkgconfig:/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/lib/pkgconfig' --cache-file=/dev/null --srcdir=.
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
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
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking for g++ option to enable C++11 features... none needed
checking dependency style of g++... none
checking whether g++ supports C++11 features with -std=c++11... yes
checking for ranlib... ranlib
CXXFLAGS is set based on -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE
checking for --with-macosx-sdk... 
checking for --with-macosx-version-min... yes
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for alsa/asoundlib.h... yes
checking for /System/Library/Frameworks/CoreMIDI.framework... no
checking pkg-config is at least version 0.9.0... yes
checking for sigc++-2.0 >= 2.2.10... yes
checking for grep that handles long lines and -e... /nix/store/8i12gp78n1m9z794miwbsclgyyp5nm5s-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/8i12gp78n1m9z794miwbsclgyyp5nm5s-gnugrep-3.11/bin/grep -E
checking for fcntl.h... yes
checking for unistd.h... (cached) yes
checking return type of signal handlers... void
checking for strdup... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating version.cc
config.status: creating midi++/Makefile
config.status: creating libmidi++.pc
config.status: creating libmidi++.spec
config.status: creating config.h
config.status: executing depfiles commands
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j19 SHELL=/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in libs
make[2]: Entering directory '/build/source/libs'
Making all in pbd
make[3]: Entering directory '/build/source/libs/pbd'
make  all-recursive
make[4]: Entering directory '/build/source/libs/pbd'
Making all in pbd
make[5]: Entering directory '/build/source/libs/pbd/pbd'
make[5]: Nothing to be done for 'all'.
make[5]: Leaving directory '/build/source/libs/pbd/pbd'
make[5]: Entering directory '/build/source/libs/pbd'
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o basename.o basename.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o dirname.o dirname.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o dmalloc.o dmalloc.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o ftw.o ftw.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o mountpoint.o mountpoint.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o pathscanner.o pathscanner.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o pool.o pool.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o pthread_utils.o pthread_utils.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o receiver.o receiver.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o textreceiver.o textreceiver.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o transmitter.o transmitter.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o undo.o undo.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o unescape.o unescape.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o version.o version.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I.     -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include  -c -o xml++.o xml++.cc
ftw.cc: In function 'int __ftw_core(const char*, void*, int, int, __ftw_modes)':
ftw.cc:87:9: warning: variable 'skip_entry' set but not used [-Wunused-but-set-variable[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable]]
   87 |     int skip_entry;
      |         ^~~~~~~~~~
rm -f libpbd.a
ar cru libpbd.a basename.o dirname.o dmalloc.o ftw.o mountpoint.o pathscanner.o pool.o pthread_utils.o receiver.o textreceiver.o transmitter.o undo.o unescape.o version.o xml++.o 
ar: `u' modifier ignored since `D' is the default (see `U')
ranlib libpbd.a
make[5]: Leaving directory '/build/source/libs/pbd'
make[4]: Leaving directory '/build/source/libs/pbd'
make[3]: Leaving directory '/build/source/libs/pbd'
Making all in midi++
make[3]: Entering directory '/build/source/libs/midi++'
make  all-recursive
make[4]: Entering directory '/build/source/libs/midi++'
Making all in midi++
make[5]: Entering directory '/build/source/libs/midi++/midi++'
make[5]: Nothing to be done for 'all'.
make[5]: Leaving directory '/build/source/libs/midi++/midi++'
make[5]: Entering directory '/build/source/libs/midi++'
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o fd_midiport.o fd_midiport.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o fifomidi.o fifomidi.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o midi.o midi.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o midichannel.o midichannel.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o midicontrollable.o midicontrollable.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o midifactory.o midifactory.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o midimanager.o midimanager.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o midiparser.o midiparser.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o midiport.o midiport.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o mmc.o mmc.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o mtc.o mtc.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o port_request.o port_request.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o version.o version.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I.    -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++  -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -c -o alsa_sequencer_midiport.o alsa_sequencer_midiport.cc
rm -f libmidipp.a
ar cru libmidipp.a fd_midiport.o fifomidi.o midi.o midichannel.o midicontrollable.o midifactory.o midimanager.o midiparser.o midiport.o mmc.o mtc.o port_request.o version.o alsa_sequencer_midiport.o  
ar: `u' modifier ignored since `D' is the default (see `U')
ranlib libmidipp.a
make[5]: Leaving directory '/build/source/libs/midi++'
make[4]: Leaving directory '/build/source/libs/midi++'
make[3]: Leaving directory '/build/source/libs/midi++'
make[3]: Entering directory '/build/source/libs'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/source/libs'
make[2]: Leaving directory '/build/source/libs'
Making all in src
make[2]: Entering directory '/build/source/src'
Making all in .
make[3]: Entering directory '/build/source/src'
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o sooperlooper.o sooperlooper.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o jack_audio_driver.o jack_audio_driver.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o engine.o engine.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o control_osc.o control_osc.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o looper.o looper.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o plugin.o plugin.cc
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o event.o event.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o midi_bridge.o midi_bridge.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o midi_bind.o midi_bind.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o audio_driver.o audio_driver.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o command_map.o command_map.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o filter.o filter.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o panner.o panner.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o utils.o utils.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o slconsole.o slconsole.cpp
g++ -std=c++11 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++ -c -o register_tool.o register_tool.cpp
plugin.cc: In function 'LoopChunk* beginMultiply(SooperLooperI*, LoopChunk*)':
plugin.cc:943:8: warning: unused variable 'prevstate' [-Wunused-variable[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable]]
  943 |    int prevstate = pLS->state;
      |        ^~~~~~~~~
plugin.cc: In function 'LoopChunk* transitionToNext(SooperLooperI*, LoopChunk*, int)':
plugin.cc:1518:17: warning: variable 'syncSamples' set but not used [-Wunused-but-set-variable[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable]]
 1518 |    unsigned int syncSamples = 0;
      |                 ^~~~~~~~~~~
plugin.cc: In function 'void runSooperLooper(LADSPA_Handle, long unsigned int)':
plugin.cc:1688:17: warning: variable 'pfBuffer' set but not used [-Wunused-but-set-variable[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable]]
 1688 |   LADSPA_Data * pfBuffer;
      |                 ^~~~~~~~
g++ -std=c++11 -I/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include -I/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include -I/nix/store/4a7xk99lhk9yq9hpda91sixgbq9v7lha-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/1794aqga2d30bxirbf48zj1ghzjbr5gn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/w29pinr805bw4r2xsd554wms20s98y3v-libsndfile-1.2.2-dev/include -I/nix/store/vg69v2pb9nfxmn0p571sg59584wjm4qj-libsamplerate-0.2.2-dev/include -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2   -I/nix/store/vdk85vsf6nbgckjzja61vq36037g5r39-rubberband-4.0.0/include -I/nix/store/9bgqbsggi9xycdsykn6nz62hjn1izmic-fftw-double-3.3.10-dev/include -g -O2 -D_REENTRANT -O2 -fomit-frame-pointer -pipe -Wall -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -I/build/source/libs/pbd -I/build/source/libs/midi++   -o slregister register_tool.o -L/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/lib -llo -lpthread 
slconsole.cpp: In function 'int do_control_change(char)':
slconsole.cpp:134:27: warning: ISO C++ forbids converting a string constant to 'char*' [-Wwrite-strings[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-write-strings]]
  134 |                 control = "dry";
      |                           ^~~~~
slconsole.cpp:141:27: warning: ISO C++ forbids converting a string constant to 'char*' [-Wwrite-strings[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-write-strings]]
  141 |                 control = "wet";
      |                           ^~~~~
slconsole.cpp:148:27: warning: ISO C++ forbids converting a string constant to 'char*' [-Wwrite-strings[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-write-strings]]
  148 |                 control = "feedback";
      |                           ^~~~~~~~~~
slconsole.cpp:155:27: warning: ISO C++ forbids converting a string constant to 'char*' [-Wwrite-strings[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-write-strings]]
  155 |                 control = "rate";
      |                           ^~~~~~
slconsole.cpp:162:27: warning: ISO C++ forbids converting a string constant to 'char*' [-Wwrite-strings[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-write-strings]]
  162 |                 control = "quantize";
      |                           ^~~~~~~~~~
slconsole.cpp:169:27: warning: ISO C++ forbids converting a string constant to 'char*' [-Wwrite-strings[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-write-strings]]
  169 |                 control = "round";
      |                           ^~~~~~~
slconsole.cpp:176:27: warning: ISO C++ forbids converting a string constant to 'char*' [-Wwrite-strings[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-write-strings]]
  176 |                 control = "rec_thresh";
      |                           ^~~~~~~~~~~~
slconsole.cpp:215:27: warning: zero-length gnu_printf format string [-Wformat-zero-length[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wformat-zero-length]]
  215 |         mvprintw (row, 0, "");
      |                           ^~
slconsole.cpp: In function 'int main(int, char**)':
slconsole.cpp:421:54: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  421 |     lo_server_add_method(osc_server, "/ctrl", "isf", ctrl_handler, NULL);
      |                                                      ^~~~~~~~~~~~
      |                                                      |
      |                                                      int (*)(const char*, const char*, lo_arg**, int, void*, void*)
In file included from /nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo.h:32,
                 from slconsole.cpp:32:
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
slconsole.cpp:424:57: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  424 |     lo_server_add_method(osc_server, "/pingack", "ssi", pingack_handler, NULL);
      |                                                         ^~~~~~~~~~~~~~~
      |                                                         |
      |                                                         int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
jack_audio_driver.cpp: In member function 'virtual SooperLooper::nframes_t SooperLooper::JackAudioDriver::get_input_port_latency(SooperLooper::port_id_t)':
jack_audio_driver.cpp:346:44: warning: 'jack_nframes_t jack_port_get_total_latency(jack_client_t*, jack_port_t*)' is deprecated [-Wdeprecated-declarations[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations]]
  346 |         return jack_port_get_total_latency (_jack, _input_ports[port-1]);
      |                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from jack_audio_driver.cpp:23:
/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include/jack/jack.h:1243:16: note: declared here
 1243 | jack_nframes_t jack_port_get_total_latency (jack_client_t *client,
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~
jack_audio_driver.cpp: In member function 'virtual SooperLooper::nframes_t SooperLooper::JackAudioDriver::get_output_port_latency(SooperLooper::port_id_t)':
jack_audio_driver.cpp:354:44: warning: 'jack_nframes_t jack_port_get_total_latency(jack_client_t*, jack_port_t*)' is deprecated [-Wdeprecated-declarations[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations]]
  354 |         return jack_port_get_total_latency (_jack, _output_ports[port-1]);
      |                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/c4gck3nc2cmnwd717fc88h0jj43721kw-libjack2-1.9.22-dev/include/jack/jack.h:1243:16: note: declared here
 1243 | jack_nframes_t jack_port_get_total_latency (jack_client_t *client,
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:621: slconsole.o] Error 1
make[3]: *** Waiting for unfinished jobs....
midi_bridge.cpp: In member function 'void SooperLooper::MidiBridge::parameter_changed(int, int, SooperLooper::Engine*)':
midi_bridge.cpp:884:21: warning: unused variable 'currstate' [-Wunused-variable[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable]]
  884 |                 int currstate = (int) engine->get_control_value(Event::State, instance);
      |                     ^~~~~~~~~
midi_bridge.cpp:887:23: warning: unused variable 'value' [-Wunused-variable[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable]]
  887 |                 float value = engine->get_control_value((Event::control_t)ctrl_id, instance);
      |                       ^~~~~
midi_bridge.cpp:880:14: warning: unused variable 'selected' [-Wunused-variable[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable]]
  880 |         bool selected = (selected_loop == instance || selected_loop == -1 || engine->loop_count()==1);
      |              ^~~~~~~~
sooperlooper.cpp:65:19: warning: ISO C++ forbids converting a string constant to 'char*' [-Wwrite-strings[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-write-strings]]
   65 | char *optstring = "c:l:j:p:m:t:U:S:D:L:qVh";
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~
midi_bridge.cpp: In member function 'void* SooperLooper::MidiBridge::clock_thread_entry()':
midi_bridge.cpp:764:31: warning: ignoring return value of 'ssize_t read(int, void*, size_t)' declared with attribute 'warn_unused_result' [-Wunused-result[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result]]
  764 |                         ::read(_clock_request_pipe[0], &buf, 1);
      |                         ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
sooperlooper.cpp:244:13: warning: 'void setup_signals()' defined but not used [-Wunused-function[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-function]]
  244 | static void setup_signals()
      |             ^~~~~~~~~~~~~
control_osc.cpp: In member function 'void SooperLooper::ControlOSC::register_callbacks()':
control_osc.cpp:148:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  148 |                 lo_server_add_method(serv, "/quit", "", ControlOSC::_quit_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
In file included from /nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo.h:32,
                 from control_osc.hpp:24,
                 from control_osc.cpp:30:
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:151:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  151 |                 lo_server_add_method(serv, "/ping", "ss", ControlOSC::_ping_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:152:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  152 |                 lo_server_add_method(serv, "/ping", "ssi", ControlOSC::_ping_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:155:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  155 |                 lo_server_add_method(serv, "/loop_add", "if", ControlOSC::_loop_add_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:156:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  156 |                 lo_server_add_method(serv, "/loop_add", "ifi", ControlOSC::_loop_add_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:159:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  159 |                 lo_server_add_method(serv, "/load_session", "sss", ControlOSC::_load_session_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:162:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  162 |                 lo_server_add_method(serv, "/save_session", "sss", ControlOSC::_save_session_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:163:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  163 |                 lo_server_add_method(serv, "/save_session", "sssi", ControlOSC::_save_session_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:166:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  166 |                 lo_server_add_method(serv, "/loop_del", "i", ControlOSC::_loop_del_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:169:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  169 |                 lo_server_add_method(serv, "/register", "ss", ControlOSC::_register_config_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:170:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  170 |                 lo_server_add_method(serv, "/unregister", "ss", ControlOSC::_unregister_config_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:172:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  172 |                 lo_server_add_method(serv, "/set", "sf", ControlOSC::_global_set_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:173:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  173 |                 lo_server_add_method(serv, "/get", "sss", ControlOSC::_global_get_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:176:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  176 |                 lo_server_add_method(serv, "/register_update", "sss", ControlOSC::_global_register_update_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:177:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  177 |                 lo_server_add_method(serv, "/unregister_update", "sss", ControlOSC::_global_unregister_update_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:178:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  178 |                 lo_server_add_method(serv, "/register_auto_update", "siss", ControlOSC::_global_register_auto_update_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:179:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  179 |                 lo_server_add_method(serv, "/unregister_auto_update", "sss", ControlOSC::_global_unregister_auto_update_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:183:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  183 |                 lo_server_add_method(serv, "/sl/-2/set", "sf", ControlOSC::_set_handler, new CommandInfo(this, -2, Event::type_global_control_change));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:186:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  186 |                 lo_server_add_method(serv, "/get_all_midi_bindings", "ss", ControlOSC::_midi_binding_handler,
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
  187 |                                      new MidiBindCommand(this, MidiBindCommand::GetAllBinding));
      |                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:190:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  190 |                 lo_server_add_method(serv, "/remove_midi_binding", "ss", ControlOSC::_midi_binding_handler,
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
  191 |                                      new MidiBindCommand(this, MidiBindCommand::RemoveBinding));
      |                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:194:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  194 |                 lo_server_add_method(serv, "/add_midi_binding", "ss", ControlOSC::_midi_binding_handler,
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
  195 |                                      new MidiBindCommand(this, MidiBindCommand::AddBinding));
      |                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:198:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  198 |                 lo_server_add_method(serv, "/clear_midi_bindings", "", ControlOSC::_midi_binding_handler,
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
  199 |                                      new MidiBindCommand(this, MidiBindCommand::ClearAllBindings));
      |                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:202:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  202 |                 lo_server_add_method(serv, "/load_midi_bindings", "ss", ControlOSC::_midi_binding_handler,
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
  203 |                                      new MidiBindCommand(this, MidiBindCommand::LoadBindings));
      |                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:206:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  206 |                 lo_server_add_method(serv, "/save_midi_bindings", "ss", ControlOSC::_midi_binding_handler,
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
  207 |                                      new MidiBindCommand(this, MidiBindCommand::SaveBindings));
      |                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:210:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  210 |                 lo_server_add_method(serv, "/learn_midi_binding", "ssss", ControlOSC::_midi_binding_handler,
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
  211 |                                      new MidiBindCommand(this, MidiBindCommand::LearnBinding));
      |                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:214:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  214 |                 lo_server_add_method(serv, "/get_next_midi_event", "ss", ControlOSC::_midi_binding_handler,
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
  215 |                                      new MidiBindCommand(this, MidiBindCommand::GetNextMidi));
      |                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:218:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  218 |                 lo_server_add_method(serv, "/cancel_midi_learn", "ss", ControlOSC::_midi_binding_handler,
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
  219 |                                      new MidiBindCommand(this, MidiBindCommand::CancelLearn));
      |                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:222:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  222 |                 lo_server_add_method(serv, "/cancel_get_next_midi", "ss", ControlOSC::_midi_binding_handler,
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
  223 |                                      new MidiBindCommand(this, MidiBindCommand::CancelGetNext));
      |                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:227:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  227 |                 lo_server_add_method(serv, "/sl/midi_start", NULL, ControlOSC::_midi_start_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:228:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  228 |                 lo_server_add_method(serv, "/sl/midi_stop", NULL, ControlOSC::_midi_stop_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:229:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  229 |                 lo_server_add_method(serv, "/sl/midi_tick", NULL, ControlOSC::_midi_tick_handler, this);
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp: In member function 'void SooperLooper::ControlOSC::on_loop_added(int, bool)':
control_osc.cpp:313:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  313 |                 lo_server_add_method(serv, tmpstr, "s", ControlOSC::_updown_handler, new CommandInfo(this, instance, Event::type_cmd_down));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:316:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  316 |                 lo_server_add_method(serv, tmpstr, "s", ControlOSC::_updown_handler, new CommandInfo(this, instance, Event::type_cmd_up));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:319:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  319 |                 lo_server_add_method(serv, tmpstr, "s", ControlOSC::_updown_handler, new CommandInfo(this, instance, Event::type_cmd_hit));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:322:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  322 |                 lo_server_add_method(serv, tmpstr, "s", ControlOSC::_updown_handler, new CommandInfo(this, instance, Event::type_cmd_upforce));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:325:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  325 |                 lo_server_add_method(serv, tmpstr, "sf", ControlOSC::_set_handler, new CommandInfo(this, instance, Event::type_control_change));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:328:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  328 |                 lo_server_add_method(serv, tmpstr, "sss", ControlOSC::_get_handler, new CommandInfo(this, instance, Event::type_control_request));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:332:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  332 |                 lo_server_add_method(serv, tmpstr, "sss", ControlOSC::_loadloop_handler, new CommandInfo(this, instance, Event::type_control_request));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:336:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  336 |                 lo_server_add_method(serv, tmpstr, "sssss", ControlOSC::_saveloop_handler, new CommandInfo(this, instance, Event::type_control_request));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:340:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  340 |                 lo_server_add_method(serv, tmpstr, "sss", ControlOSC::_register_update_handler, new CommandInfo(this, instance, Event::type_control_request));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:344:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  344 |                 lo_server_add_method(serv, tmpstr, "sss", ControlOSC::_unregister_update_handler, new CommandInfo(this, instance, Event::type_control_request));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:348:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  348 |                 lo_server_add_method(serv, tmpstr, "siss", ControlOSC::_register_auto_update_handler, new CommandInfo(this, instance, Event::type_control_request));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
control_osc.cpp:352:37: error: invalid conversion from 'int (*)(const char*, const char*, lo_arg**, int, void*, void*)' to 'lo_method_handler' {aka 'int (*)(const char*, const char*, lo_arg**, int, lo_message_*, void*)'} [-fpermissive[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive]]
  352 |                 lo_server_add_method(serv, tmpstr, "sss", ControlOSC::_unregister_auto_update_handler, new CommandInfo(this, instance, Event::type_control_request));
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     int (*)(const char*, const char*, lo_arg**, int, void*, void*)
/nix/store/aawhi1vczyj8iq2wsrp84vx54b42ghg9-liblo-0.32/include/lo/lo_lowlevel.h:876:72: note:   initializing argument 4 of 'lo_method_* lo_server_add_method(lo_server, const char*, const char*, lo_method_handler, const void*)'
  876 |                                const char *typespec, lo_method_handler h,
      |                                                      ~~~~~~~~~~~~~~~~~~^
engine.cpp: In member function 'int SooperLooper::Engine::generate_sync(SooperLooper::nframes_t, SooperLooper::nframes_t)':
engine.cpp:2630:27: warning: variable 'fragpos' set but not used [-Wunused-but-set-variable[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable]]
 2630 |                 nframes_t fragpos;
      |                           ^~~~~~~
engine.cpp:2631:35: warning: variable 'timestamp' set but not used [-Wunused-but-set-variable[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable]]
 2631 |                 MIDI::timestamp_t timestamp = 0;
      |                                   ^~~~~~~~~
make[3]: *** [Makefile:621: control_osc.o] Error 1
make[3]: Leaving directory '/build/source/src'
make[2]: *** [Makefile:658: all-recursive] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:428: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:367: all] Error 2
```
