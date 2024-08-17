From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Sat, 17 Aug 2024 11:15:47 +0000
Message-ID: <334984.c2294829978@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#issuecomment-2294829978
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks a lot for sharing these. I vaguely remember I did something like these for the old qt5 plugin a long time ago, but it failed on qt6. It turns out the CMake flag `"-DQt6_DIR=${qtbase}/lib/cmake/Qt6"` solves the problem for me. It seems simply putting `qtbase` in `buildInputs` is insufficient for CMake to find Qt6.

Eh, well, I've spoken with K900 about this part, and it actually was the biggest hack 😅. This should not be needed, but I couldn't figure out why it's not automatically detected.

As for other `qt*` deps in `systemPackages`, I think I found a workaround, but it involves patching:
```diff
diff --git a/CMakeLists.txt b/CMakeLists.txt
index e1298ba..1c9ddec 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -9,6 +9,7 @@ set(KF_MIN_VERSION "5.68.0")
 project("WallpaperEngineKde")
 
 
+add_definitions(-DQML2_CMAKE_PATH="${QML2_CMAKE_PATH}")
 set(CMAKE_SKIP_INSTALL_ALL_DEPENDENCY true)
 set(CMAKE_POSITION_INDEPENDENT_CODE ON)
 if(NOT OpenGL_GL_PREFERENCE)
diff --git a/src/plugin.cpp b/src/plugin.cpp
index 5e8a7e2..1709a27 100644
--- a/src/plugin.cpp
+++ b/src/plugin.cpp
@@ -13,6 +13,18 @@ class Port : public QQmlExtensionPlugin {
     Q_PLUGIN_METADATA(IID QQmlExtensionInterface_iid)
 
 public:
+    void initializeEngine(QQmlEngine *engine, const char *uri) override {
+        if (strcmp(uri, "com.github.catsout.wallpaperEngineKde") != 0) return;
+        if (!engine) return;
+
+        QString pathList = QML2_CMAKE_PATH;
+        QStringList paths = pathList.split(':', Qt::SkipEmptyParts);
+        for (const QString &path : paths) {
+            engine->addImportPath(path);
+        }
+
+        QQmlExtensionPlugin::initializeEngine(engine, uri);
+    }
     void registerTypes(const char* uri) override {
         if (strcmp(uri, "com.github.catsout.wallpaperEngineKde") != 0) return;
         qmlRegisterType<wekde::PluginInfo>(uri, WPVer[0], WPVer[1], "PluginInfo");

```
And extra cmake var should be defined:
`"-DQML2_CMAKE_PATH=${lib.makeSearchPath "lib/qt-6/qml" [qtwebchannel qtwebengine qtwebsockets qtmultimedia]}"`
