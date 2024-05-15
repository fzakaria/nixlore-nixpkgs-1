From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: Fix build on FreeBSD native + cross
Date: Wed, 15 May 2024 06:18:05 +0000
Message-ID: <311761.c2111668011@nixpkgs.nixlore.dev>
In-Reply-To: <311761@nixpkgs.nixlore.dev>
References: <311761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311761#issuecomment-2111668011
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error while compiling bash-noninteractive static for bootstrap tools with the first configure flag removed:

```
error: builder for '/nix/store/lq6m48dxw21l9vamc3dbhr4k2ffxs68f-bash-x86_64-unknown-freebsd-5.2p26.drv' failed with exit code 2;
       last 25 log lines:
       >       | ^
       > 19 warnings generated.
       > rm -f bash
       > x86_64-unknown-freebsd-clang -L./builtins -L./lib/readline -L./lib/readline -L./lib/glob -L./lib/tilde  -L./lib/sh   -g -O2   -o bash shell.o eval.o y.tab.o general.o make_cmd.o print_cmd.o  dispose_cmd.o execute_cmd.o variables.o copy_cmd.o error.o expr.o flags.o jobs.o subst.o hashcmd.o hashlib.o mailcheck.o trap.o input.o unwind_prot.o pathexp.o sig.o test.o version.o alias.o array.o arrayfunc.o assoc.o braces.o bracecomp.o bashhist.o bashline.o  list.o stringlib.o locale.o findcmd.o redir.o pcomplete.o pcomplib.o syntax.o xmalloc.o signames.o -lbuiltins -lglob -lsh  -lhistory  -ltilde  lib/intl/libintl.a     -ldl
       > x86_64-unknown-freebsd-ld: error: duplicate symbol: getenv
       > >>> defined at getenv.c:52
       > >>>            getenv.o:(getenv) in archive ./lib/sh/libsh.a
       > >>> defined at getenv.o:(.text+0xC0) in archive /nix/store/aalnvnpkv3h9a4zslbh39h0jc5fs8jf2-libc-x86_64-unknown-freebsd-14.0.0/lib/libc.a
       >
       > x86_64-unknown-freebsd-ld: error: duplicate symbol: setenv
       > >>> defined at getenv.c:161
       > >>>            getenv.o:(setenv) in archive ./lib/sh/libsh.a
       > >>> defined at getenv.o:(.text+0x280) in archive /nix/store/aalnvnpkv3h9a4zslbh39h0jc5fs8jf2-libc-x86_64-unknown-freebsd-14.0.0/lib/libc.a
       >
       > x86_64-unknown-freebsd-ld: error: duplicate symbol: putenv
       > >>> defined at getenv.c:107
       > >>>            getenv.o:(putenv) in archive ./lib/sh/libsh.a
       > >>> defined at getenv.o:(.text+0xE90) in archive /nix/store/aalnvnpkv3h9a4zslbh39h0jc5fs8jf2-libc-x86_64-unknown-freebsd-14.0.0/lib/libc.a
       >
       > x86_64-unknown-freebsd-ld: error: duplicate symbol: unsetenv
       > >>> defined at getenv.c:213
       > >>>            getenv.o:(unsetenv) in archive ./lib/sh/libsh.a
       > >>> defined at getenv.o:(.text+0x12C0) in archive /nix/store/aalnvnpkv3h9a4zslbh39h0jc5fs8jf2-libc-x86_64-unknown-freebsd-14.0.0/lib/libc.a
       > clang: error: linker command failed with exit code 1 (use -v to see invocation)
       > make: *** [Makefile:595: bash] Error 1
       For full logs, run 'nix-store -l /nix/store/lq6m48dxw21l9vamc3dbhr4k2ffxs68f-bash-x86_64-unknown-freebsd-5.2p26.drv'.
error: 1 dependencies of derivation '/nix/store/1fpaqmif194ff1g1ql4iddf6cycx178v-x86_64-freebsd-bash.drv' failed to build
```
