From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pkgs/os-specific/netbsd: Default `meta.platforms` to `netbsd`
Date: Mon, 30 Dec 2024 15:17:09 +0000
Message-ID: <369421.patch.d34e2a0cb934@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421/commits/d34e2a0cb934a5fea37fce33b0718ad4e8e14a9c
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many NetBSD-specific drvs with undefined platform fail to build on Linux.
---
 pkgs/os-specific/bsd/netbsd/pkgs/column.nix          | 11 ++++++++---
 pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix  |  2 ++
 pkgs/os-specific/bsd/netbsd/pkgs/config.nix          |  3 +++
 pkgs/os-specific/bsd/netbsd/pkgs/dict.nix            |  8 +++++++-
 pkgs/os-specific/bsd/netbsd/pkgs/fts/package.nix     |  3 +++
 pkgs/os-specific/bsd/netbsd/pkgs/genassym.nix        | 11 ++++++++---
 pkgs/os-specific/bsd/netbsd/pkgs/gencat.nix          | 11 ++++++++---
 pkgs/os-specific/bsd/netbsd/pkgs/getconf.nix         | 11 ++++++++---
 pkgs/os-specific/bsd/netbsd/pkgs/getent/package.nix  |  8 ++++++--
 pkgs/os-specific/bsd/netbsd/pkgs/install/package.nix |  2 ++
 pkgs/os-specific/bsd/netbsd/pkgs/libterminfo.nix     |  3 +++
 pkgs/os-specific/bsd/netbsd/pkgs/lorder.nix          |  3 +++
 pkgs/os-specific/bsd/netbsd/pkgs/make-rules.nix      |  2 ++
 pkgs/os-specific/bsd/netbsd/pkgs/makeMinimal.nix     |  3 +++
 pkgs/os-specific/bsd/netbsd/pkgs/misc.nix            |  9 +++++++--
 pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix    |  2 +-
 pkgs/os-specific/bsd/netbsd/pkgs/mknod.nix           | 11 ++++++++---
 pkgs/os-specific/bsd/netbsd/pkgs/mtree.nix           |  9 +++++++--
 pkgs/os-specific/bsd/netbsd/pkgs/nbperf.nix          | 11 ++++++++---
 pkgs/os-specific/bsd/netbsd/pkgs/rpcgen.nix          | 11 ++++++++---
 pkgs/os-specific/bsd/netbsd/pkgs/stat/package.nix    |  3 +++
 pkgs/os-specific/bsd/netbsd/pkgs/tic.nix             |  3 +++
 pkgs/os-specific/bsd/netbsd/pkgs/tsort.nix           |  3 +++
 pkgs/os-specific/bsd/netbsd/pkgs/uudecode.nix        |  2 ++
 24 files changed, 116 insertions(+), 29 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/column.nix b/pkgs/os-specific/bsd/netbsd/pkgs/column.nix
index a51369433f6c..2512b1bdb800 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/column.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/column.nix
@@ -1,3 +1,8 @@
-{ mkDerivation }:
-
-mkDerivation { path = "usr.bin/column"; }
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.bin/column";
+  meta.platforms = lib.platforms.unix;
+}
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
index f65f901f4904..52a9946dff2b 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
@@ -137,5 +137,7 @@ mkDerivation (
       "external/bsd/flex"
       "sys/sys"
     ];
+
+    meta.platforms = lib.platforms.unix;
   }
 )
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/config.nix b/pkgs/os-specific/bsd/netbsd/pkgs/config.nix
index 94a014a189cf..302762037084 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/config.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/config.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
   netbsdSetupHook,
@@ -24,4 +25,6 @@ mkDerivation {
   ];
   buildInputs = compatIfNeeded;
   extraPaths = [ cksum.path ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/dict.nix b/pkgs/os-specific/bsd/netbsd/pkgs/dict.nix
index 8d27f29a75e5..36ac92f91d53 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/dict.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/dict.nix
@@ -1,7 +1,13 @@
-{ mkDerivation, defaultMakeFlags }:
+{
+  lib,
+  mkDerivation,
+  defaultMakeFlags,
+}:
 
 mkDerivation {
   path = "share/dict";
   noCC = true;
   makeFlags = defaultMakeFlags ++ [ "BINDIR=$(out)/share" ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/fts/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/fts/package.nix
index 3201a1c0e082..205e04181804 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/fts/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/fts/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
   netbsdSetupHook,
@@ -38,4 +39,6 @@ mkDerivation {
     ../../../../../build-support/setup-hooks/role.bash
     ./fts-setup-hook.sh
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/genassym.nix b/pkgs/os-specific/bsd/netbsd/pkgs/genassym.nix
index 9eed584b29ae..2b28fe524bc9 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/genassym.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/genassym.nix
@@ -1,3 +1,8 @@
-{ mkDerivation }:
-
-mkDerivation { path = "usr.bin/genassym"; }
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.bin/genassym";
+  meta.platforms = lib.platforms.unix;
+}
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/gencat.nix b/pkgs/os-specific/bsd/netbsd/pkgs/gencat.nix
index ea701b6404ec..dc11e9fbef6d 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/gencat.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/gencat.nix
@@ -1,3 +1,8 @@
-{ mkDerivation }:
-
-mkDerivation { path = "usr.bin/gencat"; }
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.bin/gencat";
+  meta.platforms = lib.platforms.unix;
+}
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/getconf.nix b/pkgs/os-specific/bsd/netbsd/pkgs/getconf.nix
index 2feb6495ccf8..e2df2d07c147 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/getconf.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/getconf.nix
@@ -1,3 +1,8 @@
-{ mkDerivation }:
-
-mkDerivation { path = "usr.bin/getconf"; }
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.bin/getconf";
+  meta.platforms = lib.platforms.unix;
+}
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/getent/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/getent/package.nix
index b6a4efad4ac9..a6185f736a4e 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/getent/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/getent/package.nix
@@ -1,6 +1,10 @@
-{ mkDerivation }:
-
+{
+  lib,
+  mkDerivation,
+}:
 mkDerivation {
   path = "usr.bin/getent";
   patches = [ ./getent.patch ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/install/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/install/package.nix
index 84934b592171..a68b88c0779f 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/install/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/install/package.nix
@@ -56,4 +56,6 @@ mkDerivation {
     runHook postInstall
   '';
   setupHook = ./install-setup-hook.sh;
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/libterminfo.nix b/pkgs/os-specific/bsd/netbsd/pkgs/libterminfo.nix
index c02410a52ed2..a3ed3366e431 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/libterminfo.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/libterminfo.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
   netbsdSetupHook,
@@ -41,4 +42,6 @@ mkDerivation {
     make -C $BSDSRCDIR/share/terminfo $makeFlags BINDIR=$out/share install
   '';
   extraPaths = [ "share/terminfo" ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/lorder.nix b/pkgs/os-specific/bsd/netbsd/pkgs/lorder.nix
index b10b8caee2ff..292b45cce5fe 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/lorder.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/lorder.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
   netbsdSetupHook,
@@ -18,4 +19,6 @@ mkDerivation {
     mandoc
     groff
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/make-rules.nix b/pkgs/os-specific/bsd/netbsd/pkgs/make-rules.nix
index e16027b535fc..04ef37d19e2d 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/make-rules.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/make-rules.nix
@@ -67,4 +67,6 @@ mkDerivation {
   installPhase = ''
     cp -r . $out
   '';
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/makeMinimal.nix b/pkgs/os-specific/bsd/netbsd/pkgs/makeMinimal.nix
index aab6e7f2b0df..7d77d29266e4 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/makeMinimal.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/makeMinimal.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
   netbsdSetupHook,
@@ -44,4 +45,6 @@ mkDerivation {
   '';
 
   extraPaths = [ make.path ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/misc.nix b/pkgs/os-specific/bsd/netbsd/pkgs/misc.nix
index 726acf27d50b..528059fc1ec5 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/misc.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/misc.nix
@@ -1,7 +1,12 @@
-{ mkDerivation, defaultMakeFlags }:
-
+{
+  lib,
+  mkDerivation,
+  defaultMakeFlags,
+}:
 mkDerivation {
   path = "share/misc";
   noCC = true;
   makeFlags = defaultMakeFlags ++ [ "BINDIR=$(out)/share" ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix
index e926557fc444..91d11c7a8dfa 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix
@@ -96,7 +96,7 @@ lib.makeOverridable (
           matthewbauer
           qyliss
         ];
-        platforms = platforms.unix;
+        platforms = platforms.netbsd;
         license = licenses.bsd2;
       };
     }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/mknod.nix b/pkgs/os-specific/bsd/netbsd/pkgs/mknod.nix
index bf7d8b7db689..ab5f3c443bcd 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/mknod.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/mknod.nix
@@ -1,3 +1,8 @@
-{ mkDerivation }:
-
-mkDerivation { path = "sbin/mknod"; }
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "sbin/mknod";
+  meta.platforms = lib.platforms.unix;
+}
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/mtree.nix b/pkgs/os-specific/bsd/netbsd/pkgs/mtree.nix
index 8310941c7cb2..f9e0e2706aaf 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/mtree.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/mtree.nix
@@ -1,6 +1,11 @@
-{ mkDerivation, mknod }:
-
+{
+  lib,
+  mkDerivation,
+  mknod,
+}:
 mkDerivation {
   path = "usr.sbin/mtree";
   extraPaths = [ mknod.path ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/nbperf.nix b/pkgs/os-specific/bsd/netbsd/pkgs/nbperf.nix
index 3b52eae96c3b..47f1c872ac45 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/nbperf.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/nbperf.nix
@@ -1,3 +1,8 @@
-{ mkDerivation }:
-
-mkDerivation { path = "usr.bin/nbperf"; }
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.bin/nbperf";
+  meta.platforms = lib.platforms.unix;
+}
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/rpcgen.nix b/pkgs/os-specific/bsd/netbsd/pkgs/rpcgen.nix
index dc6ceb7bd634..152740d22cdf 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/rpcgen.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/rpcgen.nix
@@ -1,3 +1,8 @@
-{ mkDerivation }:
-
-mkDerivation { path = "usr.bin/rpcgen"; }
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.bin/rpcgen";
+  meta.platforms = lib.platforms.unix;
+}
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/stat/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/stat/package.nix
index f55bab160bc2..16d6dde8ce1d 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/stat/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/stat/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
   netbsdSetupHook,
@@ -21,4 +22,6 @@ mkDerivation {
     mandoc
     groff
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/tic.nix b/pkgs/os-specific/bsd/netbsd/pkgs/tic.nix
index 42772d1d7128..ec18be75b04e 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/tic.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/tic.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
   netbsdSetupHook,
@@ -31,4 +32,6 @@ mkDerivation {
     "usr.bin/tic"
     "tools/Makefile.host"
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/tsort.nix b/pkgs/os-specific/bsd/netbsd/pkgs/tsort.nix
index c844e48b4412..0702328bcb05 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/tsort.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/tsort.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
   netbsdSetupHook,
@@ -18,4 +19,6 @@ mkDerivation {
     mandoc
     groff
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/uudecode.nix b/pkgs/os-specific/bsd/netbsd/pkgs/uudecode.nix
index da3c9bb05dc0..aeec22de4d4d 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/uudecode.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/uudecode.nix
@@ -8,4 +8,6 @@ mkDerivation {
   path = "usr.bin/uudecode";
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux "-DNO_BASE64";
   NIX_LDFLAGS = lib.optional stdenv.hostPlatform.isDarwin "-lresolv";
+
+  meta.platforms = lib.platforms.unix;
 }
