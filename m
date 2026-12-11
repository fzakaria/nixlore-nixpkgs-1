From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] opendungeons: add darwin support
Date: Fri, 11 Dec 2026 15:51:55 +0000
Message-ID: <600860.patch.13e68b594262@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/13e68b594262554ee4e7ec79201f795dc2417196
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/opendungeons/package.nix      |  32 +++-
 .../op/opendungeons/support-macos.patch       | 144 ++++++++++++++++++
 2 files changed, 172 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/op/opendungeons/support-macos.patch

diff --git a/pkgs/by-name/op/opendungeons/package.nix b/pkgs/by-name/op/opendungeons/package.nix
index 8529720e1726..bb3f4a8b2bbf 100644
--- a/pkgs/by-name/op/opendungeons/package.nix
+++ b/pkgs/by-name/op/opendungeons/package.nix
@@ -7,6 +7,8 @@
 
   # nativeBuildInputs
   cmake,
+  desktopToDarwinBundle,
+  makeWrapper,
   pkg-config,
 
   # buildInputs
@@ -48,18 +50,33 @@ stdenv.mkDerivation {
     # fix crashes when starting another game without quitting
     # https://github.com/paroj/OpenDungeons/pull/1
     ./fix-minimap-crashes.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # https://github.com/paroj/OpenDungeons/pull/2
+    ./support-macos.patch
   ];
 
   # source/utils/StackTraceUnix.cpp:122:2: error: #error Unsupported architecture.
-  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
-    cp source/utils/StackTrace{Stub,Unix}.cpp
-  '';
+  postPatch =
+    lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
+      cp source/utils/StackTrace{Stub,Unix}.cpp
+    ''
+    # desktopToDarwinBundle needs names instead of paths
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace cmake/config/opendungeons.desktop.in \
+        --replace-fail 'Exec=@OD_BIN_PATH@/opendungeons' 'Exec=opendungeons' \
+        --replace-fail 'Icon=@OD_ICON_FULLPATH@' 'Icon=opendungeons'
+    '';
 
   strictDeps = true;
 
   nativeBuildInputs = [
     cmake
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+    makeWrapper
   ];
 
   buildInputs = [
@@ -75,6 +92,13 @@ stdenv.mkDerivation {
     (lib.cmakeBool "OD_TREAT_WARNINGS_AS_ERRORS" false)
   ];
 
+  # run the game from inside the app bundle, so that the command has a Dock icon too
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    app=$out/Applications/OpenDungeons.app/Contents/MacOS/OpenDungeons
+    mv -f $out/bin/opendungeons $app
+    makeWrapper $app $out/bin/opendungeons
+  '';
+
   passthru = {
     updateScript = unstableGitUpdater { };
   };
@@ -93,6 +117,6 @@ stdenv.mkDerivation {
       cc-by-30
     ];
     maintainers = with lib.maintainers; [ iedame ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
diff --git a/pkgs/by-name/op/opendungeons/support-macos.patch b/pkgs/by-name/op/opendungeons/support-macos.patch
new file mode 100644
index 000000000000..9de1d6e6bc2c
--- /dev/null
+++ b/pkgs/by-name/op/opendungeons/support-macos.patch
@@ -0,0 +1,144 @@
+From 516c1921a118da9c9689c7e1c65922bdd2620023 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Wed, 2 Dec 2026 14:15:06 -0300
+Subject: [PATCH] build: support macOS
+
+The macOS code looked for the game data in the app bundle and did not
+compile. Use the paths set by CMake instead, as on the other Unix systems.
+
+Also use the stub for the stack trace, as the Unix one needs the Linux or
+BSD signal context, and add the size_t overload of Helper::toString(),
+because size_t is not the same type as uint64_t on macOS.
+
+Assisted-by: Claude Code (claude-opus-5-5)
+---
+ CMakeLists.txt                   |  2 +-
+ source/utils/Helper.cpp          |  2 +-
+ source/utils/Helper.h            |  2 +-
+ source/utils/ResourceManager.cpp | 36 --------------------------------
+ source/utils/ResourceManager.h   |  3 ---
+ 5 files changed, 3 insertions(+), 42 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index db6e0c89..b3ed8934 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -495,7 +495,7 @@ IF (MINGW)
+     SET(OD_SOURCEFILES ${OD_SOURCEFILES} ${SRC}/utils/StackTraceWinMinGW.cpp)
+ ELSEIF(MSVC)
+     SET(OD_SOURCEFILES ${OD_SOURCEFILES} ${SRC}/utils/StackTraceWinMSVC.cpp)
+-ELSEIF(UNIX)
++ELSEIF(UNIX AND NOT APPLE)
+     SET(OD_SOURCEFILES ${OD_SOURCEFILES} ${SRC}/utils/StackTraceUnix.cpp)
+ ELSE()
+     SET(OD_SOURCEFILES ${OD_SOURCEFILES} ${SRC}/utils/StackTraceStub.cpp)
+diff --git a/source/utils/Helper.cpp b/source/utils/Helper.cpp
+index f9188f7a..f52fd1b4 100644
+--- a/source/utils/Helper.cpp
++++ b/source/utils/Helper.cpp
+@@ -274,7 +274,7 @@ namespace Helper
+     {
+         return TTostring(d);
+     }
+-    #if defined(__OpenBSD__) && defined(__LP64__)
++    #if (defined(__OpenBSD__) || defined(__APPLE__)) && defined(__LP64__)
+     std::string toString(size_t d)
+     {
+         return TTostring(d);
+diff --git a/source/utils/Helper.h b/source/utils/Helper.h
+index 0555441c..27e38625 100644
+--- a/source/utils/Helper.h
++++ b/source/utils/Helper.h
+@@ -134,7 +134,7 @@ namespace Helper
+     std::string toString(uint32_t d);
+     std::string toString(int64_t d);
+     std::string toString(uint64_t d);
+-    #if defined(__OpenBSD__) && defined(__LP64__)
++    #if (defined(__OpenBSD__) || defined(__APPLE__)) && defined(__LP64__)
+     std::string toString(size_t d);
+     #endif
+     std::string toString(const Ogre::Vector3& v);
+diff --git a/source/utils/ResourceManager.cpp b/source/utils/ResourceManager.cpp
+index 22cc9d74..49f6755e 100644
+--- a/source/utils/ResourceManager.cpp
++++ b/source/utils/ResourceManager.cpp
+@@ -32,7 +32,6 @@
+ #endif
+ 
+ #if OGRE_PLATFORM == OGRE_PLATFORM_APPLE
+-#include <CoreFoundation/CoreFoundation.h>
+ #include <pwd.h> // getpwuid()
+ #endif
+ 
+@@ -98,28 +97,6 @@ ResourceManager::ResourceManager(boost::program_options::variables_map& options)
+ 
+ void ResourceManager::setupDataPath(boost::program_options::variables_map& options)
+ {
+-#if OGRE_PLATFORM == OGRE_PLATFORM_APPLE
+-    //TODO - Test osx support
+-    char applePath[1024];
+-    CFBundleRef mainBundle = CFBundleGetMainBundle();
+-    assert(mainBundle);
+-
+-    CFURLRef mainBundleURL = CFBundleCopyBundleURL(mainBundle);
+-    assert(mainBundleURL);
+-
+-    CFStringRef cfStringRef = CFURLCopyFileSystemPath( mainBundleURL, kCFURLPOSIXPathStyle);
+-    assert(cfStringRef);
+-
+-    CFStringGetCString(cfStringRef, applePath, 1024, kCFStringEncodingASCII);
+-
+-    CFRelease(mainBundleURL);
+-    CFRelease(cfStringRef);
+-
+-    mMacBundlePath = std::string(applePath + "/");
+-
+-    mGameDataPath = mMacBundlePath + "Contents/Resources/";
+-#else // Windows and linux
+-
+     std::string path;
+ #ifdef OD_DATA_PATH
+     path = std::string(OD_DATA_PATH);
+@@ -179,8 +156,6 @@ void ResourceManager::setupDataPath(boost::program_options::variables_map& optio
+         mPluginsPath = pluginsCfg;
+     }
+ 
+-#endif // Windows and Linux
+-
+     std::cout << PLUGINSCFG << " path is: " << mPluginsPath << std::endl;
+ 
+     mScriptPath = mGameDataPath + SCRIPTSUBPATH;
+@@ -503,19 +478,8 @@ void ResourceManager::setupOgreResources(uint16_t shaderLanguageVersion)
+ #endif // OGRE_VERSION < 0x10A00
+             OD_LOG_INF("Resource in section: " + secName + " Type: " + typeName
+                        + " Path: " + archName);
+-#if OGRE_PLATFORM == OGRE_PLATFORM_APPLE
+-            // OS X does not set the working directory relative to the app,
+-            // In order to make things portable on OS X we need to provide
+-            // the loading with it's own bundle path location.
+-            // Unlike windows you can not rely on the curent working directory
+-            // for locating your configuration files and resources.
+-
+-            Ogre::ResourceGroupManager::getSingleton().addResourceLocation(
+-                    Ogre::String(std::string(mMacBundlePath) + archName), typeName, secName, false);
+-#else
+             Ogre::ResourceGroupManager::getSingleton().addResourceLocation(
+                     archName, typeName, secName, false);
+-#endif
+         }
+     }
+ 
+diff --git a/source/utils/ResourceManager.h b/source/utils/ResourceManager.h
+index 7c520cbc..5fd721cd 100644
+--- a/source/utils/ResourceManager.h
++++ b/source/utils/ResourceManager.h
+@@ -168,9 +168,6 @@ private:
+     //! \example "C:/opendungeons" on windows
+     std::string mGameDataPath;
+ 
+-    //! \brief Specific mac bundle path
+-    std::string mMacBundlePath;
+-
+     //! \brief The user custom data path
+     //! \example "~/.local/share/opendungeons" on linux
+     //! \example %APPDATA% "%USERPROFILE%\Application Data\opendungeons" on windows
