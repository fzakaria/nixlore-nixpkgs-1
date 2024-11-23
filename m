From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add a few missing dependencies
Date: Sat, 23 Nov 2024 16:35:52 +0000
Message-ID: <357675.c2495532954@nixpkgs.nixlore.dev>
In-Reply-To: <357675@nixpkgs.nixlore.dev>
References: <357675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357675#issuecomment-2495532954
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I split the commits.

About the new dependencies here is the diff of the log outpot of ./configure:
```diff
--- logold	2024-11-23 17:33:36.605402229 +0100
+++ log	2024-11-23 17:33:33.509357416 +0100
@@ -31,7 +31,7 @@
 autoreconf: Leaving directory '.'
 patching script interpreter paths in ./configure
 ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/sh"
-configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/i89q3v4ap60ikljgsdr8xw3ky66qywjg-lnav-0.12.3
+configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/2qb6126273qk4g2xmsck7c5a656jcqyy-lnav-0.12.3 --bindir=/nix/store/2qb6126273qk4g2xmsck7c5a656jcqyy-lnav-0.12.3/bin --sbindir=/nix/store/2qb6126273qk4g2xmsck7c5a656jcqyy-lnav-0.12.3/sbin --includedir=/nix/store/2qb6126273qk4g2xmsck7c5a656jcqyy-lnav-0.12.3/include --oldincludedir=/nix/store/2qb6126273qk4g2xmsck7c5a656jcqyy-lnav-0.12.3/include --mandir=/nix/store/2qb6126273qk4g2xmsck7c5a656jcqyy-lnav-0.12.3/share/man --infodir=/nix/store/2qb6126273qk4g2xmsck7c5a656jcqyy-lnav-0.12.3/share/info --docdir=/nix/store/2qb6126273qk4g2xmsck7c5a656jcqyy-lnav-0.12.3/share/doc/lnav --libdir=/nix/store/2qb6126273qk4g2xmsck7c5a656jcqyy-lnav-0.12.3/lib --libexecdir=/nix/store/2qb6126273qk4g2xmsck7c5a656jcqyy-lnav-0.12.3/libexec --localedir=/nix/store/2qb6126273qk4g2xmsck7c5a656jcqyy-lnav-0.12.3/share/locale
 checking for a BSD-compatible install... /nix/store/k48bha2fjqzarg52picsdfwlqx75aqbb-coreutils-9.5/bin/install -c
 checking whether build environment is sane... yes
 checking for a race-free mkdir -p... /nix/store/k48bha2fjqzarg52picsdfwlqx75aqbb-coreutils-9.5/bin/mkdir -p
@@ -85,7 +85,7 @@
 checking for bash... /nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash
 checking for cargo... no
 checking for bzip2... /nix/store/y59bxw99pbld247dznzv352cqdhlybqi-bzip2-1.0.8-bin/bin/bzip2
-checking for re2c... no
+checking for re2c... /nix/store/m86phdxnx92wr71cj08xybyi4axm0pdi-re2c-3.1/bin/re2c
 checking for xz... /nix/store/g6rf9zyrz8hrgz4r7sd2hab3j1afxdkr-xz-5.6.3-bin/bin/xz
 checking for tshark... no
 checking for check-jsonschema... no
@@ -118,8 +118,7 @@
 configure: Trying to link with tinfo
 checking for library containing cur_term... -ltinfo
 configure: Linking with tinfo
-checking for library containing Gpm_Open... no
-configure: WARNING: libgpm not found. If build fails later consider installing gpm dev package
+checking for library containing Gpm_Open... -lgpm
 checking for execinfo.h... yes
 checking for pty.h... yes
 checking for util.h... no
@@ -133,11 +132,9 @@
 checking for working ncursesw.h... no
 checking for working ncurses.h... yes
 checking lib archive... (testing)
-checking for archive_read_new in -larchive... no
-checking for archive.h... no
-checking for archive_read_new in -larchive... (cached) no
-checking for archive.h... no
-checking lib archive... no
+checking for archive_read_new in -larchive... yes
+checking for archive.h... yes
+checking lib archive... -larchive
 checking if PCRE2 is wanted... yes
 checking for pcre2_compile_8 in -lpcre2-8... yes
 checking for pcre2.h... yes
@@ -153,8 +150,6 @@
 checking for sqlite3_value_subtype... yes
 checking for sqlite3_error_offset... yes
 checking for sqlite3_drop_modules... yes
-configure: Checking for libgpm dependency
-checking for mousemask in -lncursesw... yes
 checking that generated files are newer than configure... done
 configure: creating ./config.status
 config.status: creating Makefile
```
