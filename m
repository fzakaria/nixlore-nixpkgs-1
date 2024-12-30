From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pkgs/os-specific/freebsd: Default `meta.platforms` to `freebsd`
Date: Mon, 30 Dec 2024 15:17:08 +0000
Message-ID: <369421.patch.a386f2c84831@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421/commits/a386f2c848315bf29267a9e122a841b4fd1c8bae
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many FreeBSD-specific drvs with undefined platform fail to build on Linux.
---
 pkgs/os-specific/bsd/freebsd/pkgs/bintrans.nix         |  7 ++++++-
 pkgs/os-specific/bsd/freebsd/pkgs/cap_mkdb.nix         |  8 ++++++--
 pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix   |  2 ++
 pkgs/os-specific/bsd/freebsd/pkgs/config.nix           |  3 +++
 pkgs/os-specific/bsd/freebsd/pkgs/file2c.nix           |  8 ++++++--
 pkgs/os-specific/bsd/freebsd/pkgs/gencat.nix           |  7 +++++--
 pkgs/os-specific/bsd/freebsd/pkgs/i18n.nix             |  3 +++
 pkgs/os-specific/bsd/freebsd/pkgs/install.nix          |  2 ++
 pkgs/os-specific/bsd/freebsd/pkgs/kldxref.nix          |  2 ++
 pkgs/os-specific/bsd/freebsd/pkgs/libcapsicum.nix      |  9 ++++++++-
 pkgs/os-specific/bsd/freebsd/pkgs/libcasper.nix        |  2 ++
 pkgs/os-specific/bsd/freebsd/pkgs/libelf.nix           |  2 ++
 .../os-specific/bsd/freebsd/pkgs/libnetbsd/package.nix |  1 +
 pkgs/os-specific/bsd/freebsd/pkgs/libnv.nix            |  8 ++++++--
 pkgs/os-specific/bsd/freebsd/pkgs/libsbuf.nix          |  7 ++++++-
 pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix        |  2 ++
 pkgs/os-specific/bsd/freebsd/pkgs/locales.nix          |  2 ++
 pkgs/os-specific/bsd/freebsd/pkgs/lorder.nix           |  3 +++
 pkgs/os-specific/bsd/freebsd/pkgs/makeMinimal.nix      |  2 ++
 pkgs/os-specific/bsd/freebsd/pkgs/makefs.nix           |  3 +++
 pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix     |  2 +-
 pkgs/os-specific/bsd/freebsd/pkgs/mkcsmapper.nix       |  3 +++
 pkgs/os-specific/bsd/freebsd/pkgs/mkesdb.nix           |  3 +++
 pkgs/os-specific/bsd/freebsd/pkgs/mkimg.nix            |  7 ++++++-
 pkgs/os-specific/bsd/freebsd/pkgs/mknod.nix            | 10 ++++++++--
 pkgs/os-specific/bsd/freebsd/pkgs/mtree.nix            |  2 ++
 pkgs/os-specific/bsd/freebsd/pkgs/rcorder.nix          |  9 ++++++++-
 pkgs/os-specific/bsd/freebsd/pkgs/rpcgen/package.nix   |  2 ++
 pkgs/os-specific/bsd/freebsd/pkgs/sed.nix              |  7 ++++++-
 pkgs/os-specific/bsd/freebsd/pkgs/services_mkdb.nix    |  7 ++++++-
 pkgs/os-specific/bsd/freebsd/pkgs/tsort.nix            |  3 +++
 pkgs/os-specific/bsd/freebsd/pkgs/vtfontcvt.nix        |  7 ++++++-
 pkgs/os-specific/bsd/freebsd/pkgs/zfs-data.nix         |  1 +
 33 files changed, 127 insertions(+), 19 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/bintrans.nix b/pkgs/os-specific/bsd/freebsd/pkgs/bintrans.nix
index d10426e26ca1..4600a199a9a5 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/bintrans.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/bintrans.nix
@@ -1,5 +1,10 @@
-{ mkDerivation }:
+{
+  lib,
+  mkDerivation,
+}:
 mkDerivation {
   path = "usr.bin/bintrans";
   MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/cap_mkdb.nix b/pkgs/os-specific/bsd/freebsd/pkgs/cap_mkdb.nix
index d579b5605bcf..6141de8c68e0 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/cap_mkdb.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/cap_mkdb.nix
@@ -1,6 +1,10 @@
-{ mkDerivation }:
+{
+  lib,
+  mkDerivation,
+}:
 mkDerivation {
   path = "usr.bin/cap_mkdb";
-
   MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
index 940c7a000677..aad7ec347ca5 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
@@ -177,5 +177,7 @@ mkDerivation {
   # not needed when building for FreeBSD.
   meta.platforms = lib.platforms.linux;
 
+  meta.platforms = lib.platforms.unix;
+
   alwaysKeepStatic = true;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/config.nix b/pkgs/os-specific/bsd/freebsd/pkgs/config.nix
index f7ba273ed558..223c3b396307 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/config.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/config.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
   freebsdSetupHook,
@@ -32,4 +33,6 @@ mkDerivation {
     libnv
     libsbuf
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/file2c.nix b/pkgs/os-specific/bsd/freebsd/pkgs/file2c.nix
index ff35d97afe36..0e204981f00f 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/file2c.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/file2c.nix
@@ -1,6 +1,10 @@
-{ mkDerivation }:
-
+{
+  lib,
+  mkDerivation,
+}:
 mkDerivation {
   path = "usr.bin/file2c";
   MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/gencat.nix b/pkgs/os-specific/bsd/freebsd/pkgs/gencat.nix
index ea701b6404ec..2324376906b7 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/gencat.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/gencat.nix
@@ -1,3 +1,6 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 
-mkDerivation { path = "usr.bin/gencat"; }
+mkDerivation {
+  path = "usr.bin/gencat";
+  meta.platforms = lib.platforms.unix;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/i18n.nix b/pkgs/os-specific/bsd/freebsd/pkgs/i18n.nix
index f51edf4e861a..e5de8fd2bd61 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/i18n.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/i18n.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   mkcsmapper,
   mkesdb,
@@ -17,4 +18,6 @@ mkDerivation {
   preBuild = ''
     export makeFlags="$makeFlags ESDBDIR=$out/share/i18n/esdb CSMAPPERDIR=$out/share/i18n/csmapper"
   '';
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/install.nix b/pkgs/os-specific/bsd/freebsd/pkgs/install.nix
index aab60480ec7a..ce87f37e373a 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/install.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/install.nix
@@ -71,4 +71,6 @@ mkDerivation {
     "man"
     "test"
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/kldxref.nix b/pkgs/os-specific/bsd/freebsd/pkgs/kldxref.nix
index fd092950b2da..2f74ad645315 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/kldxref.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/kldxref.nix
@@ -14,4 +14,6 @@ mkDerivation {
   postPatch = ''
     sed -i 's/FTS_PHYSICAL/FTS_LOGICAL/' $BSDSRCDIR/usr.sbin/kldxref/kldxref.c
   '';
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libcapsicum.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libcapsicum.nix
index 3cb1560df77a..ba865a0ca323 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libcapsicum.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libcapsicum.nix
@@ -1 +1,8 @@
-{ mkDerivation }: mkDerivation { path = "lib/libcapsicum"; }
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "lib/libcapsicum";
+  meta.platforms = lib.platforms.unix;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libcasper.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libcasper.nix
index df27f72bc8cb..b0c38973389e 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libcasper.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libcasper.nix
@@ -23,4 +23,6 @@ mkDerivation {
     make -C $BSDSRCDIR/lib/libcasper/services $makeFlags CFLAGS="-DWITH_CASPER -I$out/include"
     make -C $BSDSRCDIR/lib/libcasper/services $makeFlags install
   '';
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libelf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libelf.nix
index 0afedf611112..e56fc5fbfe5a 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libelf.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libelf.nix
@@ -41,4 +41,6 @@ mkDerivation {
   preBuild = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -B${csu}/lib"
   '';
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libnetbsd/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libnetbsd/package.nix
index 1752583b0532..5d9d40b6f004 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libnetbsd/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libnetbsd/package.nix
@@ -27,4 +27,5 @@ mkDerivation {
   ] ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform) "INSTALL=boot-install";
 
   alwaysKeepStatic = true;
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libnv.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libnv.nix
index 6ce61e5a68c7..e7f577ae313e 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libnv.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libnv.nix
@@ -1,5 +1,7 @@
-{ mkDerivation }:
-
+{
+  lib,
+  mkDerivation,
+}:
 mkDerivation {
   path = "lib/libnv";
   extraPaths = [
@@ -7,4 +9,6 @@ mkDerivation {
     "sys/sys"
   ];
   MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libsbuf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libsbuf.nix
index f8e729d2d76e..7ae988dab880 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libsbuf.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libsbuf.nix
@@ -1,7 +1,12 @@
-{ mkDerivation }:
+{
+  lib,
+  mkDerivation,
+}:
 
 mkDerivation {
   path = "lib/libsbuf";
   extraPaths = [ "sys/kern" ];
   env.MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix b/pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix
index 72180f8b1e2f..a7a1e5d6cc56 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix
@@ -33,4 +33,6 @@ mkDerivation ({
   '';
 
   MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.unix;
 })
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/locales.nix b/pkgs/os-specific/bsd/freebsd/pkgs/locales.nix
index d8d3de93d5ec..b3e84328edba 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/locales.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/locales.nix
@@ -31,6 +31,8 @@ let
         mandoc
         groff
       ] ++ lib.optional needsLocaledef localedef;
+
+      meta.platforms = lib.platforms.unix;
     };
   directories = {
     colldef = true;
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/lorder.nix b/pkgs/os-specific/bsd/freebsd/pkgs/lorder.nix
index 25e7f491a1c9..acc2f0d34ac7 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/lorder.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/lorder.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
   freebsdSetupHook,
@@ -22,4 +23,6 @@ mkDerivation {
     "out"
     "man"
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/makeMinimal.nix b/pkgs/os-specific/bsd/freebsd/pkgs/makeMinimal.nix
index 069e74474852..c3f01f34b570 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/makeMinimal.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/makeMinimal.nix
@@ -65,4 +65,6 @@ mkDerivation {
   '';
 
   extraPaths = make.extraPaths;
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/makefs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/makefs.nix
index c685a84264b7..2c0227b28569 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/makefs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/makefs.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   libnetbsd,
   compatIfNeeded,
@@ -21,4 +22,6 @@ mkDerivation {
   ];
   MK_TESTS = "no";
   MK_PIE = "no";
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
index 4dc0f4c42bb7..33b79f4c2249 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
@@ -104,7 +104,7 @@ lib.makeOverridable (
           rhelmot
           artemist
         ];
-        platforms = lib.platforms.unix;
+        platforms = lib.platforms.freebsd;
         license = lib.licenses.bsd2;
       } // attrs.meta or { };
     }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkcsmapper.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkcsmapper.nix
index 80804123852e..05e840df9849 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mkcsmapper.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mkcsmapper.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   mkDerivation,
   byacc,
@@ -17,4 +18,6 @@ mkDerivation {
     byacc
     flex
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkesdb.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkesdb.nix
index 9c0ec2892802..62d5df5177e1 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mkesdb.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mkesdb.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   byacc,
   flex,
@@ -13,4 +14,6 @@ mkDerivation {
     byacc
     flex
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkimg.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkimg.nix
index 00982a2a52a7..6394fc6b5498 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mkimg.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mkimg.nix
@@ -1,6 +1,11 @@
-{ mkDerivation }:
+{
+  lib,
+  mkDerivation,
+}:
 mkDerivation {
   path = "usr.bin/mkimg";
   extraPaths = [ "sys/sys/disk" ];
   MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mknod.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mknod.nix
index bf7d8b7db689..c1a3d5a427e1 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mknod.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mknod.nix
@@ -1,3 +1,9 @@
-{ mkDerivation }:
+{
+  lib,
+  mkDerivation,
+}:
 
-mkDerivation { path = "sbin/mknod"; }
+mkDerivation {
+  path = "sbin/mknod";
+  meta.platforms = lib.platforms.unix;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mtree.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mtree.nix
index 746d6a1d958c..c5a1fdfcdbb8 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mtree.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mtree.nix
@@ -42,4 +42,6 @@ mkDerivation {
       )
     }"
   '';
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/rcorder.nix b/pkgs/os-specific/bsd/freebsd/pkgs/rcorder.nix
index ddacf18e7b95..ef9794e4b520 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/rcorder.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/rcorder.nix
@@ -1 +1,8 @@
-{ mkDerivation }: mkDerivation { path = "sbin/rcorder"; }
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "sbin/rcorder";
+  meta.platforms = lib.platforms.unix;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/rpcgen/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/rpcgen/package.nix
index 49b2ef805bc1..9d54326bc240 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/rpcgen/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/rpcgen/package.nix
@@ -23,4 +23,6 @@ mkDerivation {
     # the problem is fixed properly in glibc.
     ./rpcgen-glibc-hack.patch
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/sed.nix b/pkgs/os-specific/bsd/freebsd/pkgs/sed.nix
index ec5bfee17d2c..11f216f65c52 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/sed.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/sed.nix
@@ -1,6 +1,11 @@
-{ mkDerivation }:
+{
+  lib,
+  mkDerivation,
+}:
 
 mkDerivation {
   path = "usr.bin/sed";
   MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/services_mkdb.nix b/pkgs/os-specific/bsd/freebsd/pkgs/services_mkdb.nix
index 33c07093260e..4b3e9702f6eb 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/services_mkdb.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/services_mkdb.nix
@@ -1,8 +1,13 @@
-{ mkDerivation }:
+{
+  lib,
+  mkDerivation,
+}:
 mkDerivation {
   path = "usr.sbin/services_mkdb";
   postInstall = ''
     mkdir -p $out/etc
     cp $BSDSRCDIR/usr.sbin/services_mkdb/services $out/etc/services
   '';
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/tsort.nix b/pkgs/os-specific/bsd/freebsd/pkgs/tsort.nix
index 8ccf12f846b3..794c300dd3a4 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/tsort.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/tsort.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
   freebsdSetupHook,
@@ -24,4 +25,6 @@ mkDerivation {
     mandoc
     groff
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/vtfontcvt.nix b/pkgs/os-specific/bsd/freebsd/pkgs/vtfontcvt.nix
index a0ea69b3fd4d..7d56d05f513a 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/vtfontcvt.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/vtfontcvt.nix
@@ -1,5 +1,10 @@
-{ mkDerivation }:
+{
+  lib,
+  mkDerivation,
+}:
 mkDerivation {
   path = "usr.bin/vtfontcvt";
   extraPaths = [ "sys/cddl/contrib/opensolaris/common/lz4" ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/zfs-data.nix b/pkgs/os-specific/bsd/freebsd/pkgs/zfs-data.nix
index 8b13f7ba9d76..041afd4a4edd 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/zfs-data.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/zfs-data.nix
@@ -5,5 +5,6 @@ mkDerivation {
 
   meta = with lib; {
     license = licenses.cddl;
+    platforms = platforms.unix;
   };
 }
