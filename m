From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] supercollider: move to pkgs/by-name
Date: Tue, 13 May 2025 05:10:19 +0000
Message-ID: <406662.patch.a74a616c9d43@nixpkgs.nixlore.dev>
In-Reply-To: <406662@nixpkgs.nixlore.dev>
References: <406662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406662/commits/a74a616c9d43f9867716e5eef257c3472ce26a41
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supercollider/package.nix     | 114 ++++++++++++++++++
 .../su/supercollider/plugins/sc3-plugins.nix  |  52 ++++++++
 .../supercollider-3.12.0-env-dirs.patch       |  65 ++++++++++
 pkgs/by-name/su/supercollider/wrapper.nix     |  23 ++++
 .../interpreters/supercollider/default.nix    | 114 ------------------
 .../supercollider/plugins/sc3-plugins.nix     |  52 --------
 .../supercollider-3.12.0-env-dirs.patch       |  65 ----------
 .../interpreters/supercollider/wrapper.nix    |  23 ----
 pkgs/top-level/all-packages.nix               |   6 +-
 9 files changed, 257 insertions(+), 257 deletions(-)
 create mode 100644 pkgs/by-name/su/supercollider/package.nix
 create mode 100644 pkgs/by-name/su/supercollider/plugins/sc3-plugins.nix
 create mode 100644 pkgs/by-name/su/supercollider/supercollider-3.12.0-env-dirs.patch
 create mode 100644 pkgs/by-name/su/supercollider/wrapper.nix
 delete mode 100644 pkgs/development/interpreters/supercollider/default.nix
 delete mode 100644 pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
 delete mode 100644 pkgs/development/interpreters/supercollider/supercollider-3.12.0-env-dirs.patch
 delete mode 100644 pkgs/development/interpreters/supercollider/wrapper.nix

diff --git a/pkgs/by-name/su/supercollider/package.nix b/pkgs/by-name/su/supercollider/package.nix
new file mode 100644
index 000000000000..a2931b5b5b6a
--- /dev/null
+++ b/pkgs/by-name/su/supercollider/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  mkDerivation,
+  fetchurl,
+  cmake,
+  runtimeShell,
+  pkg-config,
+  alsa-lib,
+  libjack2,
+  libsndfile,
+  fftw,
+  curl,
+  gcc,
+  libXt,
+  qtbase,
+  qttools,
+  qtwebengine,
+  readline,
+  qtwebsockets,
+  useSCEL ? false,
+  emacs,
+  gitUpdater,
+  supercollider-with-plugins,
+  supercolliderPlugins,
+  writeText,
+  runCommand,
+}:
+
+mkDerivation rec {
+  pname = "supercollider";
+  version = "3.13.1";
+
+  src = fetchurl {
+    url = "https://github.com/supercollider/supercollider/releases/download/Version-${version}/SuperCollider-${version}-Source.tar.bz2";
+    sha256 = "sha256-aXnAFdqs/bVZMovoDV1P4mv2PtdFD2QuXHjnsnEyMSs=";
+  };
+
+  patches = [
+    # add support for SC_DATA_DIR and SC_PLUGIN_DIR env vars to override compile-time values
+    ./supercollider-3.12.0-env-dirs.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace common/sc_popen.cpp --replace '/bin/sh' '${runtimeShell}'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qttools
+  ] ++ lib.optionals useSCEL [ emacs ];
+
+  buildInputs = [
+    gcc
+    libjack2
+    libsndfile
+    fftw
+    curl
+    libXt
+    qtbase
+    qtwebengine
+    qtwebsockets
+    readline
+  ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) alsa-lib;
+
+  hardeningDisable = [ "stackprotector" ];
+
+  cmakeFlags = [
+    "-DSC_WII=OFF"
+    "-DSC_EL=${if useSCEL then "ON" else "OFF"}"
+  ];
+
+  passthru = {
+    updateScript = gitUpdater {
+      url = "https://github.com/supercollider/supercollider.git";
+      rev-prefix = "Version-";
+      ignoredVersions = "rc|beta";
+    };
+
+    tests = {
+      # test to make sure sclang runs and included plugins are successfully found
+      sclang-sc3-plugins =
+        let
+          supercollider-with-test-plugins = supercollider-with-plugins.override {
+            plugins = with supercolliderPlugins; [ sc3-plugins ];
+          };
+          testsc = writeText "test.sc" ''
+            var err = 0;
+            try {
+            MdaPiano.name.postln;
+            } {
+            err = 1;
+            };
+            err.exit;
+          '';
+        in
+        runCommand "sclang-sc3-plugins-test" { } ''
+          timeout 60s env XDG_CONFIG_HOME="$(mktemp -d)" QT_QPA_PLATFORM=minimal ${supercollider-with-test-plugins}/bin/sclang ${testsc} >$out
+        '';
+    };
+  };
+
+  meta = with lib; {
+    description = "Programming language for real time audio synthesis";
+    homepage = "https://supercollider.github.io";
+    changelog = "https://github.com/supercollider/supercollider/blob/Version-${version}/CHANGELOG.md";
+    maintainers = [ ];
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/su/supercollider/plugins/sc3-plugins.nix b/pkgs/by-name/su/supercollider/plugins/sc3-plugins.nix
new file mode 100644
index 000000000000..10c86bb07618
--- /dev/null
+++ b/pkgs/by-name/su/supercollider/plugins/sc3-plugins.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  supercollider,
+  fftw,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sc3-plugins";
+  version = "3.13.0";
+
+  src = fetchurl {
+    url = "https://github.com/supercollider/sc3-plugins/releases/download/Version-${version}/sc3-plugins-${version}-Source.tar.bz2";
+    sha256 = "sha256-+N7rhh1ALipy21HUC0jEQ2kCYbWlOveJg9TPe6dnF6I=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    supercollider
+    fftw
+  ];
+
+  cmakeFlags = [
+    "-DSC_PATH=${supercollider}/include/SuperCollider"
+    "-DSUPERNOVA=ON"
+  ];
+
+  stripDebugList = [
+    "lib"
+    "share"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/supercollider/sc3-plugins.git";
+    rev-prefix = "Version-";
+    ignoredVersions = "rc|beta";
+  };
+
+  meta = with lib; {
+    description = "Community plugins for SuperCollider";
+    homepage = "https://supercollider.github.io/sc3-plugins/";
+    maintainers = [ ];
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/su/supercollider/supercollider-3.12.0-env-dirs.patch b/pkgs/by-name/su/supercollider/supercollider-3.12.0-env-dirs.patch
new file mode 100644
index 000000000000..dd92028b5225
--- /dev/null
+++ b/pkgs/by-name/su/supercollider/supercollider-3.12.0-env-dirs.patch
@@ -0,0 +1,65 @@
+diff --git a/common/SC_Filesystem_unix.cpp b/common/SC_Filesystem_unix.cpp
+index 52dc1fd2d..aae09ed9c 100644
+--- a/common/SC_Filesystem_unix.cpp
++++ b/common/SC_Filesystem_unix.cpp
+@@ -94,6 +94,10 @@ bool SC_Filesystem::isNonHostPlatformDirectoryName(const std::string& s) {
+ }
+ 
+ Path SC_Filesystem::defaultSystemAppSupportDirectory() {
++    const char* sc_data_dir = getenv("SC_DATA_DIR");
++    if (sc_data_dir)
++        return Path(sc_data_dir);
++
+ #    ifdef SC_DATA_DIR
+     return Path(SC_DATA_DIR);
+ #    else
+@@ -125,6 +129,10 @@ Path SC_Filesystem::defaultUserConfigDirectory() {
+ }
+ 
+ Path SC_Filesystem::defaultResourceDirectory() {
++    const char* sc_data_dir = getenv("SC_DATA_DIR");
++    if (sc_data_dir)
++        return Path(sc_data_dir);
++
+ #    ifdef SC_DATA_DIR
+     return Path(SC_DATA_DIR);
+ #    else
+diff --git a/server/scsynth/SC_Lib_Cintf.cpp b/server/scsynth/SC_Lib_Cintf.cpp
+index f6219307e..28e13eb98 100644
+--- a/server/scsynth/SC_Lib_Cintf.cpp
++++ b/server/scsynth/SC_Lib_Cintf.cpp
+@@ -178,9 +178,13 @@ void initialize_library(const char* uGensPluginPath) {
+     using DirName = SC_Filesystem::DirName;
+ 
+     if (loadUGensExtDirs) {
++        const char* sc_plugin_dir = getenv("SC_PLUGIN_DIR");
++        if (sc_plugin_dir) {
++            PlugIn_LoadDir(sc_plugin_dir, true);
++        }
+ #ifdef SC_PLUGIN_DIR
+         // load globally installed plugins
+-        if (bfs::is_directory(SC_PLUGIN_DIR)) {
++        else if (bfs::is_directory(SC_PLUGIN_DIR)) {
+             PlugIn_LoadDir(SC_PLUGIN_DIR, true);
+         }
+ #endif // SC_PLUGIN_DIR
+diff --git a/server/supernova/server/main.cpp b/server/supernova/server/main.cpp
+index b2b5adf4e..6cb8c411c 100644
+--- a/server/supernova/server/main.cpp
++++ b/server/supernova/server/main.cpp
+@@ -224,8 +224,14 @@ void set_plugin_paths(server_arguments const& args, nova::sc_ugen_factory* facto
+             }
+         }
+     } else {
++        const char* sc_plugin_dir = getenv("SC_PLUGIN_DIR");
++        if (sc_plugin_dir) {
++            factory->load_plugin_folder(sc_plugin_dir);
++        }
+ #ifdef SC_PLUGIN_DIR
+-        factory->load_plugin_folder(SC_PLUGIN_DIR);
++        else {
++            factory->load_plugin_folder(SC_PLUGIN_DIR);
++        }
+ #endif
+         factory->load_plugin_folder(SC_Filesystem::instance().getDirectory(DirName::Resource) / SC_PLUGIN_DIR_NAME);
+         factory->load_plugin_folder(SC_Filesystem::instance().getDirectory(DirName::SystemExtension));
diff --git a/pkgs/by-name/su/supercollider/wrapper.nix b/pkgs/by-name/su/supercollider/wrapper.nix
new file mode 100644
index 000000000000..01f3c592ad9b
--- /dev/null
+++ b/pkgs/by-name/su/supercollider/wrapper.nix
@@ -0,0 +1,23 @@
+{
+  symlinkJoin,
+  makeWrapper,
+  supercollider,
+  plugins,
+}:
+
+symlinkJoin {
+  name = "supercollider-with-plugins-${supercollider.version}";
+  paths = [ supercollider ] ++ plugins;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    for exe in $out/bin/*; do
+      wrapProgram $exe \
+        --set SC_PLUGIN_DIR "$out/lib/SuperCollider/plugins" \
+        --set SC_DATA_DIR   "$out/share/SuperCollider"
+    done
+  '';
+
+  inherit (supercollider) pname version meta;
+}
diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
deleted file mode 100644
index a2931b5b5b6a..000000000000
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkDerivation,
-  fetchurl,
-  cmake,
-  runtimeShell,
-  pkg-config,
-  alsa-lib,
-  libjack2,
-  libsndfile,
-  fftw,
-  curl,
-  gcc,
-  libXt,
-  qtbase,
-  qttools,
-  qtwebengine,
-  readline,
-  qtwebsockets,
-  useSCEL ? false,
-  emacs,
-  gitUpdater,
-  supercollider-with-plugins,
-  supercolliderPlugins,
-  writeText,
-  runCommand,
-}:
-
-mkDerivation rec {
-  pname = "supercollider";
-  version = "3.13.1";
-
-  src = fetchurl {
-    url = "https://github.com/supercollider/supercollider/releases/download/Version-${version}/SuperCollider-${version}-Source.tar.bz2";
-    sha256 = "sha256-aXnAFdqs/bVZMovoDV1P4mv2PtdFD2QuXHjnsnEyMSs=";
-  };
-
-  patches = [
-    # add support for SC_DATA_DIR and SC_PLUGIN_DIR env vars to override compile-time values
-    ./supercollider-3.12.0-env-dirs.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace common/sc_popen.cpp --replace '/bin/sh' '${runtimeShell}'
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qttools
-  ] ++ lib.optionals useSCEL [ emacs ];
-
-  buildInputs = [
-    gcc
-    libjack2
-    libsndfile
-    fftw
-    curl
-    libXt
-    qtbase
-    qtwebengine
-    qtwebsockets
-    readline
-  ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) alsa-lib;
-
-  hardeningDisable = [ "stackprotector" ];
-
-  cmakeFlags = [
-    "-DSC_WII=OFF"
-    "-DSC_EL=${if useSCEL then "ON" else "OFF"}"
-  ];
-
-  passthru = {
-    updateScript = gitUpdater {
-      url = "https://github.com/supercollider/supercollider.git";
-      rev-prefix = "Version-";
-      ignoredVersions = "rc|beta";
-    };
-
-    tests = {
-      # test to make sure sclang runs and included plugins are successfully found
-      sclang-sc3-plugins =
-        let
-          supercollider-with-test-plugins = supercollider-with-plugins.override {
-            plugins = with supercolliderPlugins; [ sc3-plugins ];
-          };
-          testsc = writeText "test.sc" ''
-            var err = 0;
-            try {
-            MdaPiano.name.postln;
-            } {
-            err = 1;
-            };
-            err.exit;
-          '';
-        in
-        runCommand "sclang-sc3-plugins-test" { } ''
-          timeout 60s env XDG_CONFIG_HOME="$(mktemp -d)" QT_QPA_PLATFORM=minimal ${supercollider-with-test-plugins}/bin/sclang ${testsc} >$out
-        '';
-    };
-  };
-
-  meta = with lib; {
-    description = "Programming language for real time audio synthesis";
-    homepage = "https://supercollider.github.io";
-    changelog = "https://github.com/supercollider/supercollider/blob/Version-${version}/CHANGELOG.md";
-    maintainers = [ ];
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
deleted file mode 100644
index 10c86bb07618..000000000000
--- a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  cmake,
-  supercollider,
-  fftw,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sc3-plugins";
-  version = "3.13.0";
-
-  src = fetchurl {
-    url = "https://github.com/supercollider/sc3-plugins/releases/download/Version-${version}/sc3-plugins-${version}-Source.tar.bz2";
-    sha256 = "sha256-+N7rhh1ALipy21HUC0jEQ2kCYbWlOveJg9TPe6dnF6I=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    supercollider
-    fftw
-  ];
-
-  cmakeFlags = [
-    "-DSC_PATH=${supercollider}/include/SuperCollider"
-    "-DSUPERNOVA=ON"
-  ];
-
-  stripDebugList = [
-    "lib"
-    "share"
-  ];
-
-  passthru.updateScript = gitUpdater {
-    url = "https://github.com/supercollider/sc3-plugins.git";
-    rev-prefix = "Version-";
-    ignoredVersions = "rc|beta";
-  };
-
-  meta = with lib; {
-    description = "Community plugins for SuperCollider";
-    homepage = "https://supercollider.github.io/sc3-plugins/";
-    maintainers = [ ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/development/interpreters/supercollider/supercollider-3.12.0-env-dirs.patch b/pkgs/development/interpreters/supercollider/supercollider-3.12.0-env-dirs.patch
deleted file mode 100644
index dd92028b5225..000000000000
--- a/pkgs/development/interpreters/supercollider/supercollider-3.12.0-env-dirs.patch
+++ /dev/null
@@ -1,65 +0,0 @@
-diff --git a/common/SC_Filesystem_unix.cpp b/common/SC_Filesystem_unix.cpp
-index 52dc1fd2d..aae09ed9c 100644
---- a/common/SC_Filesystem_unix.cpp
-+++ b/common/SC_Filesystem_unix.cpp
-@@ -94,6 +94,10 @@ bool SC_Filesystem::isNonHostPlatformDirectoryName(const std::string& s) {
- }
- 
- Path SC_Filesystem::defaultSystemAppSupportDirectory() {
-+    const char* sc_data_dir = getenv("SC_DATA_DIR");
-+    if (sc_data_dir)
-+        return Path(sc_data_dir);
-+
- #    ifdef SC_DATA_DIR
-     return Path(SC_DATA_DIR);
- #    else
-@@ -125,6 +129,10 @@ Path SC_Filesystem::defaultUserConfigDirectory() {
- }
- 
- Path SC_Filesystem::defaultResourceDirectory() {
-+    const char* sc_data_dir = getenv("SC_DATA_DIR");
-+    if (sc_data_dir)
-+        return Path(sc_data_dir);
-+
- #    ifdef SC_DATA_DIR
-     return Path(SC_DATA_DIR);
- #    else
-diff --git a/server/scsynth/SC_Lib_Cintf.cpp b/server/scsynth/SC_Lib_Cintf.cpp
-index f6219307e..28e13eb98 100644
---- a/server/scsynth/SC_Lib_Cintf.cpp
-+++ b/server/scsynth/SC_Lib_Cintf.cpp
-@@ -178,9 +178,13 @@ void initialize_library(const char* uGensPluginPath) {
-     using DirName = SC_Filesystem::DirName;
- 
-     if (loadUGensExtDirs) {
-+        const char* sc_plugin_dir = getenv("SC_PLUGIN_DIR");
-+        if (sc_plugin_dir) {
-+            PlugIn_LoadDir(sc_plugin_dir, true);
-+        }
- #ifdef SC_PLUGIN_DIR
-         // load globally installed plugins
--        if (bfs::is_directory(SC_PLUGIN_DIR)) {
-+        else if (bfs::is_directory(SC_PLUGIN_DIR)) {
-             PlugIn_LoadDir(SC_PLUGIN_DIR, true);
-         }
- #endif // SC_PLUGIN_DIR
-diff --git a/server/supernova/server/main.cpp b/server/supernova/server/main.cpp
-index b2b5adf4e..6cb8c411c 100644
---- a/server/supernova/server/main.cpp
-+++ b/server/supernova/server/main.cpp
-@@ -224,8 +224,14 @@ void set_plugin_paths(server_arguments const& args, nova::sc_ugen_factory* facto
-             }
-         }
-     } else {
-+        const char* sc_plugin_dir = getenv("SC_PLUGIN_DIR");
-+        if (sc_plugin_dir) {
-+            factory->load_plugin_folder(sc_plugin_dir);
-+        }
- #ifdef SC_PLUGIN_DIR
--        factory->load_plugin_folder(SC_PLUGIN_DIR);
-+        else {
-+            factory->load_plugin_folder(SC_PLUGIN_DIR);
-+        }
- #endif
-         factory->load_plugin_folder(SC_Filesystem::instance().getDirectory(DirName::Resource) / SC_PLUGIN_DIR_NAME);
-         factory->load_plugin_folder(SC_Filesystem::instance().getDirectory(DirName::SystemExtension));
diff --git a/pkgs/development/interpreters/supercollider/wrapper.nix b/pkgs/development/interpreters/supercollider/wrapper.nix
deleted file mode 100644
index 01f3c592ad9b..000000000000
--- a/pkgs/development/interpreters/supercollider/wrapper.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  symlinkJoin,
-  makeWrapper,
-  supercollider,
-  plugins,
-}:
-
-symlinkJoin {
-  name = "supercollider-with-plugins-${supercollider.version}";
-  paths = [ supercollider ] ++ plugins;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    for exe in $out/bin/*; do
-      wrapProgram $exe \
-        --set SC_PLUGIN_DIR "$out/lib/SuperCollider/plugins" \
-        --set SC_DATA_DIR   "$out/share/SuperCollider"
-    done
-  '';
-
-  inherit (supercollider) pname version meta;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 348372db1cf5..a281d464c9a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6753,19 +6753,19 @@ with pkgs;
     spidermonkey_128
     ;
 
-  supercollider = libsForQt5.callPackage ../development/interpreters/supercollider {
+  supercollider = libsForQt5.callPackage ../by-name/su/supercollider/package.nix {
     fftw = fftwSinglePrec;
   };
 
   supercollider_scel = supercollider.override { useSCEL = true; };
 
   supercolliderPlugins = recurseIntoAttrs {
-    sc3-plugins = callPackage ../development/interpreters/supercollider/plugins/sc3-plugins.nix {
+    sc3-plugins = callPackage ../by-name/su/supercollider/plugins/sc3-plugins.nix {
       fftw = fftwSinglePrec;
     };
   };
 
-  supercollider-with-plugins = callPackage ../development/interpreters/supercollider/wrapper.nix {
+  supercollider-with-plugins = callPackage ../by-name/su/supercollider/wrapper.nix {
     plugins = [ ];
   };
 
