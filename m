From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/27] glibc: make it easier to work with a dev shell
Date: Wed, 05 Feb 2025 08:58:13 +0000
Message-ID: <379542.patch.6585c8e80acd@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542/commits/6585c8e80acdb8a2d195decc3cdf7763a96c549c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating the build directory in `..` may be OK in a sandbox, but this
makes it unnecessarily annoying when trying to work with this in a
source-checkout.

Hence, move the `build/` directory into the source tree.
---
 pkgs/development/libraries/glibc/common.nix  |  6 +++---
 pkgs/development/libraries/glibc/default.nix |  4 ++--
 pkgs/development/libraries/glibc/locales.nix | 10 +++++-----
 pkgs/development/libraries/glibc/mtrace.nix  |  2 +-
 4 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 664c373caa2d..21cd780e19b2 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -290,10 +290,10 @@ stdenv.mkDerivation (
             sed -i "$i" -e "s^/bin/pwd^$PWD_P^g"
         done
 
-        mkdir ../build
-        cd ../build
+        mkdir build
+        cd build
 
-        configureScript="`pwd`/../$sourceRoot/configure"
+        configureScript="`pwd`/../configure"
       ''
       + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
         sed -i s/-lgcc_eh//g "../$sourceRoot/Makeconfig"
diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 68ea0b1f0fb9..987c8dd7f199 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -119,7 +119,7 @@ in
       + (
         if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
           ''
-            echo SUPPORTED-LOCALES=C.UTF-8/UTF-8 > ../glibc-2*/localedata/SUPPORTED
+            echo SUPPORTED-LOCALES=C.UTF-8/UTF-8 > ../localedata/SUPPORTED
             # Don't install C.utf-8 into the archive, but into $out/lib/locale: on non-NixOS
             # systems with an empty /usr/lib/locale/locale-archive, glibc would fall back to
             # $libdir/locale/C.utf-8 instead of the locale archive of pkgs.glibc. See also #347965.
@@ -139,7 +139,7 @@ in
             # evaluating buildPackages.glibc when glibc hasn't come from stdenv
             # (e.g. on musl)." https://github.com/NixOS/nixpkgs/pull/259964
             ''
-              pushd ../glibc-2*/localedata
+              pushd ../localedata
               export I18NPATH=$PWD GCONV_PATH=$PWD/../iconvdata
               mkdir -p $NIX_BUILD_TOP/${pkgsBuildBuild.glibc}/lib/locale
               ${lib.getBin pkgsBuildBuild.glibc}/bin/localedef \
diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
index 98f04f22dbcd..9a812894dc40 100644
--- a/pkgs/development/libraries/glibc/locales.nix
+++ b/pkgs/development/libraries/glibc/locales.nix
@@ -64,17 +64,17 @@
           export inst_complocaledir="$TMPDIR/"${buildPackages.glibc.out}/lib/locale
           mkdir -p "$inst_complocaledir"
 
-          echo 'C.UTF-8/UTF-8 \' >> ../glibc-2*/localedata/SUPPORTED
+          echo 'C.UTF-8/UTF-8 \' >> ../localedata/SUPPORTED
 
           # Hack to allow building of the locales (needed since glibc-2.12)
-          substituteInPlace ../glibc-2*/localedata/Makefile \
+          substituteInPlace ../localedata/Makefile \
             --replace-fail '$(rtld-prefix) $(common-objpfx)locale/localedef' 'localedef $(LOCALEDEF_FLAGS)'
         ''
         + lib.optionalString (!allLocales) ''
           # Check that all locales to be built are supported
           echo -n '${lib.concatMapStrings (s: s + " \\\n") locales}' \
             | sort -u > locales-to-build.txt
-          cat ../glibc-2*/localedata/SUPPORTED | grep ' \\' \
+          cat ../localedata/SUPPORTED | grep ' \\' \
             | sort -u > locales-supported.txt
           comm -13 locales-supported.txt locales-to-build.txt \
             > locales-unsupported.txt
@@ -86,7 +86,7 @@
             false
           fi
 
-          echo SUPPORTED-LOCALES='${toString locales}' > ../glibc-2*/localedata/SUPPORTED
+          echo SUPPORTED-LOCALES='${toString locales}' > ../localedata/SUPPORTED
         '';
 
       makeFlags = (previousAttrs.makeFlags or [ ]) ++ [
@@ -97,7 +97,7 @@
       installPhase = ''
         mkdir -p "$out/lib/locale" "$out/share/i18n"
         cp -v "$TMPDIR/$NIX_STORE/"*"/lib/locale/locale-archive" "$out/lib/locale"
-        cp -v ../glibc-2*/localedata/SUPPORTED "$out/share/i18n/SUPPORTED"
+        cp -v ../localedata/SUPPORTED "$out/share/i18n/SUPPORTED"
       '';
 
       setupHook = writeText "locales-setup-hook.sh" ''
diff --git a/pkgs/development/libraries/glibc/mtrace.nix b/pkgs/development/libraries/glibc/mtrace.nix
index c9d5369e13c2..d8e7646d90df 100644
--- a/pkgs/development/libraries/glibc/mtrace.nix
+++ b/pkgs/development/libraries/glibc/mtrace.nix
@@ -15,7 +15,7 @@ glibc.overrideAttrs (oldAttrs: {
     runHook preBuild
 
     mkdir malloc
-    make -C ../glibc-${glibc.minorRelease}/malloc objdir=`pwd` `pwd`/malloc/mtrace;
+    make -C ../malloc objdir=`pwd` `pwd`/malloc/mtrace;
 
     runHook postBuild
   '';
