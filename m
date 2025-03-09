From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] ideamaker: attempt using older openexr version
Date: Sun, 09 Mar 2025 15:35:49 +0000
Message-ID: <388453.patch.b64acec9a45b@nixpkgs.nixlore.dev>
In-Reply-To: <388453@nixpkgs.nixlore.dev>
References: <388453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388453/commits/b64acec9a45b73f790d6efa0d2927332d0601558
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ideamaker/bootstrap.patch |  15 ++
 pkgs/by-name/id/ideamaker/package.nix     | 170 ++++++++++++++--------
 2 files changed, 126 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/id/ideamaker/bootstrap.patch

diff --git a/pkgs/by-name/id/ideamaker/bootstrap.patch b/pkgs/by-name/id/ideamaker/bootstrap.patch
new file mode 100644
index 000000000000..8c61148b8bc2
--- /dev/null
+++ b/pkgs/by-name/id/ideamaker/bootstrap.patch
@@ -0,0 +1,15 @@
+diff -ur openexr-v2.2.0-src-orig/OpenEXR/bootstrap openexr-v2.2.0-src/OpenEXR/bootstrap
+--- OpenEXR/bootstrap	2015-03-31 01:02:41.000000000 -0400
++++ OpenEXR/bootstrap	2015-03-31 01:03:35.000000000 -0400
+@@ -47,11 +47,6 @@
+     fi
+ }
+ 
+-# Check if /usr/local/share/aclocal exists
+-if [ -d /usr/local/share/aclocal ]; then
+-	ACLOCAL_INCLUDE="$ACLOCAL_INCLUDE -I /usr/local/share/aclocal"
+-fi	
+-
+ run_cmd aclocal -I m4 $ACLOCAL_INCLUDE
+ run_cmd $LIBTOOLIZE --automake --copy
+ run_cmd automake --add-missing --copy
\ No newline at end of file
diff --git a/pkgs/by-name/id/ideamaker/package.nix b/pkgs/by-name/id/ideamaker/package.nix
index f43ca2035098..c0ef62eefb2d 100644
--- a/pkgs/by-name/id/ideamaker/package.nix
+++ b/pkgs/by-name/id/ideamaker/package.nix
@@ -3,6 +3,7 @@
   boost,
   c-blosc,
   common-updater-scripts,
+  copyDesktopItems,
   curl,
   dpkg,
   fetchFromGitHub,
@@ -17,7 +18,6 @@
   makeDesktopItem,
   nlopt,
   opencascade-occt_7_6,
-  openexr,
   openssl_1_1,
   openvdb,
   poly2tri-c,
@@ -26,37 +26,63 @@
   tbb,
   unzip,
   writeShellApplication,
+  automake,
+  libtool,
+  pkgconf,
+  autoconf,
+  zlib,
 }:
-stdenv.mkDerivation (finalAttrs: {
+let
   pname = "ideamaker";
   version = "5.1.4.8480";
-  src =
-    let
-      semver = lib.strings.concatStringsSep "." (
-        lib.lists.init (builtins.splitVersion finalAttrs.version)
-      );
-    in
-    fetchurl {
-      url = "https://downcdn.raise3d.com/ideamaker/release/${semver}/ideaMaker_${finalAttrs.version}-ubuntu_amd64.deb";
-      hash = "sha256-vOiHqdegFHqA1PYYvtXBQSIl+OVq2oyAT80ZFtaIxl8=";
+  semver = lib.strings.concatStringsSep "." (lib.lists.init (builtins.splitVersion version));
+  description = "Raise3D's 3D slicer software";
+  openexr_2_2_1 = stdenv.mkDerivation rec {
+    name = "openexr-2.2.1";
+
+    src = fetchurl {
+      url = "http://download.savannah.nongnu.org/releases/openexr/${name}.tar.gz";
+      sha256 = "1kdf2gqznsdinbd5vcmqnif442nyhdf9l7ckc51410qm2gv5m6lg";
     };
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
-    shared-mime-info
-    libsForQt5.wrapQtAppsHook
-  ];
+    patches = [
+      ./bootstrap.patch
+    ];
 
-  buildInputs = [
-    curl
-    libcork
-    libGLU
-    libsForQt5.quazip
-    nlopt
-    opencascade-occt_7_6
-    openssl_1_1
-    (openvdb.overrideAttrs {
+    outputs = [
+      "bin"
+      "dev"
+      "out"
+      "doc"
+    ];
+
+    preConfigure = ''
+      ./bootstrap
+    '';
+
+    nativeBuildInputs = [ pkgconf ];
+    buildInputs = [
+      autoconf
+      automake
+      libtool
+    ];
+    propagatedBuildInputs = [
+      ilmbase
+      zlib
+    ];
+
+    enableParallelBuilding = true;
+
+    meta = {
+      homepage = "http://www.openexr.com/";
+      license = lib.licenses.bsd3;
+      platforms = lib.platforms.all;
+      maintainers = with lib.maintainers; [ wkennington ];
+    };
+  };
+
+  openvdb_5_0_0 = (
+    openvdb.overrideAttrs {
       # attempting to build https://github.com/NixOS/nixpkgs/commit/7053b097de9334b07f6b74476b6b206542695731
       version = "5.0.0";
       outputs = [ "out" ];
@@ -71,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       buildInputs = [
         unzip
-        openexr
+        openexr_2_2_1
         boost
         tbb
         jemalloc
@@ -104,9 +130,35 @@ stdenv.mkDerivation (finalAttrs: {
 
       installFlags = ''DESTDIR=$(out)'';
 
-      NIX_CFLAGS_COMPILE = "-I${openexr.dev}/include/OpenEXR -I${ilmbase.dev}/include/OpenEXR/";
+      NIX_CFLAGS_COMPILE = "-I${openexr_2_2_1.dev}/include/OpenEXR -I${ilmbase.dev}/include/OpenEXR/";
       NIX_LDFLAGS = "-lboost_iostreams";
-    })
+    }
+  );
+in
+stdenv.mkDerivation {
+  inherit pname version;
+  src = fetchurl {
+    url = "https://downcdn.raise3d.com/ideamaker/release/${semver}/ideaMaker_${version}-ubuntu_amd64.deb";
+    hash = "sha256-vOiHqdegFHqA1PYYvtXBQSIl+OVq2oyAT80ZFtaIxl8=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    dpkg
+    shared-mime-info
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    curl
+    libcork
+    libGLU
+    libsForQt5.quazip
+    nlopt
+    opencascade-occt_7_6
+    openssl_1_1
+    openvdb_5_0_0
     poly2tri-c
     tbb
   ];
@@ -134,37 +186,37 @@ stdenv.mkDerivation (finalAttrs: {
     install -D usr/share/ideamaker/icons/ideamaker-icon.png \
       $out/share/pixmaps/ideamaker.png
 
-    ln -s ${finalAttrs.desktopItem}/share/applications $out/share/
-
     runHook postInstall
   '';
 
-  desktopItem = makeDesktopItem {
-    name = "ideamaker";
-    exec = "ideamaker";
-    icon = "ideamaker";
-    desktopName = "Ideamaker";
-    comment = "ideaMaker - www.raise3d.com";
-    categories = [
-      "Qt"
-      "Utility"
-      "3DGraphics"
-      "Viewer"
-      "Engineering"
-    ];
-    genericName = finalAttrs.meta.description;
-    mimeTypes = [
-      "application/x-ideamaker"
-      "model/3mf"
-      "model/obj"
-      "model/stl"
-      "text/x.gcode"
-    ];
-    noDisplay = false;
-    startupNotify = true;
-    terminal = false;
-    type = "Application";
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ideamaker";
+      exec = "ideamaker";
+      icon = "ideamaker";
+      desktopName = "Ideamaker";
+      comment = "ideaMaker - www.raise3d.com";
+      categories = [
+        "Qt"
+        "Utility"
+        "3DGraphics"
+        "Viewer"
+        "Engineering"
+      ];
+      genericName = description;
+      mimeTypes = [
+        "application/x-ideamaker"
+        "model/3mf"
+        "model/obj"
+        "model/stl"
+        "text/x.gcode"
+      ];
+      noDisplay = false;
+      startupNotify = true;
+      terminal = false;
+      type = "Application";
+    })
+  ];
 
   passthru.updateScript = lib.getExe (writeShellApplication {
     name = "ideamaker-update-script";
@@ -183,12 +235,12 @@ stdenv.mkDerivation (finalAttrs: {
   });
 
   meta = {
+    inherit description;
     homepage = "https://www.raise3d.com/ideamaker/";
     changelog = "https://www.raise3d.com/download/ideamaker-release-notes/";
-    description = "Raise3D's 3D slicer software";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ cjshearer ];
   };
-})
+}
