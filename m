From: "macronova" <trivial@invariantspace.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] Update key signature and format
Date: Fri, 16 Aug 2024 00:53:57 +0000
Message-ID: <334984.patch.526197eff987@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984/commits/526197eff9878135a123516d6bbaab213ab6c2ed
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  2 +-
 .../wallpaper-engine-plugin/default.nix       | 47 ++++++++++++++-----
 2 files changed, 35 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fc3cb9791f5c..f7a752116ef8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13822,7 +13822,7 @@
     matrix = "@macronova:invariantspace.com";
     github = "Sicheng-Pan";
     githubId = 60079945;
-    keys = [ { fingerprint = "49D3 FFDA 4D30 DDEE 68EF  AE84 EBC4 A200 6737 3921"; } ];
+    keys = [ { fingerprint = "7590 C9DD E19D 4497 9EE9  0B14 CE96 9670 FB4B 4A56"; } ];
   };
   madjar = {
     email = "georges.dubus@compiletoi.net";
diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
index a14b80983c8b..4ea13d340dbf 100644
--- a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
+++ b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
@@ -1,6 +1,20 @@
-{ extra-cmake-modules, fetchFromGitHub, kpackage, libplasma, lib, lz4
-, mkKdeDerivation, mpv-unwrapped, pkg-config, python3, qtbase, qtmultimedia
-, qtwebchannel, qtwebengine, qtwebsockets, }:
+{
+  extra-cmake-modules,
+  fetchFromGitHub,
+  kpackage,
+  libplasma,
+  lib,
+  lz4,
+  mkKdeDerivation,
+  mpv-unwrapped,
+  pkg-config,
+  python3,
+  qtbase,
+  qtmultimedia,
+  qtwebchannel,
+  qtwebengine,
+  qtwebsockets,
+}:
 mkKdeDerivation {
   pname = "wallpaper-engine-kde-plugin";
   version = "0.5.5-unstable-2024-11-03";
@@ -21,15 +35,22 @@ mkKdeDerivation {
     (python3.withPackages (ps: with ps; [ websockets ]))
   ];
 
-  extraBuildInputs = [ extra-cmake-modules libplasma lz4 mpv-unwrapped ];
+  extraBuildInputs = [
+    extra-cmake-modules
+    libplasma
+    lz4
+    mpv-unwrapped
+  ];
 
   extraCmakeFlags = [
-    (lib.cmakeFeature "QML_LIB" (lib.makeSearchPathOutput "out" "lib/qt-6/qml" [
-      qtmultimedia
-      qtwebchannel
-      qtwebengine
-      qtwebsockets
-    ]))
+    (lib.cmakeFeature "QML_LIB" (
+      lib.makeSearchPathOutput "out" "lib/qt-6/qml" [
+        qtmultimedia
+        qtwebchannel
+        qtwebengine
+        qtwebsockets
+      ]
+    ))
     (lib.cmakeFeature "Qt6_DIR" "${qtbase}/lib/cmake/Qt6")
   ];
 
@@ -37,9 +58,9 @@ mkKdeDerivation {
     cd $out/share/plasma/wallpapers/com.github.catsout.wallpaperEngineKde
     chmod +x ./contents/pyext.py
     patchShebangs --build ./contents/pyext.py
-    substituteInPlace ./contents/ui/Pyext.qml --replace-fail NIX_STORE_PACKAGE_PATH ${
-      placeholder "out"
-    }
+    substituteInPlace ./contents/ui/Pyext.qml \
+       --replace-fail NIX_STORE_PACKAGE_PATH ${placeholder "out"}
+    cd -
   '';
 
   meta = with lib; {
