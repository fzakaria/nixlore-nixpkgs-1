From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu: add g prefix for compatibility of macos homebrew
Date: Thu, 19 Jun 2025 14:07:28 +0000
Message-ID: <418166.patch.596b5da29f83@nixpkgs.nixlore.dev>
In-Reply-To: <418166@nixpkgs.nixlore.dev>
References: <418166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418166/commits/596b5da29f83449893705aab68ee5ca11bab95e4
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/ed/package.nix                |  9 ++++++--
 pkgs/by-name/in/indent/package.nix            |  9 +++++++-
 pkgs/by-name/in/inetutils/package.nix         |  6 +++++
 pkgs/by-name/ma/man-db/package.nix            |  5 ++++-
 pkgs/by-name/ti/time/package.nix              |  9 +++++++-
 pkgs/by-name/un/units/package.nix             |  6 ++++-
 pkgs/by-name/wh/which/package.nix             |  9 +++++++-
 .../tools/build-managers/gnumake/default.nix  |  8 +++++--
 .../tools/misc/libtool/default.nix            |  9 +++++++-
 .../tools/misc/libtool/libtool2.nix           |  9 +++++++-
 pkgs/tools/archivers/gnutar/default.nix       |  9 +++++++-
 pkgs/tools/misc/findutils/default.nix         |  9 ++++++--
 pkgs/tools/text/gnugrep/default.nix           | 17 ++++++++------
 pkgs/tools/text/gnupatch/default.nix          | 15 +++++++++----
 pkgs/tools/text/gnused/default.nix            |  8 ++++++-
 pkgs/top-level/all-packages.nix               | 22 +++++++++++++++++++
 16 files changed, 133 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ed/ed/package.nix b/pkgs/by-name/ed/ed/package.nix
index 334b5ddc35a1..def6a1865a88 100644
--- a/pkgs/by-name/ed/ed/package.nix
+++ b/pkgs/by-name/ed/ed/package.nix
@@ -5,6 +5,7 @@
   runtimeShellPackage,
   stdenv,
   testers,
+  withPrefix ? false,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus cannot use
@@ -12,6 +13,10 @@
 # place) that are needed here should be directly included together as regular
 # files.
 
+let
+  prefix = lib.optionalString withPrefix "g";
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "ed";
   version = "1.21.1";
@@ -27,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "CC=${stdenv.cc.targetPrefix}cc"
-  ];
+  ] ++ lib.optional withPrefix "--program-prefix=g";
 
   strictDeps = true;
 
@@ -53,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
       full-screen editors such as GNU Emacs or GNU Moe.
     '';
     license = lib.licenses.gpl3Plus;
-    mainProgram = "ed";
+    mainProgram = prefix + "ed";
     maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/in/indent/package.nix b/pkgs/by-name/in/indent/package.nix
index 9d5647d8790c..a618f5e51199 100644
--- a/pkgs/by-name/in/indent/package.nix
+++ b/pkgs/by-name/in/indent/package.nix
@@ -7,8 +7,13 @@
   texinfo,
   buildPackages,
   pkgsStatic,
+  withPrefix ? false,
 }:
 
+let
+  prefix = lib.optionalString withPrefix "g";
+in
+
 stdenv.mkDerivation rec {
   pname = "indent";
   version = "2.2.13";
@@ -31,6 +36,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  configureFlags = lib.optional withPrefix "--program-prefix=g";
+
   # avoid https://savannah.gnu.org/bugs/?64751
   postPatch = ''
     sed -E -i '/output\/else-comment-2-br(-ce)?.c/d' regression/TEST
@@ -59,7 +66,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://www.gnu.org/software/indent/";
     description = "Source code reformatter";
-    mainProgram = "indent";
+    mainProgram = prefix + "indent";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.mmahut ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/in/inetutils/package.nix b/pkgs/by-name/in/inetutils/package.nix
index 8908c5b906b9..85bc9cf92b72 100644
--- a/pkgs/by-name/in/inetutils/package.nix
+++ b/pkgs/by-name/in/inetutils/package.nix
@@ -8,8 +8,13 @@
   apparmorRulesFromClosure,
   libxcrypt,
   util-linux,
+  withPrefix ? false,
 }:
 
+let
+  prefix = lib.optionalString withPrefix "g";
+in
+
 stdenv.mkDerivation rec {
   pname = "inetutils";
   version = "2.6";
@@ -59,6 +64,7 @@ stdenv.mkDerivation rec {
       "--disable-rlogin"
       "--disable-rexec"
     ]
+    ++ lib.optional withPrefix "--program-prefix=g"
     ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-servers";
 
   doCheck = true;
diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index 91f7c330e0b7..b4614f0f9a01 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -14,11 +14,13 @@
   stdenv,
   util-linuxMinimal,
   zstd,
+  withPrefix ? false,
 }:
 
 let
   libiconv' =
     if stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD then libiconvReal else libiconv;
+  prefix = lib.optionalString withPrefix "g";
 in
 stdenv.mkDerivation rec {
   pname = "man-db";
@@ -79,6 +81,7 @@ stdenv.mkDerivation rec {
     ++ lib.optionals util-linuxMinimal.hasCol [
       "--with-col=${util-linuxMinimal}/bin/col"
     ]
+    ++ lib.optional withPrefix "--program-prefix=g"
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "ac_cv_func__set_invalid_parameter_handler=no"
       "ac_cv_func_posix_fadvise=no"
@@ -127,6 +130,6 @@ stdenv.mkDerivation rec {
     description = "Implementation of the standard Unix documentation system accessed using the man command";
     license = licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    mainProgram = "man";
+    mainProgram = prefix + "man";
   };
 }
diff --git a/pkgs/by-name/ti/time/package.nix b/pkgs/by-name/ti/time/package.nix
index dca11222ef24..ac11c65c3c7c 100644
--- a/pkgs/by-name/ti/time/package.nix
+++ b/pkgs/by-name/ti/time/package.nix
@@ -2,8 +2,13 @@
   lib,
   stdenv,
   fetchurl,
+  withPrefix ? false,
 }:
 
+let
+  prefix = lib.optionalString withPrefix "g";
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "time";
   version = "1.9";
@@ -18,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./time-1.9-implicit-func-decl-clang.patch
   ];
 
+  configureFlags = lib.optional withPrefix "--program-prefix=g";
+
   meta = {
     description = "Tool that runs programs and summarizes the system resources they use";
     longDescription = ''
@@ -36,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     homepage = "https://www.gnu.org/software/time/";
     platforms = lib.platforms.unix;
-    mainProgram = "time";
+    mainProgram = prefix + "time";
   };
 })
diff --git a/pkgs/by-name/un/units/package.nix b/pkgs/by-name/un/units/package.nix
index e672c87df5fe..e275503f9a58 100644
--- a/pkgs/by-name/un/units/package.nix
+++ b/pkgs/by-name/un/units/package.nix
@@ -5,12 +5,14 @@
   readline,
   stdenv,
   enableCurrenciesUpdater ? true,
+  withPrefix ? false,
 }:
 
 let
   pythonEnv = python3.withPackages (p: [
     p.requests
   ]);
+  prefix = lib.optionalString withPrefix "g";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "units";
@@ -40,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "#!/usr/bin/env python" ${pythonEnv}/bin/python
   '';
 
+  configureFlags = lib.optional withPrefix "--program-prefix=g";
+
   postInstall = lib.optionalString enableCurrenciesUpdater ''
     cp units_cur ${placeholder "out"}/bin/
   '';
@@ -71,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
       the standard data file.
     '';
     license = with lib.licenses; [ gpl3Plus ];
-    mainProgram = "units";
+    mainProgram = prefix + "units";
     maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/wh/which/package.nix b/pkgs/by-name/wh/which/package.nix
index c03d7a711da9..c6fda9d95da5 100644
--- a/pkgs/by-name/wh/which/package.nix
+++ b/pkgs/by-name/wh/which/package.nix
@@ -3,8 +3,13 @@
   stdenv,
   fetchurl,
   directoryListingUpdater,
+  withPrefix ? false,
 }:
 
+let
+  prefix = lib.optionalString withPrefix "g";
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "which";
   version = "2.23";
@@ -17,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   enableParallelBuilding = true;
 
+  configureFlags = lib.optional withPrefix "--program-prefix=g";
+
   passthru.updateScript = directoryListingUpdater {
     inherit (finalAttrs) pname version;
     url = "https://ftp.gnu.org/gnu/which/";
@@ -27,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Shows the full path of (shell) commands";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ mdaniels5757 ];
-    mainProgram = "which";
+    mainProgram = prefix + "which";
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
index 81cfedf6f604..99af2fa6ddad 100644
--- a/pkgs/development/tools/build-managers/gnumake/default.nix
+++ b/pkgs/development/tools/build-managers/gnumake/default.nix
@@ -9,10 +9,12 @@
   inBootstrap ? false,
   pkg-config,
   gnumake,
+  withPrefix ? false,
 }:
 
 let
   guileEnabled = guileSupport && !inBootstrap;
+  prefix = lib.optionalString withPrefix "g";
 in
 
 stdenv.mkDerivation rec {
@@ -43,7 +45,9 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = lib.optionals guileEnabled [ guile ];
 
-  configureFlags = lib.optional guileEnabled "--with-guile";
+  configureFlags =
+    lib.optional guileEnabled "--with-guile"
+    ++ lib.optional withPrefix "--program-prefix=g";
 
   outputs = [
     "out"
@@ -73,7 +77,7 @@ stdenv.mkDerivation rec {
 
     license = licenses.gpl3Plus;
     maintainers = [ ];
-    mainProgram = "make";
+    mainProgram = prefix + "make";
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/tools/misc/libtool/default.nix b/pkgs/development/tools/misc/libtool/default.nix
index 2fcc7a03626d..2930ee7d17a9 100644
--- a/pkgs/development/tools/misc/libtool/default.nix
+++ b/pkgs/development/tools/misc/libtool/default.nix
@@ -4,8 +4,13 @@
   fetchurl,
   m4,
   perl,
+  withPrefix ? false,
 }:
 
+let
+  prefix = lib.optionalString withPrefix "g";
+in
+
 stdenv.mkDerivation rec {
   pname = "libtool";
   version = "1.5.26";
@@ -18,6 +23,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ m4 ];
   buildInputs = [ perl ];
 
+  configureFlags = lib.optional withPrefix "--program-prefix=g";
+
   # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
   # "fixed" path in generated files!
   dontPatchShebangs = true;
@@ -41,6 +48,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
 
-    mainProgram = "libtool";
+    mainProgram = prefix + "libtool";
   };
 }
diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index 4f50293ca64d..e1227a12e4c1 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -6,6 +6,7 @@
   runtimeShell,
   updateAutotoolsGnuConfigScriptsHook,
   file,
+  withPrefix ? false,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -13,6 +14,10 @@
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.
 
+let
+  prefix = lib.optionalString withPrefix "g";
+in
+
 stdenv.mkDerivation rec {
   pname = "libtool";
   version = "2.5.4";
@@ -42,6 +47,8 @@ stdenv.mkDerivation rec {
       touch doc/libtoolize.1
     '';
 
+  configureFlags = lib.optional withPrefix "--program-prefix=g";
+
   strictDeps = true;
   # As libtool is an early bootstrap dependency try hard not to
   # add autoconf and automake or help2man dependencies here. That way we can
@@ -83,6 +90,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = [ ];
     platforms = platforms.unix;
-    mainProgram = "libtool";
+    mainProgram = prefix + "libtool";
   };
 }
diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
index 02eae53b58e0..cc9d25982a96 100644
--- a/pkgs/tools/archivers/gnutar/default.nix
+++ b/pkgs/tools/archivers/gnutar/default.nix
@@ -7,6 +7,7 @@
   libintl,
   aclSupport ? lib.meta.availableOn stdenv.hostPlatform acl,
   acl,
+  withPrefix ? false,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -14,6 +15,10 @@
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.
 
+let
+  prefix = lib.optionalString withPrefix "g";
+in
+
 stdenv.mkDerivation rec {
   pname = "gnutar";
   version = "1.35";
@@ -62,6 +67,8 @@ stdenv.mkDerivation rec {
     else
       null;
 
+  configureFlags = lib.optional withPrefix "--program-prefix=g";
+
   doCheck = false; # fails
   doInstallCheck = false; # fails
 
@@ -86,7 +93,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Plus;
 
     maintainers = with lib.maintainers; [ RossComputerGuy ];
-    mainProgram = "tar";
+    mainProgram = prefix + "tar";
     platforms = lib.platforms.all;
 
     priority = 10;
diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index e7d4f5bbd34d..00ebbb665f83 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   updateAutotoolsGnuConfigScriptsHook,
   coreutils,
+  withPrefix ? false,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -11,6 +12,10 @@
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.
 
+let
+  prefix = lib.optionalString withPrefix "g";
+in
+
 stdenv.mkDerivation rec {
   pname = "findutils";
   version = "4.10.0";
@@ -48,7 +53,7 @@ stdenv.mkDerivation rec {
     # configure where it is. Covers the cross and native case alike.
     "SORT=${coreutils}/bin/sort"
     "--localstatedir=/var/cache"
-  ];
+  ] ++ lib.optional withPrefix "--program-prefix=g";
 
   CFLAGS = lib.optionals stdenv.hostPlatform.isDarwin [
     # TODO: Revisit upstream issue https://savannah.gnu.org/bugs/?59972
@@ -101,6 +106,6 @@ stdenv.mkDerivation rec {
 
     license = lib.licenses.gpl3Plus;
 
-    mainProgram = "find";
+    mainProgram = prefix + "find";
   };
 }
diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
index a988f43b8ca8..51d1df96c604 100644
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -8,6 +8,7 @@
   libiconv,
   perl,
   runtimeShellPackage,
+  withPrefix ? false,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -17,6 +18,7 @@
 
 let
   version = "3.12";
+  prefix = lib.optionalString withPrefix "g";
 in
 
 stdenv.mkDerivation {
@@ -70,18 +72,19 @@ stdenv.mkDerivation {
   preConfigure = ''
     export MKDIR_P="mkdir -p"
   '';
+  configureFlags = lib.optional withPrefix "--program-prefix=g";
 
   enableParallelBuilding = true;
 
   # Fix reference to sh in bootstrap-tools, and invoke grep via
   # absolute path rather than looking at argv[0].
   postInstall = ''
-    rm $out/bin/egrep $out/bin/fgrep
-    echo "#! /bin/sh" > $out/bin/egrep
-    echo "exec $out/bin/grep -E \"\$@\"" >> $out/bin/egrep
-    echo "#! /bin/sh" > $out/bin/fgrep
-    echo "exec $out/bin/grep -F \"\$@\"" >> $out/bin/fgrep
-    chmod +x $out/bin/egrep $out/bin/fgrep
+    rm $out/bin/${prefix}egrep $out/bin/${prefix}fgrep
+    echo "#! /bin/sh" > $out/bin/${prefix}egrep
+    echo "exec $out/bin/${prefix}grep -E \"\$@\"" >> $out/bin/${prefix}egrep
+    echo "#! /bin/sh" > $out/bin/${prefix}fgrep
+    echo "exec $out/bin/${prefix}grep -F \"\$@\"" >> $out/bin/${prefix}fgrep
+    chmod +x $out/bin/${prefix}egrep $out/bin/${prefix}fgrep
   '';
 
   meta = with lib; {
@@ -101,7 +104,7 @@ stdenv.mkDerivation {
       maintainers.m00wl
     ];
     platforms = platforms.all;
-    mainProgram = "grep";
+    mainProgram = prefix + "grep";
   };
 
   passthru = {
diff --git a/pkgs/tools/text/gnupatch/default.nix b/pkgs/tools/text/gnupatch/default.nix
index e370b1cb11f8..747da38c09fe 100644
--- a/pkgs/tools/text/gnupatch/default.nix
+++ b/pkgs/tools/text/gnupatch/default.nix
@@ -4,8 +4,13 @@
   fetchurl,
   ed,
   autoreconfHook,
+  withPrefix ? false,
 }:
 
+let
+  prefix = lib.optionalString withPrefix "g";
+in
+
 stdenv.mkDerivation rec {
   pname = "patch";
   version = "2.8";
@@ -22,16 +27,18 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "ac_cv_func_strnlen_working=yes"
-  ];
+  configureFlags =
+    lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      "ac_cv_func_strnlen_working=yes"
+    ]
+    ++ lib.optional withPrefix "--program-prefix=g";
 
   doCheck = stdenv.hostPlatform.libc != "musl"; # not cross;
   nativeCheckInputs = [ ed ];
 
   meta = {
     description = "GNU Patch, a program to apply differences to files";
-    mainProgram = "patch";
+    mainProgram = prefix + "patch";
 
     longDescription = ''
       GNU Patch takes a patch file containing a difference listing
diff --git a/pkgs/tools/text/gnused/default.nix b/pkgs/tools/text/gnused/default.nix
index 14465e3fb4f2..cb219441e413 100644
--- a/pkgs/tools/text/gnused/default.nix
+++ b/pkgs/tools/text/gnused/default.nix
@@ -4,8 +4,13 @@
   fetchurl,
   updateAutotoolsGnuConfigScriptsHook,
   perl,
+  withPrefix ? false,
 }:
 
+let
+  prefix = lib.optionalString withPrefix "g";
+in
+
 stdenv.mkDerivation rec {
   pname = "gnused";
   version = "4.9";
@@ -25,6 +30,7 @@ stdenv.mkDerivation rec {
     perl
   ];
   preConfigure = "patchShebangs ./build-aux/help2man";
+  configureFlags = lib.optional withPrefix "--program-prefix=g";
 
   # Prevents attempts of running 'help2man' on cross-built binaries.
   PERL = if stdenv.hostPlatform == stdenv.buildPlatform then null else "missing";
@@ -46,6 +52,6 @@ stdenv.mkDerivation rec {
 
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ mic92 ];
-    mainProgram = "sed";
+    mainProgram = prefix + "sed";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9130c143f7c6..da4e7be313bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2980,6 +2980,7 @@ with pkgs;
   };
 
   findutils = callPackage ../tools/misc/findutils { };
+  findutils-prefixed = findutils.override { withPrefix = true; };
 
   bsd-fingerd = bsd-finger.override {
     buildProduct = "daemon";
@@ -3110,8 +3111,10 @@ with pkgs;
   gnucap-full = gnucap.withPlugins (p: [ p.verilog ]);
 
   gnugrep = callPackage ../tools/text/gnugrep { };
+  gnugrep-prefixed = gnugrep.override { withPrefix = true; };
 
   gnupatch = callPackage ../tools/text/gnupatch { };
+  gnupatch-prefixed = gnupatch.override { withPrefix = true; };
 
   gnupg1compat = callPackage ../tools/security/gnupg/1compat.nix { };
   gnupg1 = gnupg1compat; # use config.packageOverrides if you prefer original gnupg1
@@ -3129,8 +3132,22 @@ with pkgs;
   gnuplot_aquaterm = gnuplot.override { aquaterm = true; };
 
   gnused = callPackage ../tools/text/gnused { };
+  gnused-prefixed = gnused.override { withPrefix = true; };
 
   gnutar = callPackage ../tools/archivers/gnutar { };
+  gnutar-prefixed = gnutar.override { withPrefix = true; };
+
+  ed-prefixed = ed.override { withPrefix = true; };
+
+  indent-prefixed = indent.override { withPrefix = true; };
+
+  inetutils-prefixed = inetutils.override { withPrefix = true; };
+
+  time-prefixed = time.override { withPrefix = true; };
+
+  units-prefixed = units.override { withPrefix = true; };
+
+  which-prefixed = which.override { withPrefix = true; };
 
   inherit (callPackage ../development/tools/godot { })
     godot3
@@ -3748,6 +3765,7 @@ with pkgs;
   };
 
   man = man-db;
+  man-db-prefixed = man-db.override { withPrefix = true; };
 
   mangohud = callPackage ../tools/graphics/mangohud {
     libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
@@ -7339,6 +7357,8 @@ with pkgs;
   m4 = gnum4;
 
   gnumake = callPackage ../development/tools/build-managers/gnumake { };
+  gnumake-prefixed = gnumake.override { withPrefix = true; };
+
   gradle-packages = import ../development/tools/build-managers/gradle {
     inherit
       jdk17
@@ -7412,10 +7432,12 @@ with pkgs;
   kustomize-sops = callPackage ../development/tools/kustomize/kustomize-sops.nix { };
 
   libtool = libtool_2;
+  libtool-prefixed = libtool-prefixed_2;
 
   libtool_1_5 = callPackage ../development/tools/misc/libtool { };
 
   libtool_2 = callPackage ../development/tools/misc/libtool/libtool2.nix { };
+  libtool-prefixed_2 = libtool_2.override { withPrefix = true; };
 
   linuxkit = callPackage ../development/tools/misc/linuxkit {
     inherit (darwin) sigtool;
