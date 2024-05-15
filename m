From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Wed, 15 May 2024 20:55:05 +0000
Message-ID: <311770.c2113440745@nixpkgs.nixlore.dev>
In-Reply-To: <311770@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#issuecomment-2113440745
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais it seems I was misremembering the nature of the bug - without the unversioned patch, I get this on build:

```
error: builder for '/nix/store/979mi789mfdfzd2xrjh8nqhws5q51bs4-expect-5.45.4.drv' failed with exit code 2;
       last 25 log lines:
       > ^
       > exp_event.c:335:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C2x [-Wdeprecated-non-prototype]
       > exp_event_exit_real(interp)
       > ^
       > 15 warnings generated.
       > rm -f libexpect.so.1
       > clang -shared -o libexpect.so.1 exp_command.o expect.o exp_inter.o exp_regexp.o exp_tty.o exp_log.o exp_main_sub.o exp_pty.o exp_trap.o exp_strf.o exp_console.o exp_glob.o exp_win.o exp_clib.o exp_closetcl.o exp_memmove.o exp_tty_comm.o exp_chan.o Dbg.o pty_termios.o exp_select.o exp_event.o -lutil -lm -rpath /nix/store/fln0d0kdb2wnf0prf2fcbi5zy0wcgyp8-expect-5.45.4/lib -L/nix/store/34q2qrvmch594n0w8a5i3rdi7q7z9362-tcl-8.6.13/lib -ltclstub8.6
       > : libexpect.so.1
       > clang -DPACKAGE_NAME=\"expect\" -DPACKAGE_TARNAME=\"expect\" -DPACKAGE_VERSION=\"5.45.4\" -DPACKAGE_STRING=\"expect\ 5.45.4\" -DPACKAGE_BUGREPORT=\"\" -DPACKAGE_URL=\"\" -DBUILD_expect=/\*\*/ -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DHAVE_SYS_TIME_H=1 -DSTDC_HEADERS=1 -DNO_VALUES_H=1 -DHAVE_LIMITS_H=1 -DHAVE_SYS_PARAM_H=1 -DUSE_THREAD_ALLOC=1 -D_REENTRANT=1 -D_THREAD_SAFE=1 -DTCL_THREADS=1 -DMODULE_SCOPE=extern\ __attribute__\(\(__visibility__\(\"hidden\"\)\)\) -DTCL_WIDE_INT_IS_LONG=1 -DUSE_TCL_STUBS=1 -DUSE_TCL_STUBS=1 -DHAVE_SYS_SELECT_H=1 -DHAVE_SYS_FCNTL_H=1 -DRETSIGTYPE=void -DHAVE_SYS_TIME_H=1 -DTIME_WITH_SYS_TIME=1 -DHAVE_STRUCT_TM_TM_ZONE=1 -DHAVE_TM_ZONE=1 -DHAVE_GMTIME_R=1 -DHAVE_LOCALTIME_R=1 -DHAVE_TM_GMTOFF=1 -DNO_UNION_WAIT=1 -DHAVE_OPENPTY=1 -DSTTY_READS_STDOUT=1 -DHAVE_MEMMOVE=1 -DHAVE_SYSCONF=1 -DHAVE_STRFTIME=1 -DHAVE_STRCHR=1 -DHAVE_TIMEZONE=1 -DHAVE_SIGLONGJMP=1 -DHAVE_MEMCPY=1 -DWNOHANG_BACKUP_VALUE=1 -DSELECT_MASK_TYPE=fd_set -DRETSIGTYPE=void -DHAVE_TCSETATTR=1 -DPOSIX=1 -DHAVE_TERMIOS=1 -DHAVE_TIOCGWINSZ_IN_TERMIOS_H=1 -DHAVE_SV_TIMEZONE=1 -DHAVE_LONG_FILE_NAMES=1 -DTCL_DEBUGGER -DUSE_NON_CONST -DSCRIPTDIR=\"/nix/store/fln0d0kdb2wnf0prf2fcbi5zy0wcgyp8-expect-5.45.4/lib/expect5.45.4\" -DEXECSCRIPTDIR=\"/nix/store/fln0d0kdb2wnf0prf2fcbi5zy0wcgyp8-expect-5.45.4/lib/expect5.45.4\" -DSTTY_BIN=\"/nix/store/23l4dqky4ywywlsbma2ii6c7yl52cl0y-coreutils/bin/stty\" -DDFLT_STTY="\"sane\"" -I. -I"." -I"/nix/store/34q2qrvmch594n0w8a5i3rdi7q7z9362-tcl-8.6.13/include"    -pipe  -O2 -Wall -fPIC  -c `echo exp_main_exp.c` -o exp_main_exp.o
       > exp_main_exp.c:20:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C2x [-Wdeprecated-non-prototype]
       > main(argc, argv)
       > ^
       > 1 warning generated.
       > clang \
       >       -pipe  -O2 -Wall -fPIC  \
       >        \
       >   -o expect exp_main_exp.o \
       >     -L/build/expect5.45.4 -lexpect5454 \
       >   -L/nix/store/34q2qrvmch594n0w8a5i3rdi7q7z9362-tcl-8.6.13/lib -ltcl8.6 \
       >        -ldl  -lm \
       >    "-Wl,-rpath,/nix/store/fln0d0kdb2wnf0prf2fcbi5zy0wcgyp8-expect-5.45.4/lib" \
       >   -Wl,-rpath,/nix/store/fln0d0kdb2wnf0prf2fcbi5zy0wcgyp8-expect-5.45.4/lib/expect5.45.4:/nix/store/34q2qrvmch594n0w8a5i3rdi7q7z9362-tcl-8.6.13/lib
       > /nix/store/9jwffv1bqg56m7wksfv1658xlv5agq0c-binutils/bin/ld: cannot find -lexpect5454: No such file or directory
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       > make: *** [Makefile:391: expect] Error 1
```

I spent a solid hour trying to root cause this issue and as far as I can tell some combination of the original code being broken and the patches we've added clashing with the freebsd setup is producing this. I can't find any sort of way to patch this more generically and I can't find any sort of patch from the freebsd ports tree to help out.
