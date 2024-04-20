From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 20 Apr 2024 21:56:48 +0000
Message-ID: <294504.c2067796665@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2067796665
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some quick build tests on `aarch64-darwin`:
```
$ nix build -f . libpq

...
postgresql> configure flags: --prefix=/nix/store/3c11gwxamsv1rc2iv4gxm1iy70g1kglp-postgresql-16.2 --bindir=/nix/store/3c11gwxamsv1rc2iv4gxm1iy70g1kglp-postgresql-16.2/bin --sbindir=/nix/store/3c11gwxamsv1rc2iv4gxm1iy70g1kglp-postgresql-16.2/sbin --includedir=/nix/store/19hgb165kj5r83dcmma4k2jxcj4r96hg-postgresql-16.2-dev/include --oldincludedir=/nix/store/19hgb165kj5r83dcmma4k2jxcj4r96hg-postgresql-16.2-dev/include --mandir=/nix/store/3hq4aldqx52bf5dknrpjz8zaj7fi8y0n-postgresql-16.2-man/share/man --infodir=/nix/store/3c11gwxamsv1rc2iv4gxm1iy70g1kglp-postgresql-16.2/share/info --docdir=/nix/store/319yqkxbd9wxazbs1rlhqx7wjgqgad0l-postgresql-16.2-doc/share/doc/postgresql --libdir=/nix/store/y16f7ghmlxbsjdbg8v18ds0an23kr6ab-postgresql-16.2-lib/lib --libexecdir=/nix/store/y16f7ghmlxbsjdbg8v18ds0an23kr6ab-postgresql-16.2-lib/libexec --localedir=/nix/store/y16f7ghmlxbsjdbg8v18ds0an23kr6ab-postgresql-16.2-lib/share/locale --with-openssl --with-libxml --with-icu --sysconfdir=/etc --with-system-tzdata=/nix/store/r0029lw6xi9x249w8pllbmg5j2hpfr2j-tzdata-2024a/share/zoneinfo --enable-debug '' --with-uuid=e2fs --with-lz4 --with-zstd --with-gssapi
postgresql> configure: WARNING: you should use --build, --host, --target
postgresql> checking build system type... aarch64-apple-darwin23.4.0
postgresql> checking host system type... aarch64-apple-darwin23.4.0
postgresql> checking which template to use... darwin
postgresql> checking whether NLS is wanted... no
postgresql> checking for default port number... 5432
postgresql> checking for block size... 8kB
postgresql> checking for segment size... 1GB
postgresql> checking for WAL block size... 8kB
postgresql> checking whether the C compiler works... no
postgresql> configure: error: in `/private/tmp/nix-build-postgresql-16.2.drv-0/postgresql-16.2':
postgresql> configure: error: C compiler cannot create executables
postgresql> See `config.log' for more details
```

From `config.log`:
```
configure:2885: checking build system type
configure:2899: result: aarch64-apple-darwin23.4.0
configure:2919: checking host system type
configure:2932: result: aarch64-apple-darwin23.4.0
configure:2954: checking which template to use
configure:3021: result: darwin
configure:3149: checking whether NLS is wanted
configure:3181: result: no
configure:3189: checking for default port number
configure:3214: result: 5432
configure:3691: checking for block size
configure:3725: result: 8kB
configure:3792: checking for segment size
configure:3799: result: 1GB
configure:3816: checking for WAL block size
configure:3851: result: 8kB
configure:4006: checking for C compiler version
configure:4015: clang --version >&5
clang version 16.0.6
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/3yc3bkckj1yhjb1ippfdisl7bk0ml226-clang-16.0.6/bin
configure:4026: $? = 0
configure:4015: clang -v >&5
clang version 16.0.6
Target: aarch64-apple-darwin23.4.0
Thread model: posix
InstalledDir: /nix/store/3yc3bkckj1yhjb1ippfdisl7bk0ml226-clang-16.0.6/bin
configure:4026: $? = 0
configure:4015: clang -V >&5
clang-16: error: unsupported option '-V -U_FORTIFY_SOURCE'
clang-16: error: no input files
configure:4026: $? = 1
configure:4015: clang -qversion >&5
clang-16: error: unknown argument '-qversion'; did you mean '--version'?
clang-16: error: no input files
configure:4026: $? = 1
configure:4046: checking whether the C compiler works
configure:4068: clang -fdata-sections -ffunction-sections -Wl,--gc-sections -fmerge-constants   conftest.c  >&5
clang-16: warning: optimization flag '-fmerge-constants' is not supported [-Wignored-optimization-argument]
ld: unknown option: --gc-sections
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
configure:4072: $? = 1
configure:4110: result: no
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "PostgreSQL"
| #define PACKAGE_TARNAME "postgresql"
| #define PACKAGE_VERSION "16.2"
| #define PACKAGE_STRING "PostgreSQL 16.2"
| #define PACKAGE_BUGREPORT "pgsql-bugs@lists.postgresql.org"
| #define PACKAGE_URL "https://www.postgresql.org/"
| #define CONFIGURE_ARGS " '--prefix=/nix/store/3c11gwxamsv1rc2iv4gxm1iy70g1kglp-postgresql-16.2' '--bindir=/nix/store/3c11gwxamsv1rc2iv4gxm1iy70g1kglp-postgresql-16.2/bin' '--sbindir=/nix/store/3c11gwxamsv1rc2iv4gxm1iy70g1kglp-postgresql-16.2/sbin' '--includedir=/nix/store/19hgb165kj5r83dcmma4k2jxcj4r96hg-postgresql-16.2-dev/include' '--oldincludedir=/nix/store/19hgb165kj5r83dcmma4k2jxcj4r96hg-postgresql-16.2-dev/include' '--mandir=/nix/store/3hq4aldqx52bf5dknrpjz8zaj7fi8y0n-postgresql-16.2-man/share/man' '--infodir=/nix/store/3c11gwxamsv1rc2iv4gxm1iy70g1kglp-postgresql-16.2/share/info' '--docdir=/nix/store/319yqkxbd9wxazbs1rlhqx7wjgqgad0l-postgresql-16.2-doc/share/doc/postgresql' '--libdir=/nix/store/y16f7ghmlxbsjdbg8v18ds0an23kr6ab-postgresql-16.2-lib/lib' '--libexecdir=/nix/store/y16f7ghmlxbsjdbg8v18ds0an23kr6ab-postgresql-16.2-lib/libexec' '--localedir=/nix/store/y16f7ghmlxbsjdbg8v18ds0an23kr6ab-postgresql-16.2-lib/share/locale' '--with-openssl' '--with-libxml' '--with-icu' '--sysconfdir=/etc' '--with-system-tzdata=/nix/store/r0029lw6xi9x249w8pllbmg5j2hpfr2j-tzdata-2024a/share/zoneinfo' '--enable-debug' '' '--with-uuid=e2fs' '--with-lz4' '--with-zstd' '--with-gssapi' 'build_alias=' 'host_alias=' 'target_alias=' 'CC=clang' 'CFLAGS=-fdata-sections -ffunction-sections -Wl,--gc-sections -fmerge-constants' 'CXX=clang++' 'PKG_CONFIG=pkg-config' 'PKG_CONFIG_PATH=/nix/store/1df6k47x1i85ghv68sdy78pj94z8731c-zlib-1.3.1-dev/lib/pkgconfig:/nix/store/kyiq5dkkiw798paj7f95ml28yyn5x10p-readline-8.2p10-dev/lib/pkgconfig:/nix/store/8vkl17c2pszndqni2myydyawcjy20kzn-ncurses-6.4-dev/lib/pkgconfig:/nix/store/nmqh1ldl6cybgdp8dzg0501nkjq2v7h4-openssl-3.0.13-dev/lib/pkgconfig:/nix/store/9217filhh8vr6jfvasackdmydq19ywbs-libxml2-2.12.6-dev/lib/pkgconfig:/nix/store/8gyzg43wlngdpr3di7fr4x9j35ijz55j-icu4c-73.2-dev/lib/pkgconfig:/nix/store/0c2gm62bl71g8k9sy84qyimyz5z6phbk-lz4-1.9.4-dev/lib/pkgconfig:/nix/store/d98v2gwal4is6hc0isyhf1cmx7ch0jia-zstd-1.5.6-dev/lib/pkgconfig:/nix/store/5c5anq6k7r32irqm5sb0jw3c22dfcmyd-libkrb5-1.21.2-dev/lib/pkgconfig'"
| #define PG_MAJORVERSION "16"
| #define PG_MAJORVERSION_NUM 16
| #define PG_MINORVERSION_NUM 2
| #define PG_VERSION "16.2"
| #define DEF_PGPORT 5432
| #define DEF_PGPORT_STR "5432"
| #define BLCKSZ 8192
| #define RELSEG_SIZE 131072
| #define XLOG_BLCKSZ 8192
| /* end confdefs.h.  */
| 
| int
| main ()
| {
| 
|   ;
|   return 0;
| }
configure:4115: error: in `/private/tmp/nix-build-postgresql-16.2.drv-0/postgresql-16.2':
configure:4117: error: C compiler cannot create executables
See `config.log' for more details
```

And when cross-compiling to aarch64-linux (after disabling systemd, and removing references to `llvm`):
```
$ nix build -f . pkgsCross.aarch64-multiplatform.libpq
/nix/store/jvp8i54b0jxm7s7ghk3acggfbcxba1jv-libpq-16.2
```
