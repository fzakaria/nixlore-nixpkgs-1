From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.bash
Date: Wed, 11 Sep 2024 20:07:53 +0000
Message-ID: <333338.c2344607154@nixpkgs.nixlore.dev>
In-Reply-To: <333338@nixpkgs.nixlore.dev>
References: <333338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333338#issuecomment-2344607154
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @theoparis Have you made any progress on this problem?
> 
> I encountered exactly the same problem when trying to cross-compile numpy for windows.
> 
> I tried to apply the [patches from the MSYS2 project](https://github.com/msys2/MSYS2-packages/tree/master/bash?rgh-link-date=2024-09-02T13%3A57%3A41Z), but now it fails with a [different error](https://github.com/matthiasdotsh/nixpkgs/commit/9ea290d973fafd5cf6262b2a0e5080c750f0081b).

`autoreconfHook` will fix that EDIT: but there will be infinite recursion, with `autoconf` too. EDIT EDIT: We can just use `stdenv.hostPlatform.isMinGW` conditionals

```diff
diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index e11f7f6ef324..d7587709da1e 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -3,6 +3,7 @@
 , buildPackages
 , fetchurl
 , updateAutotoolsGnuConfigScriptsHook
+, autoreconfHook
 , bison
 , util-linux
 
@@ -64,6 +65,7 @@ stdenv.mkDerivation rec {
     # Fix `pop_var_context: head of shell_variables not a function context`.
     ./fix-pop-var-context-error.patch
 
+  ] ++ (lib.optionals stdenv.hostPlatform.isMinGW) [
     # Add msys2 patches (modified to patch -p0):
     #  https://github.com/msys2/MSYS2-packages/tree/847a9ff46e305b4df188fdd134a1666d0c61c72c/bash
     ./0001-bash-4.4-cygwin.patch
@@ -109,6 +111,7 @@ stdenv.mkDerivation rec {
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook bison ]
     ++ lib.optional withDocs texinfo
+    ++ lib.optionals (stdenv.hostPlatform.isMinGW) [ autoreconfHook ]
     ++ lib.optional stdenv.hostPlatform.isDarwin stdenv.cc.bintools;
 
   buildInputs = lib.optional interactive readline;
```

Then 
```
bash-x86_64-w64-mingw32> autoheader: warning: missing template: AFS
bash-x86_64-w64-mingw32> autoheader: warning: Use AC_DEFINE([AFS], [], [Description])
bash-x86_64-w64-mingw32> autoheader: warning: missing template: ALIAS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: ALT_ARRAY_IMPLEMENTATION
bash-x86_64-w64-mingw32> autoheader: warning: missing template: ARITH_FOR_COMMAND
bash-x86_64-w64-mingw32> autoheader: warning: missing template: ARRAY_VARS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: BANG_HISTORY
bash-x86_64-w64-mingw32> autoheader: warning: missing template: BRACE_EXPANSION
bash-x86_64-w64-mingw32> autoheader: warning: missing template: CAN_REDEFINE_GETENV
bash-x86_64-w64-mingw32> autoheader: warning: missing template: CASEMOD_ATTRS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: CASEMOD_EXPANSIONS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: COMMAND_TIMING
bash-x86_64-w64-mingw32> autoheader: warning: missing template: COND_COMMAND
bash-x86_64-w64-mingw32> autoheader: warning: missing template: COND_REGEXP
bash-x86_64-w64-mingw32> autoheader: warning: missing template: COPROCESS_SUPPORT
bash-x86_64-w64-mingw32> autoheader: warning: missing template: DEBUGGER
bash-x86_64-w64-mingw32> autoheader: warning: missing template: DEFAULT_ECHO_TO_XPG
bash-x86_64-w64-mingw32> autoheader: warning: missing template: DEFAULT_MAIL_DIRECTORY
bash-x86_64-w64-mingw32> autoheader: warning: missing template: DEV_FD_PREFIX
bash-x86_64-w64-mingw32> autoheader: warning: missing template: DEV_FD_STAT_BROKEN
bash-x86_64-w64-mingw32> autoheader: warning: missing template: DIRCOMPLETE_EXPAND_DEFAULT
bash-x86_64-w64-mingw32> autoheader: warning: missing template: DISABLED_BUILTINS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: DPAREN_ARITHMETIC
bash-x86_64-w64-mingw32> autoheader: warning: missing template: DUP2_BROKEN
bash-x86_64-w64-mingw32> autoheader: warning: missing template: EXTENDED_GLOB
bash-x86_64-w64-mingw32> autoheader: warning: missing template: EXTGLOB_DEFAULT
bash-x86_64-w64-mingw32> autoheader: warning: missing template: FIONREAD_IN_SYS_IOCTL
bash-x86_64-w64-mingw32> autoheader: warning: missing template: FUNCTION_IMPORT
bash-x86_64-w64-mingw32> autoheader: warning: missing template: GETCWD_BROKEN
bash-x86_64-w64-mingw32> autoheader: warning: missing template: GLOBASCII_DEFAULT
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_BSD_SIGNALS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_DEV_FD
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_DEV_STDIN
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_GETPW_DECLS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_HASH_BANG_EXEC
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_LIBSOCKET
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_MBRLEN
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_MBSCMP
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_MBSNRTOWCS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_MBSRTOWCS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_MBSTATE_T
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_MKFIFO
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_POSIX_SIGNALS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_POSIX_SIGSETJMP
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_PRINTF_A_FORMAT
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_QUAD_T
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_SETOSTYPE
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_SOCKLEN_T
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_STD_PUTENV
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_STD_UNSETENV
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_STRSIGNAL
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_STRUCT_TIMESPEC
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_STRUCT_TIMEZONE
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_SYS_ERRLIST
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_SYS_RESOURCE_H
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_SYS_SIGLIST
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_TIMEVAL
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_UNDER_SYS_SIGLIST
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_USG_SIGHOLD
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_WAIT3
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_WCSCOLL
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_WCSDUP
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_WCTYPE
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HAVE_WCWIDTH
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HELP_BUILTIN
bash-x86_64-w64-mingw32> autoheader: warning: missing template: HISTORY
bash-x86_64-w64-mingw32> autoheader: warning: missing template: JOB_CONTROL
bash-x86_64-w64-mingw32> autoheader: warning: missing template: JOB_CONTROL_MISSING
bash-x86_64-w64-mingw32> autoheader: warning: missing template: MEMSCRAMBLE
bash-x86_64-w64-mingw32> autoheader: warning: missing template: MKFIFO_MISSING
bash-x86_64-w64-mingw32> autoheader: warning: missing template: MUST_REINSTALL_SIGHANDLERS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: NAMED_PIPES_MISSING
bash-x86_64-w64-mingw32> autoheader: warning: missing template: NETWORK_REDIRECTIONS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: NO_MULTIBYTE_SUPPORT
bash-x86_64-w64-mingw32> autoheader: warning: missing template: OPENDIR_NOT_ROBUST
bash-x86_64-w64-mingw32> autoheader: warning: missing template: PGRP_PIPE
bash-x86_64-w64-mingw32> autoheader: warning: missing template: PROCESS_SUBSTITUTION
bash-x86_64-w64-mingw32> autoheader: warning: missing template: PROGRAMMABLE_COMPLETION
bash-x86_64-w64-mingw32> autoheader: warning: missing template: PROMPT_STRING_DECODE
bash-x86_64-w64-mingw32> autoheader: warning: missing template: PTHREAD_H_DEFINES_STRUCT_TIMESPEC
bash-x86_64-w64-mingw32> autoheader: warning: missing template: PUSHD_AND_POPD
bash-x86_64-w64-mingw32> autoheader: warning: missing template: READLINE
bash-x86_64-w64-mingw32> autoheader: warning: missing template: RESTRICTED_SHELL
bash-x86_64-w64-mingw32> autoheader: warning: missing template: RLIMIT_NEEDS_KERNEL
bash-x86_64-w64-mingw32> autoheader: warning: missing template: RLIMTYPE
bash-x86_64-w64-mingw32> autoheader: warning: missing template: SELECT_COMMAND
bash-x86_64-w64-mingw32> autoheader: warning: missing template: SPEED_T_IN_SYS_TYPES
bash-x86_64-w64-mingw32> autoheader: warning: missing template: STRCOLL_BROKEN
bash-x86_64-w64-mingw32> autoheader: warning: missing template: STRICT_POSIX
bash-x86_64-w64-mingw32> autoheader: warning: missing template: STRTOLD_BROKEN
bash-x86_64-w64-mingw32> autoheader: warning: missing template: STRUCT_WINSIZE_IN_SYS_IOCTL
bash-x86_64-w64-mingw32> autoheader: warning: missing template: STRUCT_WINSIZE_IN_TERMIOS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: SVR4
bash-x86_64-w64-mingw32> autoheader: warning: missing template: SVR4_2
bash-x86_64-w64-mingw32> autoheader: warning: missing template: SVR5
bash-x86_64-w64-mingw32> autoheader: warning: missing template: SYS_TIME_H_DEFINES_STRUCT_TIMESPEC
bash-x86_64-w64-mingw32> autoheader: warning: missing template: TERMIOS_LDISC
bash-x86_64-w64-mingw32> autoheader: warning: missing template: TERMIO_LDISC
bash-x86_64-w64-mingw32> autoheader: warning: missing template: TIME_H_DEFINES_STRUCT_TIMESPEC
bash-x86_64-w64-mingw32> autoheader: warning: missing template: TIOCSTAT_IN_SYS_IOCTL
bash-x86_64-w64-mingw32> autoheader: warning: missing template: TRANSLATABLE_STRINGS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: ULIMIT_MAXFDS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: UNDER_SYS_SIGLIST_DECLARED
bash-x86_64-w64-mingw32> autoheader: warning: missing template: UNUSABLE_RT_SIGNALS
bash-x86_64-w64-mingw32> autoheader: warning: missing template: USING_BASH_MALLOC
bash-x86_64-w64-mingw32> autoheader: warning: missing template: WCONTINUED_BROKEN
bash-x86_64-w64-mingw32> autoheader: warning: missing template: clock_t
bash-x86_64-w64-mingw32> autoheader: warning: missing template: sig_atomic_t
bash-x86_64-w64-mingw32> autoheader: warning: missing template: sigset_t
bash-x86_64-w64-mingw32> autoheader: warning: missing template: socklen_t
```
