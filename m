From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dict
Date: Sat, 28 Dec 2024 18:42:13 +0000
Message-ID: <368885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368885
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. set `services.dictd.enable=true`
2. `nixos-rebuild`

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ca4m044jarwnm3skjslnji8x48n8gp7b-dictd-1.13.1.tar.gz
source root is dictd-1.13.1
setting SOURCE_DATE_EPOCH to timestamp 1637762253 of file dictd-1.13.1/configure
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching file Makefile.in
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/sh"
configure flags: --prefix=/nix/store/ac83l3z3w2paqq6k2yk1i8rh1g5nqn7a-dictd-1.13.1 --datadir=/run/current-system/sw/share/dictd --sysconfdir=/etc
Configuring for dict
.
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking how to run the C preprocessor... gcc -E
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking for library containing strerror... none required
checking for dlopen in -lc... yes
Checking for programs
checking for gawk... gawk
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
checking for ranlib... ranlib
checking whether make sets $(MAKE)... yes
checking for bison... bison -y
checking for flex... flex
checking lex output file root... lex.yy
checking lex library... -lfl
checking whether yytext is a pointer... yes
checking for libtool... libtool
checking for gnroff... no
checking for nroff... no
checking for groff... no
checking for troff... no
checking for col... no
checking for cat... cat
checking for expand... expand
.
Checking for libraries
checking for maa_shutdown in -lmaa... yes
checking for grep that handles long lines and -e... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for getnameinfo in -lc... yes
checking for inet_ntop in -lc... yes
.
Checking for header files
checking for ANSI C header files... (cached) yes
checking whether time.h and sys/time.h may both be included... yes
checking dlfcn.h usability... yes
checking dlfcn.h presence... yes
checking for dlfcn.h... yes
checking zlib.h usability... yes
checking zlib.h presence... yes
checking for zlib.h... yes
.
Checking for system constants
checking for an ANSI C-conforming const... yes
checking for inline... inline
.
Checking for library functions
checking for dlopen... yes
checking for daemon... yes
checking for size_t... yes
checking for working alloca.h... yes
checking for alloca... yes
checking for setenv... yes
checking for putenv... yes
checking for strlcpy... yes
checking for strlcat... yes
.
Making output files
configure: creating ./config.status
config.status: creating Makefile
config.status: WARNING:  'Makefile.in' seems to ignore the --datarootdir setting
config.status: creating doc/Makefile
config.status: creating dictdplugin-config
config.status: WARNING:  'dictdplugin-config.in' seems to ignore the --datarootdir setting
config.status: creating dictl
config.status: creating colorit
config.status: creating dictunformat
config.status: creating dictfmt_index2suffix
config.status: creating dictfmt_index2word
config.status: creating examples/dictd_popen.conf
config.status: creating colorit.1
config.status: creating dict.1
config.status: creating dictfmt.1
config.status: creating dictfmt_index2suffix.1
config.status: creating dictfmt_index2word.1
config.status: creating dictl.1
config.status: creating dict_lookup.1
config.status: creating dictunformat.1
config.status: creating dictzip.1
config.status: creating dictd.8
config.status: creating test/dictd_test
config.status: creating test/dictzip_test
config.status: creating config.h


plugin support:  native
 enabled plugins: 


Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j8 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
flex  -oclientscan.c clientscan.l
bison -y -tdv clientparse.y; \
    cmp -s y.tab.h clientparse.h || mv y.tab.h clientparse.h; \
    cmp -s y.tab.c clientparse.c || mv y.tab.c clientparse.c; \
    rm -f y.tab.h y.tab.c
bison -y -tdv clientparse.y; \
    cmp -s y.tab.h clientparse.h || mv y.tab.h clientparse.h; \
    cmp -s y.tab.c clientparse.c || mv y.tab.c clientparse.c; \
    rm -f y.tab.h y.tab.c
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
md5.c: In function 'MD5Final':
md5.c:148:26: warning: argument to 'sizeof' in 'memset' call is the same expression as the destination; did you mean to dereference it? [-Wsizeof-pointer-memaccess]
  148 |     memset(ctx, 0, sizeof(ctx));        /* In case it's sensitive */
      |                          ^
mv: cannot stat 'y.tab.h': No such file or directory
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
mv: cannot stat 'y.tab.c': No such file or directory
md5.c: In function 'MD5Update':
md5.c:87:9: warning: 'MD5Transform' reading 128 bytes from a region of size 64 [-Wstringop-overread]
   87 |         MD5Transform(ctx->buf, (uint32 *) ctx->in);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
md5.c:87:9: note: referencing argument 2 of type 'const uint32[16]' {aka 'const long unsigned int[16]'}
md5.c:170:6: note: in a call to function 'MD5Transform'
  170 | void MD5Transform(uint32 buf[4], uint32 const in[16])
      |      ^~~~~~~~~~~~
md5.c:96:9: warning: 'MD5Transform' reading 128 bytes from a region of size 64 [-Wstringop-overread]
   96 |         MD5Transform(ctx->buf, (uint32 *) ctx->in);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
md5.c:96:9: note: referencing argument 2 of type 'const uint32[16]' {aka 'const long unsigned int[16]'}
md5.c:170:6: note: in a call to function 'MD5Transform'
  170 | void MD5Transform(uint32 buf[4], uint32 const in[16])
      |      ^~~~~~~~~~~~
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
md5.c: In function 'MD5Final':
md5.c:131:9: warning: 'MD5Transform' reading 128 bytes from a region of size 64 [-Wstringop-overread]
  131 |         MD5Transform(ctx->buf, (uint32 *) ctx->in);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
md5.c:131:9: note: referencing argument 2 of type 'const uint32[16]' {aka 'const long unsigned int[16]'}
md5.c:170:6: note: in a call to function 'MD5Transform'
  170 | void MD5Transform(uint32 buf[4], uint32 const in[16])
      |      ^~~~~~~~~~~~
md5.c:145:5: warning: 'MD5Transform' reading 128 bytes from a region of size 64 [-Wstringop-overread]
  145 |     MD5Transform(ctx->buf, (uint32 *) ctx->in);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
md5.c:145:5: note: referencing argument 2 of type 'const uint32[16]' {aka 'const long unsigned int[16]'}
md5.c:170:6: note: in a call to function 'MD5Transform'
  170 | void MD5Transform(uint32 buf[4], uint32 const in[16])
      |      ^~~~~~~~~~~~
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
bison -y -tdv servparse.y; \
    cmp -s y.tab.h servparse.h || mv y.tab.h servparse.h; \
    cmp -s y.tab.c servparse.c || mv y.tab.c servparse.c; \
    rm -f y.tab.h y.tab.c
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
flex  servscan.l && mv lex.yy.c servscan.c
bison -y -tdv servparse.y; \
    cmp -s y.tab.h servparse.h || mv y.tab.h servparse.h; \
    cmp -s y.tab.c servparse.c || mv y.tab.c servparse.c; \
    rm -f y.tab.h y.tab.c
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
parse.c: In function 'prs_file':
parse.c:98:23: warning: variable 'extra_options' set but not used [-Wunused-but-set-variable]
   98 |    static const char *extra_options = "";
      |                       ^~~~~~~~~~~~~
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
dict.c: In function 'main':
dict.c:1533:16: warning: this 'if' clause does not guard... [-Wmisleading-indentation]
 1533 |                if (function == MATCH) offset = atoi(s); ++state; s=p+1; break;
      |                ^~
dict.c:1533:57: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'if'
 1533 |                if (function == MATCH) offset = atoi(s); ++state; s=p+1; break;
      |                                                         ^~
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
dict.c:1333:23: warning: variable 'offset' set but not used [-Wunused-but-set-variable]
 1333 |    int                offset      = 0;
      |                       ^~~~~~
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
daemon.c: In function 'daemon_log':
daemon.c:134:7: warning: this 'if' clause does not guard... [-Wmisleading-indentation]
  134 |       if (!flg_test(LOG_STATS))    return; marker = 'I'; break;
      |       ^~
daemon.c:134:44: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'if'
  134 |       if (!flg_test(LOG_STATS))    return; marker = 'I'; break;
      |                                            ^~~~~~
daemon.c:136:7: warning: this 'if' clause does not guard... [-Wmisleading-indentation]
  136 |       if (!flg_test(LOG_SERVER))   return; marker = 'I'; break;
      |       ^~
daemon.c:136:44: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'if'
  136 |       if (!flg_test(LOG_SERVER))   return; marker = 'I'; break;
      |                                            ^~~~~~
daemon.c:138:7: warning: this 'if' clause does not guard... [-Wmisleading-indentation]
  138 |       if (!flg_test(LOG_CLIENT))   return; marker = 'C'; break;
      |       ^~
daemon.c:138:44: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'if'
  138 |       if (!flg_test(LOG_CLIENT))   return; marker = 'C'; break;
      |                                            ^~~~~~
daemon.c:140:7: warning: this 'if' clause does not guard... [-Wmisleading-indentation]
  140 |       if (!flg_test(LOG_CONNECT))  return; marker = 'K'; break;
      |       ^~
daemon.c:140:44: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'if'
  140 |       if (!flg_test(LOG_CONNECT))  return; marker = 'K'; break;
      |                                            ^~~~~~
daemon.c:142:7: warning: this 'if' clause does not guard... [-Wmisleading-indentation]
  142 |       if (!flg_test(LOG_FOUND))    return; marker = 'D'; break;
      |       ^~
daemon.c:142:44: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'if'
  142 |       if (!flg_test(LOG_FOUND))    return; marker = 'D'; break;
      |                                            ^~~~~~
daemon.c:144:7: warning: this 'if' clause does not guard... [-Wmisleading-indentation]
  144 |       if (!flg_test(LOG_FOUND))    return; marker = 'M'; break;
      |       ^~
daemon.c:144:44: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'if'
  144 |       if (!flg_test(LOG_FOUND))    return; marker = 'M'; break;
      |                                            ^~~~~~
daemon.c:146:7: warning: this 'if' clause does not guard... [-Wmisleading-indentation]
  146 |       if (!flg_test(LOG_NOTFOUND)) return; marker = 'N'; break;
      |       ^~
daemon.c:146:44: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'if'
  146 |       if (!flg_test(LOG_NOTFOUND)) return; marker = 'N'; break;
      |                                            ^~~~~~
daemon.c:148:7: warning: this 'if' clause does not guard... [-Wmisleading-indentation]
  148 |       if (!flg_test(LOG_COMMAND))  return; marker = 'T'; break;
      |       ^~
daemon.c:148:44: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'if'
  148 |       if (!flg_test(LOG_COMMAND))  return; marker = 'T'; break;
      |                                            ^~~~~~
daemon.c:150:7: warning: this 'if' clause does not guard... [-Wmisleading-indentation]
  150 |       if (!flg_test(LOG_AUTH))     return; marker = 'A'; break;
      |       ^~
daemon.c:150:44: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'if'
  150 |       if (!flg_test(LOG_AUTH))     return; marker = 'A'; break;
      |                                            ^~~~~~
daemon.c: In function 'dict_daemon':
daemon.c:1507:20: warning: unused variable 'h' [-Wunused-variable]
 1507 |    struct hostent *h;
      |                    ^
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
lev.h: In function 'dict_search_lev_utf8':
index.c:1388:12: warning: unused variable 'tmp' [-Wunused-variable]
 1388 |       char tmp;
      |            ^~~
lev.h:130:4: note: in expansion of macro 'LEV_VARS'
  130 |    LEV_VARS
      |    ^~~~~~~~
In file included from index.c:1390:
lev.h:121:16: warning: unused variable 'datum' [-Wunused-variable]
  121 |    dictWord   *datum;
      |                ^~~~~
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
mv: cannot stat 'y.tab.h': No such file or directory
mv: cannot stat 'y.tab.c': No such file or directory
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
dict.c: In function 'client_get_banner.part.0':
dict.c:1242:18: warning: '%s' directive output may be truncated writing up to 2047 bytes into a region of size 255 [-Wformat-truncation=]
 1230 |    return buffer;
      |           ~~~~~~  
......
 1242 |              "%s %s/rf on %s %s", err_program_name (), id_string (),
      |                  ^~
In file included from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/stdio.h:970,
                 from dictP.h:158,
                 from dict.h:24,
                 from dict.c:21:
In function 'snprintf',
    inlined from 'client_get_banner.part.0' at dict.c:1241:4:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:10: note: '__builtin___snprintf_chk' output 10 or more bytes (assuming 2185) into a de>
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
dictzip.c: In function 'id_string':
dictzip.c:331:17: warning: variable 'pt' set but not used [-Wunused-but-set-variable]
  331 |    char        *pt;
      |                 ^~
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
libtool --tag=CC --mode=compile gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUG>
libtool: compile:  gcc -c -DHAVE_CONFIG_H -g -O2 -Wall -Wwrite-strings -Wcast-align -Wmissing-prototypes -Wshadow -Wnested-externs -Waggregate-return -DUSE_PLUGIN -DDICT_PLU>
dictfmt.c: In function 'set_utf8bit_mode':
dictfmt.c:875:8: warning: variable 'ascii_mode' set but not used [-Wunused-but-set-variable]
  875 |    int ascii_mode;
      |        ^~~~~~~~~~
y.tab.c: In function 'yyparse':
y.tab.c:1054:16: error: implicit declaration of function 'yylex' [-Wimplicit-function-declaration]
y.tab.c:1054:16: warning: nested extern declaration of 'yylex' [-Wnested-externs]
y.tab.c:1240:7: error: implicit declaration of function 'yyerror'; did you mean 'YYerror'? [-Wimplicit-function-declaration]
y.tab.c:1240:7: warning: nested extern declaration of 'yyerror' [-Wnested-externs]
dictfmt.c: In function 'main':
dictfmt.c:1503:13: warning: ignoring return value of 'fgets' declared with attribute 'warn_unused_result' [-Wunused-result]
 1503 |             fgets (buffer,BSIZE-1,stdin); /* empty line */
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
dictfmt.c:1504:13: warning: ignoring return value of 'fgets' declared with attribute 'warn_unused_result' [-Wunused-result]
 1504 |             fgets (buffer,BSIZE-1,stdin);
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
make: *** [Makefile:120: clientparse.o] Error 1
make: *** Waiting for unfinished jobs....
dictd.c: In function 'set_locale_and_flags':
dictd.c:1389:8: warning: variable 'ascii_mode' set but not used [-Wunused-but-set-variable]
 1389 |    int ascii_mode;
      |        ^~~~~~~~~~
dictd.c: In function 'main':
dictd.c:1710:7: warning: ignoring return value of 'daemon' declared with attribute 'warn_unused_result' [-Wunused-result]
 1710 |       daemon (0, 1);
      |       ^~~~~~~~~~~~~
dictd.c: In function 'release_root_privileges':
dictd.c:1273:10: warning: ignoring return value of 'setgid' declared with attribute 'warn_unused_result' [-Wunused-result]
 1273 |          setgid(pwd->pw_gid);
      |          ^~~~~~~~~~~~~~~~~~~
dictd.c:1275:10: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 1275 |          setuid(pwd->pw_uid);
      |          ^~~~~~~~~~~~~~~~~~~
dictd.c:1277:10: warning: ignoring return value of 'setgid' declared with attribute 'warn_unused_result' [-Wunused-result]
 1277 |          setgid(pwd->pw_gid);
      |          ^~~~~~~~~~~~~~~~~~~
dictd.c:1279:10: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 1279 |          setuid(pwd->pw_uid);
      |          ^~~~~~~~~~~~~~~~~~~
dictd.c:1281:10: warning: ignoring return value of 'setgid' declared with attribute 'warn_unused_result' [-Wunused-result]
 1281 |          setgid(GID_NOGROUP);
      |          ^~~~~~~~~~~~~~~~~~~
dictd.c:1283:10: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 1283 |          setuid(UID_NOBODY);
      |          ^~~~~~~~~~~~~~~~~~
dictd.c: In function 'reopen_012':
dictd.c:1474:4: warning: ignoring return value of 'dup' declared with attribute 'warn_unused_result' [-Wunused-result]
 1474 |    dup (fd);
      |    ^~~~~~~~
dictd.c:1475:4: warning: ignoring return value of 'dup' declared with attribute 'warn_unused_result' [-Wunused-result]
 1475 |    dup (fd);
      |    ^~~~~~~~
dictd.c:1476:4: warning: ignoring return value of 'dup' declared with attribute 'warn_unused_result' [-Wunused-result]
 1476 |    dup (fd);
      |    ^~~~~~~~
dictd.c: At top level:
dictd.c:346:13: warning: 'unblock_signals' defined but not used [-Wunused-function]
  346 | static void unblock_signals (void)
      |             ^~~~~~~~~~~~~~~
dictd.c:335:13: warning: 'block_signals' defined but not used [-Wunused-function]
  335 | static void block_signals (void)
      |             ^~~~~~~~~~~~~
dictd.c: In function 'dict_get_banner.part.0':
dictd.c:1155:7: warning: '%s' directive output may be truncated writing up to 10239 bytes into a region of size 255 [-Wformat-truncation=]
 1138 |    return buffer;
      |           ~~~~~~
......
 1155 |       "%s %s", err_program_name(), id_string () );
      |       ^~~~~~~
In file included from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/stdio.h:970,
                 from dictP.h:158,
                 from dictd.h:25,
                 from dictd.c:21:
In function 'snprintf',
    inlined from 'dict_get_banner.part.0' at dictd.c:1153:4:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:10: note: '__builtin___snprintf_chk' output 2 or more bytes (assuming 10241) into a de>
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
dictd.c: In function 'dict_get_banner.part.0':
dictd.c:1160:7: warning: '%s' directive output may be truncated writing up to 10239 bytes into a region of size 255 [-Wformat-truncation=]
 1138 |    return buffer;
      |           ~~~~~~
......
 1160 |       "%s %s/rf on %s %s", err_program_name(), id_string (),
      |       ^~~~~~~~~~~~~~~~~~~
In function 'snprintf',
    inlined from 'dict_get_banner.part.0' at dictd.c:1158:4:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:10: note: '__builtin___snprintf_chk' output 10 or more bytes (assuming 10377) into a d>
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
index.c: In function 'dict_search_suffix':
index.c:1509:7: warning: '__builtin___strcpy_chk' writing one too many bytes into a region of a size that depends on 'strlen' [-Wstringop-overflow=]
 1509 |       strcpy (buf, word);
      |       ^
In file included from dictP.h:49,
                 from index.c:21:
index.c:1508:22: note: destination object of size [0, 9223372036854775805] allocated by '__builtin_alloca'
 1508 |       buf = (char *) alloca (strlen (word));
      |                      ^~~~~~
index.c: In function 'dict_search_last':
index.c:1553:7: warning: '__builtin___strcpy_chk' writing one too many bytes into a region of a size that depends on 'strlen' [-Wstringop-overflow=]
 1553 |       strcpy (buf, word);
      |       ^
index.c:1552:22: note: destination object of size [0, 9223372036854775805] allocated by '__builtin_alloca'
 1552 |       buf = (char *) alloca (strlen (word));
      |                      ^~~~~~
```
## Additional context

--

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241227.634fd46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@sikmir

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368885
