From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vapoursynth: 65 -> 69
Date: Sun, 04 Aug 2024 09:49:37 +0000
Message-ID: <332199.patch.3d87b65e3ffa@nixpkgs.nixlore.dev>
In-Reply-To: <332199@nixpkgs.nixlore.dev>
References: <332199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332199/commits/3d87b65e3ffaf95b8d98fe26f0f53d75f58b6bf3
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...on-to-allow-adding-preloaded-plugins.patch | 74 -------------------
 .../libraries/vapoursynth/default.nix         |  6 +-
 .../vapoursynth/nix-plugin-loader.patch       | 28 +++++++
 .../vapoursynth/plugin-interface.nix          | 37 ++++++----
 4 files changed, 54 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/development/libraries/vapoursynth/0001-Call-weak-function-to-allow-adding-preloaded-plugins.patch
 create mode 100644 pkgs/development/libraries/vapoursynth/nix-plugin-loader.patch

diff --git a/pkgs/development/libraries/vapoursynth/0001-Call-weak-function-to-allow-adding-preloaded-plugins.patch b/pkgs/development/libraries/vapoursynth/0001-Call-weak-function-to-allow-adding-preloaded-plugins.patch
deleted file mode 100644
index 72ec48f020b2..000000000000
--- a/pkgs/development/libraries/vapoursynth/0001-Call-weak-function-to-allow-adding-preloaded-plugins.patch
+++ /dev/null
@@ -1,74 +0,0 @@
-From 439e2effe1cc372925daf6d5c28569663ffb93ed Mon Sep 17 00:00:00 2001
-From: Tadeo Kondrak <me@tadeo.ca>
-Date: Mon, 25 Jan 2021 11:17:44 -0700
-Subject: [PATCH] Call weak function to allow adding preloaded plugins after
- compile
-
----
- src/core/vscore.cpp | 19 +++++++++++++++++++
- src/core/vscore.h   |  5 +++++
- 2 files changed, 24 insertions(+)
-
-diff --git a/src/core/vscore.cpp b/src/core/vscore.cpp
-index f8e69062..4ce4c623 100644
---- a/src/core/vscore.cpp
-+++ b/src/core/vscore.cpp
-@@ -1791,6 +1791,20 @@ void VSCore::destroyFilterInstance(VSNode *node) {
-     freeDepth--;
- }
- 
-+extern "C" {
-+void __attribute__((weak)) VSLoadPluginsNix(void (*load)(void *data, const char *path), void *data);
-+
-+struct VSLoadPluginsNixCallbackData {
-+    VSCore *core;
-+    const char *filter;
-+};
-+
-+static void VSLoadPluginsNixCallback(void *data, const char *path) {
-+    auto callbackData = static_cast<VSLoadPluginsNixCallbackData *>(data);
-+    callbackData->core->loadAllPluginsInPath(path, callbackData->filter);
-+}
-+}
-+
- VSCore::VSCore(int flags) :
-     numFilterInstances(1),
-     numFunctionInstances(0),
-@@ -1918,6 +1932,11 @@ VSCore::VSCore(int flags) :
-     } // If neither exists, an empty string will do.
- #endif
- 
-+    if (VSLoadPluginsNix != nullptr) {
-+        VSLoadPluginsNixCallbackData data{this, filter.c_str()};
-+        VSLoadPluginsNix(VSLoadPluginsNixCallback, &data);
-+    }
-+
-     VSMap *settings = readSettings(configFile);
-     const char *error = vs_internal_vsapi.mapGetError(settings);
-     if (error) {
-diff --git a/src/core/vscore.h b/src/core/vscore.h
-index 2ce0f56b..2982b133 100644
---- a/src/core/vscore.h
-+++ b/src/core/vscore.h
-@@ -985,6 +985,9 @@ public:
-     std::string getV3ArgString() const;
- };
- 
-+extern "C" {
-+static void VSLoadPluginsNixCallback(void *data, const char *path);
-+}
- 
- struct VSPlugin {
-     friend struct VSPluginFunction;
-@@ -1140,6 +1143,8 @@ public:
- 
-     explicit VSCore(int flags);
-     void freeCore();
-+
-+    friend void VSLoadPluginsNixCallback(void *data, const char *path);
- };
- 
- #endif // VSCORE_H
--- 
-2.32.0
-
diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
index 742f5c58d281..589a62d59a21 100644
--- a/pkgs/development/libraries/vapoursynth/default.nix
+++ b/pkgs/development/libraries/vapoursynth/default.nix
@@ -6,17 +6,17 @@
 
 stdenv.mkDerivation rec {
   pname = "vapoursynth";
-  version = "65";
+  version = "69";
 
   src = fetchFromGitHub {
     owner  = "vapoursynth";
     repo   = "vapoursynth";
     rev    = "R${version}";
-    sha256 = "sha256-HrTXhRoKSFeLXYQM7W2FvYf7yCD1diSZGtPop9urrSk=";
+    hash   = "sha256-T2bCVNH0dLM9lFYChXzvD6AJM3xEtOVCb2tI10tIXJs=";
   };
 
   patches = [
-    ./0001-Call-weak-function-to-allow-adding-preloaded-plugins.patch
+    ./nix-plugin-loader.patch
   ];
 
   nativeBuildInputs = [ pkg-config autoreconfHook makeWrapper ];
diff --git a/pkgs/development/libraries/vapoursynth/nix-plugin-loader.patch b/pkgs/development/libraries/vapoursynth/nix-plugin-loader.patch
new file mode 100644
index 000000000000..e06c9a6cf6b8
--- /dev/null
+++ b/pkgs/development/libraries/vapoursynth/nix-plugin-loader.patch
@@ -0,0 +1,28 @@
+diff --git a/src/core/vscore.cpp b/src/core/vscore.cpp
+index 73e2eafc..66a01326 100644
+--- a/src/core/vscore.cpp
++++ b/src/core/vscore.cpp
+@@ -1779,6 +1779,12 @@ void VSCore::isPortableInit() {
+ }
+ #endif
+ 
++void __attribute__((weak)) VSLoadPluginsNix(void (*load)(VSCore *core, const std::filesystem::path &), VSCore *);
++
++static void VSLoadPluginsNixCallback(VSCore *core, const std::filesystem::path &path) {
++    core->loadAllPluginsInPath(path);
++}
++
+ VSCore::VSCore(int flags) :
+     numFilterInstances(1),
+     numFunctionInstances(0),
+@@ -1890,6 +1896,10 @@ VSCore::VSCore(int flags) :
+ #endif
+     }
+ 
++    if (VSLoadPluginsNix != nullptr) {
++        VSLoadPluginsNix(VSLoadPluginsNixCallback, this);
++    };
++
+     VSMap *settings = readSettings(configFile);
+     const char *error = vs_internal_vsapi.mapGetError(settings);
+     if (error) {
diff --git a/pkgs/development/libraries/vapoursynth/plugin-interface.nix b/pkgs/development/libraries/vapoursynth/plugin-interface.nix
index f962634b131e..94f4a183bfcb 100644
--- a/pkgs/development/libraries/vapoursynth/plugin-interface.nix
+++ b/pkgs/development/libraries/vapoursynth/plugin-interface.nix
@@ -20,21 +20,30 @@ plugins: let
     paths = deepPlugins;
   };
 
-  pluginLoader = let
-    source = writeText "vapoursynth-nix-plugins.c" ''
-      void VSLoadPluginsNix(void (*load)(void *data, const char *path), void *data) {
-      ${lib.concatMapStringsSep "" (path: "load(data, \"${path}/lib/vapoursynth\");") deepPlugins}
+  pluginLoader =
+    let
+      source = writeText "vapoursynth-nix-plugins.cpp" ''
+        #include <filesystem>
+
+        struct VSCore;
+
+        void VSLoadPluginsNix(void (*load)(VSCore *, const std::filesystem::path &), VSCore *core) {
+        ${lib.concatMapStrings (
+          path: ''load(core, std::filesystem::u8path("${path}/lib/vapoursynth"));''
+        ) deepPlugins}
+        }
+      '';
+    in
+    runCommandCC "vapoursynth-plugin-loader"
+      {
+        executable = true;
+        preferLocalBuild = true;
+        allowSubstitutes = false;
       }
-    '';
-  in
-  runCommandCC "vapoursynth-plugin-loader" {
-    executable = true;
-    preferLocalBuild = true;
-    allowSubstitutes = false;
-  } ''
-    mkdir -p $out/lib
-    $CC -shared -fPIC ${source} -o "$out/lib/libvapoursynth-nix-plugins${ext}"
-  '';
+      ''
+        mkdir -p $out/lib
+        $CXX -std=c++17 -shared -fPIC ${source} -o "$out/lib/libvapoursynth-nix-plugins${ext}"
+      '';
 
   ext = stdenv.hostPlatform.extensions.sharedLibrary;
 in
