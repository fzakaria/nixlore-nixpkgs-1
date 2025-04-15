From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] juce: move to by-name
Date: Tue, 15 Apr 2025 15:09:09 +0000
Message-ID: <398891.patch.d0a16256908f@nixpkgs.nixlore.dev>
In-Reply-To: <398891@nixpkgs.nixlore.dev>
References: <398891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398891/commits/d0a16256908fabbb6f674ac99334c49305b3e7ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ju/juce/juce-8.0.4-cmake_install.patch    |  51 ++++++++
 pkgs/by-name/ju/juce/package.nix              | 117 ++++++++++++++++++
 pkgs/development/misc/juce/default.nix        | 108 ----------------
 .../misc/juce/juce-8.0.4-cmake_install.patch  |  51 --------
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 168 insertions(+), 163 deletions(-)
 create mode 100644 pkgs/by-name/ju/juce/juce-8.0.4-cmake_install.patch
 create mode 100644 pkgs/by-name/ju/juce/package.nix
 delete mode 100644 pkgs/development/misc/juce/default.nix
 delete mode 100644 pkgs/development/misc/juce/juce-8.0.4-cmake_install.patch

diff --git a/pkgs/by-name/ju/juce/juce-8.0.4-cmake_install.patch b/pkgs/by-name/ju/juce/juce-8.0.4-cmake_install.patch
new file mode 100644
index 000000000000..74f60ef75a64
--- /dev/null
+++ b/pkgs/by-name/ju/juce/juce-8.0.4-cmake_install.patch
@@ -0,0 +1,51 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 019aa86c51..ceb7b2a8e5 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -137,10 +137,10 @@
+     VERSION ${JUCE_VERSION}
+     COMPATIBILITY ExactVersion)
+ 
+-set(JUCE_INSTALL_DESTINATION "lib/cmake/JUCE-${JUCE_VERSION}" CACHE STRING
++set(JUCE_INSTALL_DESTINATION "lib/cmake/juce" CACHE STRING
+     "The location, relative to the install prefix, where the JUCE config file will be installed")
+ 
+-set(JUCE_MODULE_PATH "include/JUCE-${JUCE_VERSION}/modules")
++set(JUCE_MODULE_PATH "share/juce/modules")
+ set(UTILS_INSTALL_DIR "${JUCE_INSTALL_DESTINATION}")
+ set(JUCEAIDE_PATH "${JUCE_TOOL_INSTALL_DIR}/${JUCE_JUCEAIDE_NAME}")
+ configure_package_config_file("${JUCE_CMAKE_UTILS_DIR}/JUCEConfig.cmake.in"
+@@ -148,7 +148,6 @@
+     PATH_VARS UTILS_INSTALL_DIR JUCEAIDE_PATH JUCE_MODULE_PATH
+     INSTALL_DESTINATION "${JUCE_INSTALL_DESTINATION}")
+ 
+-set(JUCE_MODULE_PATH "${JUCE_MODULES_DIR}")
+ set(UTILS_INSTALL_DIR "${CMAKE_CURRENT_SOURCE_DIR}/extras/Build/CMake")
+ get_target_property(JUCEAIDE_PATH juceaide IMPORTED_LOCATION)
+ configure_package_config_file("${JUCE_CMAKE_UTILS_DIR}/JUCEConfig.cmake.in"
+diff --git a/extras/Build/juceaide/CMakeLists.txt b/extras/Build/juceaide/CMakeLists.txt
+index 7ef20eddf1..3dfb1f1802 100644
+--- a/extras/Build/juceaide/CMakeLists.txt
++++ b/extras/Build/juceaide/CMakeLists.txt
+@@ -153,7 +153,7 @@
+ 
+     add_executable(juce::juceaide ALIAS juceaide)
+ 
+-    set(JUCE_TOOL_INSTALL_DIR "bin/JUCE-${JUCE_VERSION}" CACHE STRING
++    set(JUCE_TOOL_INSTALL_DIR "bin" CACHE STRING
+         "The location, relative to the install prefix, where juceaide will be installed")
+ 
+     install(PROGRAMS "${imported_location}" DESTINATION "${JUCE_TOOL_INSTALL_DIR}")
+diff --git a/modules/CMakeLists.txt b/modules/CMakeLists.txt
+index 27c987abe2..5b8de75bde 100644
+--- a/modules/CMakeLists.txt
++++ b/modules/CMakeLists.txt
+@@ -31,7 +31,7 @@
+ # ==============================================================================
+ 
+ juce_add_modules(
+-    INSTALL_PATH "include/JUCE-${JUCE_VERSION}/modules"
++    INSTALL_PATH "share/juce/modules"
+     ALIAS_NAMESPACE juce
+     juce_analytics
+     juce_animation
diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
new file mode 100644
index 000000000000..308103c09bb7
--- /dev/null
+++ b/pkgs/by-name/ju/juce/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  stdenv,
+  overrideSDK,
+  fetchFromGitHub,
+
+  # Native build inputs
+  cmake,
+  pkg-config,
+  makeWrapper,
+
+  # Dependencies
+  alsa-lib,
+  freetype,
+  curl,
+  libglvnd,
+  webkitgtk_4_0,
+  pcre2,
+  libsysprof-capture,
+  util-linuxMinimal,
+  libselinux,
+  libsepol,
+  libthai,
+  libdatrie,
+  libXdmcp,
+  lerc,
+  libxkbcommon,
+  libepoxy,
+  libXtst,
+  sqlite,
+  fontconfig,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  # Rebind this in a separate let-binding so that we can then rebind stdenv without infrec below
+  stdenv' = stdenv;
+in
+let
+  stdenv = if stdenv'.hostPlatform.isDarwin then overrideSDK stdenv' "11.0" else stdenv';
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "juce";
+  version = "8.0.7";
+
+  src = fetchFromGitHub {
+    owner = "juce-framework";
+    repo = "juce";
+    tag = finalAttrs.version;
+    hash = "sha256-nl4pUSkUKqpMoehzq0MS5pjHpYDkrFpUsY8BwpQObCM=";
+  };
+
+  patches = [
+    # Adapted from https://gitlab.archlinux.org/archlinux/packaging/packages/juce/-/raw/4e6d34034b102af3cd762a983cff5dfc09e44e91/juce-6.1.2-cmake_install.patch
+    # for Juce 8.0.4.
+    ./juce-8.0.4-cmake_install.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs =
+    [
+      freetype # libfreetype.so
+      curl # libcurl.so
+      (lib.getLib stdenv.cc.cc) # libstdc++.so libgcc_s.so
+      pcre2 # libpcre2.pc
+      libsysprof-capture
+      libthai
+      libdatrie
+      lerc
+      libepoxy
+      sqlite
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib # libasound.so
+      libglvnd # libGL.so
+      webkitgtk_4_0 # webkit2gtk-4.0
+      util-linuxMinimal
+      libselinux
+      libsepol
+      libXdmcp
+      libxkbcommon
+      libXtst
+    ];
+
+  propagatedBuildInputs = [ fontconfig ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/juceaide";
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Cross-platform C++ application framework";
+    longDescription = "Open-source cross-platform C++ application framework for creating desktop and mobile applications, including VST, VST3, AU, AUv3, AAX and LV2 audio plug-ins";
+    homepage = "https://juce.com/";
+    changelog = "https://github.com/juce-framework/JUCE/blob/${finalAttrs.version}/CHANGE_LIST.md";
+    license = with lib.licenses; [
+      agpl3Only # Or alternatively the JUCE license, but that would not be included in nixpkgs then
+    ];
+    maintainers = with lib.maintainers; [ kashw2 ];
+    platforms = lib.platforms.all;
+    mainProgram = "juceaide";
+  };
+})
diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
deleted file mode 100644
index 16956d078fc9..000000000000
--- a/pkgs/development/misc/juce/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  # Native build inputs
-  cmake,
-  pkg-config,
-  makeWrapper,
-
-  # Dependencies
-  alsa-lib,
-  freetype,
-  curl,
-  libglvnd,
-  webkitgtk_4_0,
-  pcre2,
-  libsysprof-capture,
-  util-linuxMinimal,
-  libselinux,
-  libsepol,
-  libthai,
-  libdatrie,
-  libXdmcp,
-  lerc,
-  libxkbcommon,
-  libepoxy,
-  libXtst,
-  sqlite,
-  fontconfig,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "juce";
-  version = "8.0.7";
-
-  src = fetchFromGitHub {
-    owner = "juce-framework";
-    repo = "juce";
-    tag = finalAttrs.version;
-    hash = "sha256-nl4pUSkUKqpMoehzq0MS5pjHpYDkrFpUsY8BwpQObCM=";
-  };
-
-  patches = [
-    # Adapted from https://gitlab.archlinux.org/archlinux/packaging/packages/juce/-/raw/4e6d34034b102af3cd762a983cff5dfc09e44e91/juce-6.1.2-cmake_install.patch
-    # for Juce 8.0.4.
-    ./juce-8.0.4-cmake_install.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-  ];
-
-  buildInputs =
-    [
-      freetype # libfreetype.so
-      curl # libcurl.so
-      (lib.getLib stdenv.cc.cc) # libstdc++.so libgcc_s.so
-      pcre2 # libpcre2.pc
-      libsysprof-capture
-      libthai
-      libdatrie
-      lerc
-      libepoxy
-      sqlite
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib # libasound.so
-      libglvnd # libGL.so
-      webkitgtk_4_0 # webkit2gtk-4.0
-      util-linuxMinimal
-      libselinux
-      libsepol
-      libXdmcp
-      libxkbcommon
-      libXtst
-    ];
-
-  propagatedBuildInputs = [ fontconfig ];
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgram = "${placeholder "out"}/bin/juceaide";
-  versionCheckProgramArg = "version";
-  doInstallCheck = true;
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Cross-platform C++ application framework";
-    longDescription = "Open-source cross-platform C++ application framework for creating desktop and mobile applications, including VST, VST3, AU, AUv3, AAX and LV2 audio plug-ins";
-    homepage = "https://juce.com/";
-    changelog = "https://github.com/juce-framework/JUCE/blob/${finalAttrs.version}/CHANGE_LIST.md";
-    license = with lib.licenses; [
-      agpl3Only # Or alternatively the JUCE license, but that would not be included in nixpkgs then
-    ];
-    maintainers = with lib.maintainers; [ kashw2 ];
-    platforms = lib.platforms.all;
-    mainProgram = "juceaide";
-  };
-})
diff --git a/pkgs/development/misc/juce/juce-8.0.4-cmake_install.patch b/pkgs/development/misc/juce/juce-8.0.4-cmake_install.patch
deleted file mode 100644
index 74f60ef75a64..000000000000
--- a/pkgs/development/misc/juce/juce-8.0.4-cmake_install.patch
+++ /dev/null
@@ -1,51 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 019aa86c51..ceb7b2a8e5 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -137,10 +137,10 @@
-     VERSION ${JUCE_VERSION}
-     COMPATIBILITY ExactVersion)
- 
--set(JUCE_INSTALL_DESTINATION "lib/cmake/JUCE-${JUCE_VERSION}" CACHE STRING
-+set(JUCE_INSTALL_DESTINATION "lib/cmake/juce" CACHE STRING
-     "The location, relative to the install prefix, where the JUCE config file will be installed")
- 
--set(JUCE_MODULE_PATH "include/JUCE-${JUCE_VERSION}/modules")
-+set(JUCE_MODULE_PATH "share/juce/modules")
- set(UTILS_INSTALL_DIR "${JUCE_INSTALL_DESTINATION}")
- set(JUCEAIDE_PATH "${JUCE_TOOL_INSTALL_DIR}/${JUCE_JUCEAIDE_NAME}")
- configure_package_config_file("${JUCE_CMAKE_UTILS_DIR}/JUCEConfig.cmake.in"
-@@ -148,7 +148,6 @@
-     PATH_VARS UTILS_INSTALL_DIR JUCEAIDE_PATH JUCE_MODULE_PATH
-     INSTALL_DESTINATION "${JUCE_INSTALL_DESTINATION}")
- 
--set(JUCE_MODULE_PATH "${JUCE_MODULES_DIR}")
- set(UTILS_INSTALL_DIR "${CMAKE_CURRENT_SOURCE_DIR}/extras/Build/CMake")
- get_target_property(JUCEAIDE_PATH juceaide IMPORTED_LOCATION)
- configure_package_config_file("${JUCE_CMAKE_UTILS_DIR}/JUCEConfig.cmake.in"
-diff --git a/extras/Build/juceaide/CMakeLists.txt b/extras/Build/juceaide/CMakeLists.txt
-index 7ef20eddf1..3dfb1f1802 100644
---- a/extras/Build/juceaide/CMakeLists.txt
-+++ b/extras/Build/juceaide/CMakeLists.txt
-@@ -153,7 +153,7 @@
- 
-     add_executable(juce::juceaide ALIAS juceaide)
- 
--    set(JUCE_TOOL_INSTALL_DIR "bin/JUCE-${JUCE_VERSION}" CACHE STRING
-+    set(JUCE_TOOL_INSTALL_DIR "bin" CACHE STRING
-         "The location, relative to the install prefix, where juceaide will be installed")
- 
-     install(PROGRAMS "${imported_location}" DESTINATION "${JUCE_TOOL_INSTALL_DIR}")
-diff --git a/modules/CMakeLists.txt b/modules/CMakeLists.txt
-index 27c987abe2..5b8de75bde 100644
---- a/modules/CMakeLists.txt
-+++ b/modules/CMakeLists.txt
-@@ -31,7 +31,7 @@
- # ==============================================================================
- 
- juce_add_modules(
--    INSTALL_PATH "include/JUCE-${JUCE_VERSION}/modules"
-+    INSTALL_PATH "share/juce/modules"
-     ALIAS_NAMESPACE juce
-     juce_analytics
-     juce_animation
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85278cf90f59..bf222f33c540 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2521,10 +2521,6 @@ with pkgs;
 
   jellyfin-mpv-shim = python3Packages.callPackage ../applications/video/jellyfin-mpv-shim { };
 
-  juce = callPackage ../development/misc/juce {
-    stdenv = if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "11.0" else stdenv;
-  };
-
   kaldi = callPackage ../tools/audio/kaldi {
     inherit (darwin.apple_sdk.frameworks) Accelerate;
   };
