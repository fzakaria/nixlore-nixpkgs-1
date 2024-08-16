From: "macronova" <trivial@invariantspace.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] Update patch
Date: Fri, 16 Aug 2024 00:53:53 +0000
Message-ID: <334984.patch.e4c372b37683@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984/commits/e4c372b37683624290712d7541437f8c06362bb3
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wallpaper-engine-plugin/default.nix       | 45 +++++++++----------
 .../wallpaper-engine-plugin/nix-plugin.patch  | 14 +++---
 2 files changed, 27 insertions(+), 32 deletions(-)

diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
index 38bf59f909ab..663624b51dfb 100644
--- a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
+++ b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
@@ -17,17 +17,17 @@
 }:
 mkKdeDerivation {
   pname = "wallpaper-engine-kde-plugin";
-  version = "0.5.5-unstable-2024-06-16";
+  version = "0.5.5-unstable-2024-11-03";
 
   src = fetchFromGitHub {
     owner = "catsout";
     repo = "wallpaper-engine-kde-plugin";
-    rev = "1e604105c586c7938c5b2c19e3dc8677b2eb4bb4";
-    hash = "sha256-bKGQxyS8gUi+37lODLVHphMoQwLKZt/hpSjR5MN+5GA=";
+    rev = "ed58dd8b920dbb2bf0859ab64e0b5939b8a32a0e";
+    hash = "sha256-ICQLtw+qaOMf0lkqKegp+Dkl7eUgPqKDn8Fj5Osb7eA=";
     fetchSubmodules = true;
   };
 
-  patches = [ ./nix-plugin.patch ];
+  patches = [./nix-plugin.patch];
 
   extraNativeBuildInputs = [
     kpackage
@@ -42,33 +42,28 @@ mkKdeDerivation {
   ];
 
   extraCmakeFlags = [
-    "-DQML2_CMAKE_PATH=${
-      lib.makeSearchPath "lib/qt-6/qml" [
-        qtmultimedia
-        qtwebchannel
-        qtwebengine
-        qtwebsockets
-      ]
-    }"
-    "-DQt6_DIR=${qtbase}/lib/cmake/Qt6"
-    "-DUSE_PLASMAPKG=ON"
+    (lib.cmakeFeature "QML_LIB" (lib.makeSearchPathOutput "out" "lib/qt-6/qml" [
+      qtmultimedia
+      qtwebchannel
+      qtwebengine
+      qtwebsockets
+    ]))
+    (lib.cmakeFeature "Qt6_DIR" "${qtbase}/lib/cmake/Qt6")
   ];
 
-  postInstall =
-    let
-      py3-ws = python3.withPackages (ps: with ps; [ websockets ]);
-    in
-    ''
-      cd ../plugin
-      PATH=${py3-ws}/bin:$PATH patchShebangs --build ./contents/pyext.py
-      substituteInPlace ./contents/ui/Pyext.qml --replace-fail NIX_STORE_PACKAGE_PATH ${placeholder "out"}
-      kpackagetool6 -i ./ -p $out/share/plasma/wallpapers/
-    '';
+  postInstall = let
+    py3-ws = python3.withPackages (ps: with ps; [websockets]);
+  in ''
+    cd $out/share/plasma/wallpapers/com.github.catsout.wallpaperEngineKde
+    chmod +x ./contents/pyext.py
+    PATH=${py3-ws}/bin:$PATH patchShebangs --build ./contents/pyext.py
+    substituteInPlace ./contents/ui/Pyext.qml --replace-fail NIX_STORE_PACKAGE_PATH ${placeholder "out"}
+  '';
 
   meta = with lib; {
     description = "KDE wallpaper plugin integrating Wallpaper Engine";
     homepage = "https://github.com/catsout/wallpaper-engine-kde-plugin";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ macronova ];
+    maintainers = with maintainers; [macronova];
   };
 }
diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/nix-plugin.patch b/pkgs/kde/third-party/wallpaper-engine-plugin/nix-plugin.patch
index 951250aa407a..b689f4937946 100644
--- a/pkgs/kde/third-party/wallpaper-engine-plugin/nix-plugin.patch
+++ b/pkgs/kde/third-party/wallpaper-engine-plugin/nix-plugin.patch
@@ -1,12 +1,12 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index e1298ba..1c9ddec 100644
+index e1298ba..1af7d0a 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
 @@ -9,6 +9,7 @@ set(KF_MIN_VERSION "5.68.0")
  project("WallpaperEngineKde")
  
  
-+add_definitions(-DQML2_CMAKE_PATH="${QML2_CMAKE_PATH}")
++add_definitions(-DQML_LIB="${QML_LIB}")
  set(CMAKE_SKIP_INSTALL_ALL_DEPENDENCY true)
  set(CMAKE_POSITION_INDEPENDENT_CODE ON)
  if(NOT OpenGL_GL_PREFERENCE)
@@ -14,7 +14,7 @@ diff --git a/plugin/contents/pyext.py b/plugin/contents/pyext.py
 old mode 100644
 new mode 100755
 diff --git a/plugin/contents/ui/Pyext.qml b/plugin/contents/ui/Pyext.qml
-index 1a48f5e..8a9c9c9 100644
+index 1a48f5e..7db2480 100644
 --- a/plugin/contents/ui/Pyext.qml
 +++ b/plugin/contents/ui/Pyext.qml
 @@ -15,7 +15,8 @@ Item {
@@ -22,16 +22,16 @@ index 1a48f5e..8a9c9c9 100644
              "[ -f \"$HOME/.local/share/$EXT\" ] && WKD=\"$HOME/.local/share/$EXT\"",
              "[ -f \"$XDG_DATA_HOME/$EXT\" ] && WKD=\"$XDG_DATA_HOME/$EXT\"", 
 -            `exec python3 "$WKD" "${ws_server.url}"`
-+            "[ -f \"NIX_STORE_PACKAGE_PATH/share/$EXT\" ] && WKD=\"NIX_STORE_PACKAGE_PATH/share/$EXT\"", 
++            "[ -f \"NIX_STORE_PACKAGE_PATH/share/$EXT\" ] && WKD=\"NIX_STORE_PACKAGE_PATH/share/$EXT\"",
 +            `"$WKD" "${ws_server.url}"`
          ].join("\n");
          return sh;
      }
 diff --git a/src/plugin.cpp b/src/plugin.cpp
-index 5e8a7e2..1709a27 100644
+index 4bc817e..a98cb4a 100644
 --- a/src/plugin.cpp
 +++ b/src/plugin.cpp
-@@ -13,6 +13,18 @@ class Port : public QQmlExtensionPlugin {
+@@ -14,6 +14,18 @@ class Port : public QQmlExtensionPlugin {
      Q_PLUGIN_METADATA(IID QQmlExtensionInterface_iid)
  
  public:
@@ -39,7 +39,7 @@ index 5e8a7e2..1709a27 100644
 +        if (strcmp(uri, "com.github.catsout.wallpaperEngineKde") != 0) return;
 +        if (!engine) return;
 +
-+        QString pathList = QML2_CMAKE_PATH;
++        QString pathList = QML_LIB;
 +        QStringList paths = pathList.split(':', Qt::SkipEmptyParts);
 +        for (const QString &path : paths) {
 +            engine->addImportPath(path);
