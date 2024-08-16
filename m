From: "macronova" <trivial@invariantspace.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Fix python dep
Date: Fri, 16 Aug 2024 00:53:56 +0000
Message-ID: <334984.patch.7851048caf6c@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984/commits/7851048caf6c5e41ecd73b06c139c1646d6196d2
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wallpaper-engine-plugin/default.nix         | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
index 621a0109d809..a14b80983c8b 100644
--- a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
+++ b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
@@ -1,6 +1,6 @@
 { extra-cmake-modules, fetchFromGitHub, kpackage, libplasma, lib, lz4
-, mkKdeDerivation, mpv, pkg-config, python3, qtbase, qtmultimedia, qtwebchannel
-, qtwebengine, qtwebsockets, }:
+, mkKdeDerivation, mpv-unwrapped, pkg-config, python3, qtbase, qtmultimedia
+, qtwebchannel, qtwebengine, qtwebsockets, }:
 mkKdeDerivation {
   pname = "wallpaper-engine-kde-plugin";
   version = "0.5.5-unstable-2024-11-03";
@@ -15,9 +15,13 @@ mkKdeDerivation {
 
   patches = [ ./nix-plugin.patch ];
 
-  extraNativeBuildInputs = [ kpackage pkg-config ];
+  extraNativeBuildInputs = [
+    kpackage
+    pkg-config
+    (python3.withPackages (ps: with ps; [ websockets ]))
+  ];
 
-  extraBuildInputs = [ extra-cmake-modules libplasma lz4 mpv ];
+  extraBuildInputs = [ extra-cmake-modules libplasma lz4 mpv-unwrapped ];
 
   extraCmakeFlags = [
     (lib.cmakeFeature "QML_LIB" (lib.makeSearchPathOutput "out" "lib/qt-6/qml" [
@@ -29,11 +33,10 @@ mkKdeDerivation {
     (lib.cmakeFeature "Qt6_DIR" "${qtbase}/lib/cmake/Qt6")
   ];
 
-  postInstall = let py3-ws = python3.withPackages (ps: with ps; [ websockets ]);
-  in ''
+  postInstall = ''
     cd $out/share/plasma/wallpapers/com.github.catsout.wallpaperEngineKde
     chmod +x ./contents/pyext.py
-    PATH=${py3-ws}/bin:$PATH patchShebangs --build ./contents/pyext.py
+    patchShebangs --build ./contents/pyext.py
     substituteInPlace ./contents/ui/Pyext.qml --replace-fail NIX_STORE_PACKAGE_PATH ${
       placeholder "out"
     }
