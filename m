From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] febio-studio: move to `pkgs/by-name`
Date: Fri, 02 Aug 2024 22:19:02 +0000
Message-ID: <331864.patch.aa4aae33c517@nixpkgs.nixlore.dev>
In-Reply-To: <331864@nixpkgs.nixlore.dev>
References: <331864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331864/commits/aa4aae33c51735f558819b9d8d20188edf997768
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../biology/febio-studio/cmake-install.patch  | 14 ---
 .../science/biology/febio-studio/default.nix  | 89 -------------------
 .../fe/febio-studio/cmake-install.patch       | 14 +++
 pkgs/by-name/fe/febio-studio/package.nix      | 89 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 103 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/febio-studio/cmake-install.patch
 delete mode 100644 pkgs/applications/science/biology/febio-studio/default.nix
 create mode 100644 pkgs/by-name/fe/febio-studio/cmake-install.patch
 create mode 100644 pkgs/by-name/fe/febio-studio/package.nix

diff --git a/pkgs/applications/science/biology/febio-studio/cmake-install.patch b/pkgs/applications/science/biology/febio-studio/cmake-install.patch
deleted file mode 100644
index cf7dbf3c031e..000000000000
--- a/pkgs/applications/science/biology/febio-studio/cmake-install.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 7ad2c68eb2..0e3e978bd9 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -449,6 +449,9 @@
- 	set_property(TARGET ${FBS_BIN_NAME} PROPERTY AUTOGEN_BUILD_DIR ${CMAKE_BINARY_DIR}/CMakeFiles/AutoGen/FEBioStudio_autogen)
- endif()
- 
-+include(GNUInstallDirs)
-+install(TARGETS ${FBS_BIN_NAME} BUNDLE DESTINATION Applications)
-+
- macro(addLib name)
- 	add_library(${name} ${HDR_${name}} ${SRC_${name}})
- 	set_property(TARGET ${name} PROPERTY AUTOGEN_BUILD_DIR ${CMAKE_BINARY_DIR}/CMakeFiles/AutoGen/${name}_autogen)
diff --git a/pkgs/applications/science/biology/febio-studio/default.nix b/pkgs/applications/science/biology/febio-studio/default.nix
deleted file mode 100644
index 654046067dc8..000000000000
--- a/pkgs/applications/science/biology/febio-studio/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  overrideSDK,
-  fetchFromGitHub,
-  cmake,
-  ninja,
-  zlib,
-  libGLU,
-  qt6Packages,
-  febio,
-  glew,
-  sshSupport ? true,
-  openssl,
-  libssh,
-  tetgenSupport ? true,
-  tetgen,
-  ffmpegSupport ? true,
-  ffmpeg_7,
-  dicomSupport ? false,
-  dcmtk,
-  withModelRepo ? true,
-  withCadFeatures ? false,
-}:
-
-let
-  stdenv' =
-    if stdenv.isDarwin then
-      overrideSDK stdenv {
-        darwinSdkVersion = "11.0";
-        darwinMinVersion = "10.15";
-      }
-    else
-      stdenv;
-in
-
-stdenv'.mkDerivation (finalAttrs: {
-  pname = "febio-studio";
-  version = "2.7";
-
-  src = fetchFromGitHub {
-    owner = "febiosoftware";
-    repo = "FEBioStudio";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ggIzz6bvNjqlI8s31EVnbM0TOspBSc9/myKpWukS3MU=";
-  };
-
-  patches = [ ./cmake-install.patch ];
-
-  cmakeFlags =
-    [ (lib.cmakeFeature "Qt_Root" "${qt6Packages.qtbase}") ]
-    ++ lib.optional sshSupport "-DUSE_SSH=On"
-    ++ lib.optional tetgenSupport "-DUSE_TETGEN=On"
-    ++ lib.optional ffmpegSupport "-DUSE_FFMPEG=On"
-    ++ lib.optional dicomSupport "-DUSE_DICOM=On"
-    ++ lib.optional withModelRepo "-DMODEL_REPO=On"
-    ++ lib.optional withCadFeatures "-DCAD_FEATURES=On";
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    qt6Packages.wrapQtAppsHook
-  ];
-
-  buildInputs =
-    [
-      zlib
-      libGLU
-      glew
-      qt6Packages.qtbase
-      febio
-    ]
-    ++ lib.optionals sshSupport [
-      openssl
-      libssh
-    ]
-    ++ lib.optional tetgenSupport tetgen
-    ++ lib.optional ffmpegSupport ffmpeg_7
-    ++ lib.optional dicomSupport dcmtk;
-
-  meta = {
-    description = "FEBio Suite Solver";
-    mainProgram = "FEBioStudio";
-    license = with lib.licenses; [ mit ];
-    homepage = "https://febio.org/";
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
-  };
-})
diff --git a/pkgs/by-name/fe/febio-studio/cmake-install.patch b/pkgs/by-name/fe/febio-studio/cmake-install.patch
new file mode 100644
index 000000000000..cf7dbf3c031e
--- /dev/null
+++ b/pkgs/by-name/fe/febio-studio/cmake-install.patch
@@ -0,0 +1,14 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 7ad2c68eb2..0e3e978bd9 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -449,6 +449,9 @@
+ 	set_property(TARGET ${FBS_BIN_NAME} PROPERTY AUTOGEN_BUILD_DIR ${CMAKE_BINARY_DIR}/CMakeFiles/AutoGen/FEBioStudio_autogen)
+ endif()
+ 
++include(GNUInstallDirs)
++install(TARGETS ${FBS_BIN_NAME} BUNDLE DESTINATION Applications)
++
+ macro(addLib name)
+ 	add_library(${name} ${HDR_${name}} ${SRC_${name}})
+ 	set_property(TARGET ${name} PROPERTY AUTOGEN_BUILD_DIR ${CMAKE_BINARY_DIR}/CMakeFiles/AutoGen/${name}_autogen)
diff --git a/pkgs/by-name/fe/febio-studio/package.nix b/pkgs/by-name/fe/febio-studio/package.nix
new file mode 100644
index 000000000000..654046067dc8
--- /dev/null
+++ b/pkgs/by-name/fe/febio-studio/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  overrideSDK,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  zlib,
+  libGLU,
+  qt6Packages,
+  febio,
+  glew,
+  sshSupport ? true,
+  openssl,
+  libssh,
+  tetgenSupport ? true,
+  tetgen,
+  ffmpegSupport ? true,
+  ffmpeg_7,
+  dicomSupport ? false,
+  dcmtk,
+  withModelRepo ? true,
+  withCadFeatures ? false,
+}:
+
+let
+  stdenv' =
+    if stdenv.isDarwin then
+      overrideSDK stdenv {
+        darwinSdkVersion = "11.0";
+        darwinMinVersion = "10.15";
+      }
+    else
+      stdenv;
+in
+
+stdenv'.mkDerivation (finalAttrs: {
+  pname = "febio-studio";
+  version = "2.7";
+
+  src = fetchFromGitHub {
+    owner = "febiosoftware";
+    repo = "FEBioStudio";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ggIzz6bvNjqlI8s31EVnbM0TOspBSc9/myKpWukS3MU=";
+  };
+
+  patches = [ ./cmake-install.patch ];
+
+  cmakeFlags =
+    [ (lib.cmakeFeature "Qt_Root" "${qt6Packages.qtbase}") ]
+    ++ lib.optional sshSupport "-DUSE_SSH=On"
+    ++ lib.optional tetgenSupport "-DUSE_TETGEN=On"
+    ++ lib.optional ffmpegSupport "-DUSE_FFMPEG=On"
+    ++ lib.optional dicomSupport "-DUSE_DICOM=On"
+    ++ lib.optional withModelRepo "-DMODEL_REPO=On"
+    ++ lib.optional withCadFeatures "-DCAD_FEATURES=On";
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    [
+      zlib
+      libGLU
+      glew
+      qt6Packages.qtbase
+      febio
+    ]
+    ++ lib.optionals sshSupport [
+      openssl
+      libssh
+    ]
+    ++ lib.optional tetgenSupport tetgen
+    ++ lib.optional ffmpegSupport ffmpeg_7
+    ++ lib.optional dicomSupport dcmtk;
+
+  meta = {
+    description = "FEBio Suite Solver";
+    mainProgram = "FEBioStudio";
+    license = with lib.licenses; [ mit ];
+    homepage = "https://febio.org/";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b5edd0e6b65..78b56dcc9861 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37181,8 +37181,6 @@ with pkgs;
 
   fastp = callPackage ../applications/science/biology/fastp { };
 
-  febio-studio = callPackage ../applications/science/biology/febio-studio { };
-
   flywheel-cli = callPackage ../applications/science/biology/flywheel-cli { };
 
   hh-suite = callPackage ../applications/science/biology/hh-suite {
