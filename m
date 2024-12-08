From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Sun, 08 Dec 2024 22:25:01 +0000
Message-ID: <357053.c2526411217@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2526411217
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I successfully[1] built a bunch of derivations with __structuredAttrs and confirmed that the changes to the "custom" builders are fine by testing randomly selected builders. As I said, I think we'd either need to fix the part I mentioned above and `runInLinuxVM` or await the backport I made and bump minver.

Other than that, the change looks pretty good & reasonable, thanks!

[1] Well, glibc-locales ffom the stdenv bootstrap fails with

Build error for `/nix/store/nl1lb52i77bhvq0yyahwd4j100phx0fv-glibc-locales-2.40-36.drv`
```
mv -f /build/build/Versions.mkT /build/build/Versions.mk
printf "#include <time64-compat.h>\n#ifdef TIME64_NON_DEFAULT\nhave-time64-compat = yes\n#endif" \
| gcc -E -undef    -Iinclude   -I/build/build  -Isysdeps/unix/sysv/linux/x86_64/64  -Isysdeps/unix/sysv/linux/x86_64/include -Isysdeps/unix/sysv/linux/x86_64  -Isysdeps/unix/sysv/linux/x86/include -Isysdeps/unix/sysv/linux/x86  -Isysdeps/x86/nptl  -Isysdeps/unix/sysv/linux/wordsize-64  -Isysdeps/x86_64/nptl  -Isysdeps/unix/sysv/linux/include -Isysdeps/unix/sysv/linux  -Isysdeps/nptl  -Isysdeps/pthread  -Isysdeps/gnu  -Isysdeps/unix/inet  -Isysdeps/unix/sysv  -Isysdeps/unix/x86_64  -Isysdeps/unix  -Isysdeps/posix  -Isysdeps/x86_64/64  -Isysdeps/x86_64/fpu/multiarch  -Isysdeps/x86_64/fpu  -Isysdeps/x86/fpu  -Isysdeps/x86_64/multiarch  -Isysdeps/x86_64  -Isysdeps/x86/include -Isysdeps/x86  -Isysdeps/ieee754/float128  -Isysdeps/ieee754/ldbl-96/include -Isysdeps/ieee754/ldbl-96  -Isysdeps/ieee754/dbl-64  -Isysdeps/ieee754/flt-32  -Isysdeps/wordsize-64  -Isysdeps/ieee754  -Isysdeps/generic   -Ilibio -I. -nostdinc -isystem /nix/store/y6ylhhrkn31fd0sgbx0cwrmbbfijf5ls-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include -isystem /nix/store/y6ylhhrkn31fd0sgbx0cwrmbbfijf5ls-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include-fixed -isystem no -D_LIBC_REENTRANT  -include include/libc-symbols.h       -DTOP_NAMESPACE=glibc -x assembler-with-cpp - > /build/build/time64-compat.mk.iT
mv -f /build/build/time64-compat.mk.iT /build/build/time64-compat.mk.i
sed '/^[        ]*#/d;/^[       ]*$/d' /build/build/time64-compat.mk.i > /build/build/time64-compat.mkT
mv -f /build/build/time64-compat.mkT /build/build/time64-compat.mk
gawk -v buildlist="iconvprogs iconvdata ldconfig libmemusage libpcprofile librpcsvc locale_programs memusagestat nonlib nscd extramodules libnldbl libsupport testsuite testsuite_internal" -f scripts/gen-libc-modules.awk /build/build/soversions.i > /build/build/libc-modules.T
/nix/store/razasrvdg7ckplfmvdxv4ia3wbayr94s-bootstrap-tools/bin/bash scripts/move-if-change /build/build/libc-modules.T /build/build/libc-modules.h
touch /build/build/libc-modules.stmp
for dir in /build/build sysdeps/unix/sysv/linux/x86_64/64 sysdeps/unix/sysv/linux/x86_64 sysdeps/unix/sysv/linux/x86 sysdeps/x86/nptl sysdeps/unix/sysv/linux/wordsize-64 sysdeps/x86_64/nptl sysdeps/unix/sysv/linux sysdeps/nptl sysdeps/pthread sysdeps/gnu sysdeps/unix/inet sysdeps/unix/sysv sysdeps/unix/x86_64 sysdeps/unix sysdeps/posix sysdeps/x86_64/64 sysdeps/x86_64/fpu/multiarch sysdeps/x86_64/fpu sysdeps/x86/fpu sysdeps/x86_64/multiarch sysdeps/x86_64 sysdeps/x86 sysdeps/ieee754/float128 sysdeps/ieee754/ldbl-96 sysdeps/ieee754/dbl-64 sysdeps/ieee754/flt-32 sysdeps/wordsize-64 sysdeps/ieee754 sysdeps/generic; do \
  test -f $dir/syscalls.list && \
  { sysdirs='sysdeps/unix/sysv/linux/x86_64/64 sysdeps/unix/sysv/linux/x86_64 sysdeps/unix/sysv/linux/x86 sysdeps/x86/nptl sysdeps/unix/sysv/linux/wordsize-64 sysdeps/x86_64/nptl sysdeps/unix/sysv/linux sysdeps/nptl sysdeps/pthread sysdeps/gnu sysdeps/unix/inet sysdeps/unix/sysv sysdeps/unix/x86_64 sysdeps/unix sysdeps/posix sysdeps/x86_64/64 sysdeps/x86_64/fpu/multiarch sysdeps/x86_64/fpu sysdeps/x86/fpu sysdeps/x86_64/multiarch sysdeps/x86_64 sysdeps/x86 sysdeps/ieee754/float128 sysdeps/ieee754/ldbl-96 sysdeps/ieee754/dbl-64 sysdeps/ieee754/flt-32 sysdeps/wordsize-64 sysdeps/ieee754 sysdeps/generic' \
    asm_CPP='gcc -c    -Iinclude   -I/build/build  -Isysdeps/unix/sysv/linux/x86_64/64  -Isysdeps/unix/sysv/linux/x86_64/include -Isysdeps/unix/sysv/linux/x86_64  -Isysdeps/unix/sysv/linux/x86/include -Isysdeps/unix/sysv/linux/x86  -Isysdeps/x86/nptl  -Isysdeps/unix/sysv/linux/wordsize-64  -Isysdeps/x86_64/nptl  -Isysdeps/unix/sysv/linux/include -Isysdeps/unix/sysv/linux  -Isysdeps/nptl  -Isysdeps/pthread  -Isysdeps/gnu  -Isysdeps/unix/inet  -Isysdeps/unix/sysv  -Isysdeps/unix/x86_64  -Isysdeps/unix  -Isysdeps/posix  -Isysdeps/x86_64/64  -Isysdeps/x86_64/fpu/multiarch  -Isysdeps/x86_64/fpu  -Isysdeps/x86/fpu  -Isysdeps/x86_64/multiarch  -Isysdeps/x86_64  -Isysdeps/x86/include -Isysdeps/x86  -Isysdeps/ieee754/float128  -Isysdeps/ieee754/ldbl-96/include -Isysdeps/ieee754/ldbl-96  -Isysdeps/ieee754/dbl-64  -Isysdeps/ieee754/flt-32  -Isysdeps/wordsize-64  -Isysdeps/ieee754  -Isysdeps/generic   -Ilibio -I. -nostdinc -isystem /nix/store/y6ylhhrkn31fd0sgbx0cwrmbbfijf5ls-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include -isystem /nix/store/y6ylhhrkn31fd0sgbx0cwrmbbfijf5ls-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include-fixed -isystem no -D_LIBC_REENTRANT -include /build/build/libc-modules.h -DMODULE_NAME=libc -include include/libc-symbols.h       -DTOP_NAMESPACE=glibc -DASSEMBLER  -g -Werror=undef -Wa,--noexecstack      -E -x assembler-with-cpp' \
    /nix/store/razasrvdg7ckplfmvdxv4ia3wbayr94s-bootstrap-tools/bin/bash sysdeps/unix/make-syscalls.sh $dir || exit 1; }; \
  test $dir = sysdeps/unix && break; \
done > /build/build/sysd-syscallsT
mv -f /build/build/sysd-syscallsT /build/build/sysd-syscalls
make  -C localedata install-locales
make[2]: Entering directory '/build/glibc-2.40/localedata'
Makefile:567: target 'install-archive-C.UTF-8/UTF-8' given more than once in the same rule
Makefile:571: target 'install-files-C.UTF-8/UTF-8' given more than once in the same rule
.././scripts/mkinstalldirs /nix/store/xlq8w798knyvsw1wwfnillggy18y76v2-glibc-locales-2.40-36/lib/locale
mkdir -p -- /nix/store/xlq8w798knyvsw1wwfnillggy18y76v2-glibc-locales-2.40-36/lib/locale
aa_DJ.UTF-8...cannot open locale archive "/nix/store/d5paaz91bbg7ycz3vz2c7mxznmb0zr1j-glibc-2.40-36/lib/locale/locale-archive": Permission denied
make[2]: *** [Makefile:568: install-archive-aa_DJ.UTF-8/UTF-8] Error 1
make[2]: Leaving directory '/build/glibc-2.40/localedata'
make[1]: *** [Makefile:760: localedata/install-locales] Error 2
make[1]: Leaving directory '/build/glibc-2.40'
make: *** [Makefile:9: localedata/install-locales] Error 2
/nix/store/2bd1233710hmlfkdyayrji87rzvc1kvq-bootstrap-stage4-stdenv-linux/setup: line 1759: pop_var_context: head of shell_variables not a function context
/nix/store/2bd1233710hmlfkdyayrji87rzvc1kvq-bootstrap-stage4-stdenv-linux/setup: line 15: pop_var_context: head of shell_variables not a function context
```
when doing `config.structuredAttrsByDefault = true;`, but this doesn't look like a new regression, so I fell back to testing individual packages with structured attrs enabled.
