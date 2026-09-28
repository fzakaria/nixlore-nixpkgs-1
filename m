From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Mon, 28 Sep 2026 01:44:33 +0000
Message-ID: <371092.rc4117863237@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc4112405810@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc4112405810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r4117863237
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/add-mlibc-libc.patch b/pkgs/development/compilers/gcc/patches/add-mlibc-libc.patch
> @@ -0,0 +1,124 @@
> [...]
> + #else
> + #error "Unsupported DEFAULT_LIBC"
> + #endif /* DEFAULT_LIBC */
> +@@ -100,18 +108,23 @@ see the files COPYING3 and COPYING.RUNTIME respectively.  If not, see
> + #define MUSL_DYNAMIC_LINKER64 "/dev/null"
> + #define MUSL_DYNAMIC_LINKERX32 "/dev/null"
> +
> ++#define MLIBC_DYNAMIC_LINKER "/usr/lib/ld-linux-mlibc.so"

I don't think the substitution reaches the resulting compiler:

```ShellSession
$ rawgcc=$(nix-build --no-out-link -A pkgsCross.x86_64-linux-mlibc.stdenv.cc.cc)
$ libc=$(nix-build --no-out-link -A pkgsCross.x86_64-linux-mlibc.stdenv.cc.libc)
$ "$rawgcc/bin/x86_64-unknown-linux-mlibc-gcc" -dumpspecs | grep -m1 -oF /usr/lib/ld-linux-mlibc.so
/usr/lib/ld-linux-mlibc.so
$ test -e "$libc/usr/lib/ld-linux-mlibc.so"; echo $?
1
$ find "$libc" -name ld.so
/nix/store/dbb3zxd3sp50lwppymf8m0jnx87l1nda-mlibc-x86_64-unknown-linux-mlibc-7.0.0/lib/ld.so
```
