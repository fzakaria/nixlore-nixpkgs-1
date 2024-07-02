From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lazarus-qt6: init at 3.4-0
Date: Tue, 02 Jul 2024 13:13:25 +0000
Message-ID: <324035.patch.ea0f38754d3c@nixpkgs.nixlore.dev>
In-Reply-To: <324035@nixpkgs.nixlore.dev>
References: <324035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324035/commits/ea0f38754d3ce593f1757b784358311f3bc09ade
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fpc/lazarus.nix | 90 +++++++++++++++-------
 pkgs/top-level/all-packages.nix            |  9 ++-
 2 files changed, 70 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
index ba2eeada5e46..befe9dd7c073 100644
--- a/pkgs/development/compilers/fpc/lazarus.nix
+++ b/pkgs/development/compilers/fpc/lazarus.nix
@@ -1,36 +1,59 @@
-{ stdenv, lib, fetchurl, makeWrapper, writeText
-, fpc, gtk2, glib, pango, atk, gdk-pixbuf
-, libXi, xorgproto, libX11, libXext
-, gdb, gnumake, binutils
-, withQt ? false, qtbase ? null, libqt5pas ? null, wrapQtAppsHook ? null
+{ stdenv
+, lib
+, fetchurl
+, makeWrapper
+, writeText
+, fpc
+, gtk2
+, glib
+, pango
+, atk
+, gdk-pixbuf
+, libXi
+, xorgproto
+, libX11
+, libXext
+, gdb
+, gnumake
+, binutils
+, withQt ? false
+, qtbase ? null
+, libqtpas ? null
+, wrapQtAppsHook ? null
 }:
 
 # TODO:
 #  1. the build date is embedded in the binary through `$I %DATE%` - we should dump that
 
 let
-  version = "3.2-0";
+  version = "3.4-0";
+
+  qtVersion = lib.versions.major qtbase.version;
+
+  LCL_PLATFORM = if withQt then "qt${qtVersion}" else "gtk2";
 
   # as of 2.0.10 a suffix is being added. That may or may not disappear and then
   # come back, so just leave this here.
   majorMinorPatch = v:
     builtins.concatStringsSep "." (lib.take 2 (lib.splitVersion v));
 
-  overrides = writeText "revision.inc" (lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v:
-    "const ${k} = '${v}';") {
+  overrides = writeText "revision.inc" (lib.concatStringsSep "\n" (lib.mapAttrsToList
+    (k: v:
+      "const ${k} = '${v}';")
+    {
       # this is technically the SVN revision but as we don't have that replace
       # it with the version instead of showing "Unknown"
       RevisionStr = version;
     }));
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lazarus-${LCL_PLATFORM}";
   inherit version;
 
   src = fetchurl {
     url = "mirror://sourceforge/lazarus/Lazarus%20Zip%20_%20GZip/Lazarus%20${majorMinorPatch version}/lazarus-${version}.tar.gz";
-    sha256 = "69f43f0a10b9e09deea5f35094c73b84464b82d3f40d8a2fcfcb5a5ab03c6edf";
+    hash = "sha256-snwP6r+Q70kDSs/7cZR9Pud9TM9ZfTSEc/XFokhegP8=";
   };
 
   postPatch = ''
@@ -38,12 +61,20 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
+    atk
+    fpc
+    gdk-pixbuf
+    glib
     # we need gtk2 unconditionally as that is the default target when building applications with lazarus
-    fpc gtk2 glib libXi xorgproto
-    libX11 libXext pango atk
-    stdenv.cc gdk-pixbuf
+    gtk2
+    libX11
+    libXext
+    libXi
+    pango
+    stdenv.cc
+    xorgproto
   ]
-  ++ lib.optionals withQt [ libqt5pas qtbase ];
+  ++ lib.optionals withQt [ libqtpas qtbase ];
 
   # Disable parallel build, errors:
   #  Fatal: (1018) Compilation aborted
@@ -62,7 +93,7 @@ stdenv.mkDerivation rec {
     "bigide"
   ];
 
-  LCL_PLATFORM = if withQt then "qt5" else "gtk2";
+  env = { inherit LCL_PLATFORM; };
 
   NIX_LDFLAGS = lib.concatStringsSep " " ([
     "-L${stdenv.cc.cc.lib}/lib"
@@ -80,8 +111,8 @@ stdenv.mkDerivation rec {
     "-lpango-1.0"
   ]
   ++ lib.optionals withQt [
-    "-L${lib.getLib libqt5pas}/lib"
-    "-lQt5Pas"
+    "-L${lib.getLib libqtpas}/lib"
+    "-lQt${qtVersion}Pas"
   ]);
 
   preBuild = ''
@@ -91,21 +122,24 @@ stdenv.mkDerivation rec {
       --replace '/usr/fpcsrc' "$out/share/fpcsrc"
   '';
 
-  postInstall = let
-    ldFlags = ''$(echo "$NIX_LDFLAGS" | sed -re 's/-rpath [^ ]+//g')'';
-  in ''
-    wrapProgram $out/bin/startlazarus \
-      --prefix NIX_LDFLAGS ' ' "${ldFlags}" \
-      --prefix NIX_LDFLAGS_${binutils.suffixSalt} ' ' "${ldFlags}" \
-      --prefix LCL_PLATFORM ' ' "$LCL_PLATFORM" \
-      --prefix PATH ':' "${lib.makeBinPath [ fpc gdb gnumake binutils ]}"
-  '';
+  postInstall =
+    let
+      ldFlags = ''$(echo "$NIX_LDFLAGS" | sed -re 's/-rpath [^ ]+//g')'';
+    in
+    ''
+      wrapProgram $out/bin/startlazarus \
+        --prefix NIX_LDFLAGS ' ' "${ldFlags}" \
+        --prefix NIX_LDFLAGS_${binutils.suffixSalt} ' ' "${ldFlags}" \
+        --prefix LCL_PLATFORM ' ' "$LCL_PLATFORM" \
+        --prefix PATH ':' "${lib.makeBinPath [ fpc gdb gnumake binutils ]}"
+    '';
 
   meta = with lib; {
     description = "Graphical IDE for the FreePascal language";
     homepage = "https://www.lazarus.freepascal.org";
-    license = licenses.gpl2Plus ;
+    license = licenses.gpl2Plus;
     maintainers = with maintainers; [ raskin ];
     platforms = platforms.linux;
+    mainProgram = "lazarus-ide";
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d9d907153c6..2185e1dd6b90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16106,11 +16106,18 @@ with pkgs;
     fpc = fpc;
   };
 
-  lazarus-qt = libsForQt5.callPackage ../development/compilers/fpc/lazarus.nix {
+  lazarus-qt5 = libsForQt5.callPackage ../development/compilers/fpc/lazarus.nix {
     fpc = fpc;
     withQt = true;
   };
 
+  lazarus-qt6 = qt6Packages.callPackage ../development/compilers/fpc/lazarus.nix {
+    fpc = fpc;
+    withQt = true;
+  };
+
+  lazarus-qt = lazarus-qt5;
+
   lessc = nodePackages.less;
 
   liquibase = callPackage ../development/tools/database/liquibase { };
