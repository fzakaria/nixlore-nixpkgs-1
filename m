From: "macronova" <trivial@invariantspace.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] Patch plugin to remove environment dependencies
Date: Fri, 16 Aug 2024 00:53:50 +0000
Message-ID: <334984.patch.5ba93319d81d@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984/commits/5ba93319d81da028339755243fa405556a2b18d7
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |  1 +
 .../wallpaper-engine-plugin/default.nix       | 12 +++++++
 .../wallpaper-engine-plugin/nix-plugin.patch  | 35 +++++++++++++++++++
 3 files changed, 48 insertions(+)

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index b891c223e5ff..9c6930785346 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -77,6 +77,7 @@
       phonon-vlc = self.callPackage ./misc/phonon-vlc {};
       polkit-qt-1 = self.callPackage ./misc/polkit-qt-1 {};
       pulseaudio-qt = self.callPackage ./misc/pulseaudio-qt {};
+
       applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 {};
       karousel = self.callPackage ./third-party/karousel {};
       kzones = self.callPackage ./third-party/kzones {};
diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
index 6296c19b5124..38bf59f909ab 100644
--- a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
+++ b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
@@ -10,6 +10,10 @@
   pkg-config,
   python3,
   qtbase,
+  qtmultimedia,
+  qtwebchannel,
+  qtwebengine,
+  qtwebsockets,
 }:
 mkKdeDerivation {
   pname = "wallpaper-engine-kde-plugin";
@@ -38,6 +42,14 @@ mkKdeDerivation {
   ];
 
   extraCmakeFlags = [
+    "-DQML2_CMAKE_PATH=${
+      lib.makeSearchPath "lib/qt-6/qml" [
+        qtmultimedia
+        qtwebchannel
+        qtwebengine
+        qtwebsockets
+      ]
+    }"
     "-DQt6_DIR=${qtbase}/lib/cmake/Qt6"
     "-DUSE_PLASMAPKG=ON"
   ];
diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/nix-plugin.patch b/pkgs/kde/third-party/wallpaper-engine-plugin/nix-plugin.patch
index 042226d6dabe..951250aa407a 100644
--- a/pkgs/kde/third-party/wallpaper-engine-plugin/nix-plugin.patch
+++ b/pkgs/kde/third-party/wallpaper-engine-plugin/nix-plugin.patch
@@ -1,3 +1,15 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index e1298ba..1c9ddec 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -9,6 +9,7 @@ set(KF_MIN_VERSION "5.68.0")
+ project("WallpaperEngineKde")
+ 
+ 
++add_definitions(-DQML2_CMAKE_PATH="${QML2_CMAKE_PATH}")
+ set(CMAKE_SKIP_INSTALL_ALL_DEPENDENCY true)
+ set(CMAKE_POSITION_INDEPENDENT_CODE ON)
+ if(NOT OpenGL_GL_PREFERENCE)
 diff --git a/plugin/contents/pyext.py b/plugin/contents/pyext.py
 old mode 100644
 new mode 100755
@@ -15,3 +27,26 @@ index 1a48f5e..8a9c9c9 100644
          ].join("\n");
          return sh;
      }
+diff --git a/src/plugin.cpp b/src/plugin.cpp
+index 5e8a7e2..1709a27 100644
+--- a/src/plugin.cpp
++++ b/src/plugin.cpp
+@@ -13,6 +13,18 @@ class Port : public QQmlExtensionPlugin {
+     Q_PLUGIN_METADATA(IID QQmlExtensionInterface_iid)
+ 
+ public:
++    void initializeEngine(QQmlEngine *engine, const char *uri) override {
++        if (strcmp(uri, "com.github.catsout.wallpaperEngineKde") != 0) return;
++        if (!engine) return;
++
++        QString pathList = QML2_CMAKE_PATH;
++        QStringList paths = pathList.split(':', Qt::SkipEmptyParts);
++        for (const QString &path : paths) {
++            engine->addImportPath(path);
++        }
++
++        QQmlExtensionPlugin::initializeEngine(engine, uri);
++    }
+     void registerTypes(const char* uri) override {
+         if (strcmp(uri, "com.github.catsout.wallpaperEngineKde") != 0) return;
+         qmlRegisterType<wekde::PluginInfo>(uri, WPVer[0], WPVer[1], "PluginInfo");
