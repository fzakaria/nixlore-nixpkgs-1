From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvr-samples: init at 1.26.7
Date: Mon, 01 Jan 2024 21:29:58 +0000
Message-ID: <278146.patch.b8f1eb75ae3e@nixpkgs.nixlore.dev>
In-Reply-To: <278146@nixpkgs.nixlore.dev>
References: <278146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278146/commits/b8f1eb75ae3e4b9ace55564afbe97262a1ef2c8c
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../disable-steamvr-sdk-check.patch           | 13 ++++
 .../op/openvr-samples/fix-assets-paths.patch  | 44 ++++++++++++
 .../op/openvr-samples/fix-output-path.patch   | 17 +++++
 pkgs/by-name/op/openvr-samples/package.nix    | 69 +++++++++++++++++++
 .../op/openvr-samples/use-system-deps.patch   | 47 +++++++++++++
 5 files changed, 190 insertions(+)
 create mode 100644 pkgs/by-name/op/openvr-samples/disable-steamvr-sdk-check.patch
 create mode 100644 pkgs/by-name/op/openvr-samples/fix-assets-paths.patch
 create mode 100644 pkgs/by-name/op/openvr-samples/fix-output-path.patch
 create mode 100644 pkgs/by-name/op/openvr-samples/package.nix
 create mode 100644 pkgs/by-name/op/openvr-samples/use-system-deps.patch

diff --git a/pkgs/by-name/op/openvr-samples/disable-steamvr-sdk-check.patch b/pkgs/by-name/op/openvr-samples/disable-steamvr-sdk-check.patch
new file mode 100644
index 000000000000..f0f905164580
--- /dev/null
+++ b/pkgs/by-name/op/openvr-samples/disable-steamvr-sdk-check.patch
@@ -0,0 +1,13 @@
+diff --git a/samples/CMakeLists.txt b/samples/CMakeLists.txt
+index 545ff1a..8eb4c0c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -50,7 +50,7 @@ set(SHARED_SRC_DIR ${CMAKE_CURRENT_SOURCE_DIR}/shared)
+ 
+ # Check that the steamVR SDK is installed 
+ # (needed to prevent a segfault in OpenVR).
+-if(CMAKE_HOST_UNIX)
++if(0)
+   find_file(OPENVRPATHS openvrpaths.vrpath PATHS $ENV{HOME}/.config/openvr "$ENV{HOME}/Library/Application Support/OpenVR/.openvr")
+   if(${OPENVRPATHS} MATCHES OPENVRPATHS-NOTFOUND)
+     message(FATAL_ERROR "${OPENVRPATHS} Please install SteamVR SDK to continue..")
diff --git a/pkgs/by-name/op/openvr-samples/fix-assets-paths.patch b/pkgs/by-name/op/openvr-samples/fix-assets-paths.patch
new file mode 100644
index 000000000000..16aa5a1c70c9
--- /dev/null
+++ b/pkgs/by-name/op/openvr-samples/fix-assets-paths.patch
@@ -0,0 +1,44 @@
+diff --git a/samples/hellovr_opengl/hellovr_opengl_main.cpp b/samples/hellovr_opengl/hellovr_opengl_main.cpp
+index 3e276ba..088593d 100644
+--- a/hellovr_opengl/hellovr_opengl_main.cpp
++++ b/hellovr_opengl/hellovr_opengl_main.cpp
+@@ -534,7 +534,7 @@ bool CMainApplication::BInit()
+ 		return false;
+ 	}
+ 
+-	vr::VRInput()->SetActionManifestPath( Path_MakeAbsolute( "../hellovr_actions.json", Path_StripFilename( Path_GetExecutablePath() ) ).c_str() );
++	vr::VRInput()->SetActionManifestPath( Path_MakeAbsolute( "../share/openvr/hellovr_actions.json", Path_StripFilename( Path_GetExecutablePath() ) ).c_str() );
+ 
+ 	vr::VRInput()->GetActionHandle( "/actions/demo/in/HideCubes", &m_actionHideCubes );
+ 	vr::VRInput()->GetActionHandle( "/actions/demo/in/HideThisController", &m_actionHideThisController);
+@@ -1101,7 +1101,7 @@ bool CMainApplication::CreateAllShaders()
+ bool CMainApplication::SetupTexturemaps()
+ {
+ 	std::string sExecutableDirectory = Path_StripFilename( Path_GetExecutablePath() );
+-	std::string strFullPath = Path_MakeAbsolute( "../cube_texture.png", sExecutableDirectory );
++	std::string strFullPath = Path_MakeAbsolute( "../share/openvr/cube_texture.png", sExecutableDirectory );
+ 	
+ 	std::vector<unsigned char> imageRGBA;
+ 	unsigned nImageWidth, nImageHeight;
+diff --git a/samples/hellovr_vulkan/hellovr_vulkan_main.cpp b/samples/hellovr_vulkan/hellovr_vulkan_main.cpp
+index 07aa245..8e10d73 100644
+--- a/hellovr_vulkan/hellovr_vulkan_main.cpp
++++ b/hellovr_vulkan/hellovr_vulkan_main.cpp
+@@ -1802,7 +1802,7 @@ bool CMainApplication::CreateAllShaders()
+ 		for ( int32_t nStage = 0; nStage <= 1; nStage++ )
+ 		{
+ 			char shaderFileName[ 1024 ];
+-			sprintf( shaderFileName, "../shaders/%s_%s.spv", pShaderNames[ nShader ], pStageNames[ nStage ] );
++			sprintf( shaderFileName, "../share/openvr/shaders/%s_%s.spv", pShaderNames[ nShader ], pStageNames[ nStage ] );
+ 			std::string shaderPath =  Path_MakeAbsolute( shaderFileName, sExecutableDirectory );
+ 
+ 			FILE *fp = fopen( shaderPath.c_str(), "rb" );
+@@ -2135,7 +2135,7 @@ void CMainApplication::CreateAllDescriptorSets()
+ bool CMainApplication::SetupTexturemaps()
+ {
+ 	std::string sExecutableDirectory = Path_StripFilename( Path_GetExecutablePath() );
+-	std::string strFullPath = Path_MakeAbsolute( "../cube_texture.png", sExecutableDirectory );
++	std::string strFullPath = Path_MakeAbsolute( "../share/openvr/cube_texture.png", sExecutableDirectory );
+ 	
+ 	std::vector< unsigned char > imageRGBA;
+ 	unsigned nImageWidth, nImageHeight;
diff --git a/pkgs/by-name/op/openvr-samples/fix-output-path.patch b/pkgs/by-name/op/openvr-samples/fix-output-path.patch
new file mode 100644
index 000000000000..6c0c49300338
--- /dev/null
+++ b/pkgs/by-name/op/openvr-samples/fix-output-path.patch
@@ -0,0 +1,17 @@
+diff --git a/samples/CMakeLists.txt b/samples/CMakeLists.txt
+index 545ff1a..a21be3f 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -58,9 +58,9 @@ if(CMAKE_HOST_UNIX)
+ endif()
+ 
+ # Default output directory.
+-set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/bin/${ARCH_TARGET})
+-set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/bin/${ARCH_TARGET})
+-set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/bin/${ARCH_TARGET})
++set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/bin)
++set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/bin)
++set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/bin)
+ 
+ # Force output directory destination, especially for MSVC (@so7747857).
+ function(setTargetOutputDirectory target)
diff --git a/pkgs/by-name/op/openvr-samples/package.nix b/pkgs/by-name/op/openvr-samples/package.nix
new file mode 100644
index 000000000000..542757e1affd
--- /dev/null
+++ b/pkgs/by-name/op/openvr-samples/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  openvr,
+  cmake,
+  pkg-config,
+  libGL,
+  glew,
+  SDL2,
+  vulkan-headers,
+  vulkan-loader,
+  libsForQt5
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openvr-samples";
+
+  inherit (openvr) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/samples";
+
+  patches = [
+    ./disable-steamvr-sdk-check.patch
+    ./fix-output-path.patch
+    ./use-system-deps.patch
+    ./fix-assets-paths.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libGL
+    glew
+    SDL2
+    vulkan-headers
+    vulkan-loader
+    openvr
+    libsForQt5.qtbase
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  postUnpack = ''
+    mkdir -p $sourceRoot/share
+    mv $sourceRoot/bin/*.json $sourceRoot/bin/*.png $sourceRoot/bin/shaders $sourceRoot/share
+    rm -rf $sourceRoot/bin $sourceRoot/thirdparty
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin \
+      bin/hellovr_opengl \
+      bin/hellovr_vulkan \
+      bin/helloworldoverlay \
+      bin/tracked_camera_openvr_sample
+
+    install -d $out/share/openvr
+    cp -Tr ../share $out/share/openvr
+
+    runHook postInstall
+  '';
+
+  meta = openvr.meta // {
+    description = "Example programs for OpenVR";
+    maintainers = with lib.maintainers; [Scrumplex];
+  };
+})
diff --git a/pkgs/by-name/op/openvr-samples/use-system-deps.patch b/pkgs/by-name/op/openvr-samples/use-system-deps.patch
new file mode 100644
index 000000000000..8aff031ea1d3
--- /dev/null
+++ b/pkgs/by-name/op/openvr-samples/use-system-deps.patch
@@ -0,0 +1,47 @@
+diff --git a/samples/CMakeLists.txt b/samples/CMakeLists.txt
+index 545ff1a..c984c63 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -124,6 +124,7 @@ endif()
+ 
+ ## SDL 2
+ ## osx32 and linux32 cmake can spot each others' .so and .a files, so keep them apart
++if(0)
+ if(${CMAKE_SYSTEM_NAME} MATCHES "Darwin")
+   foreach(lib ${SDL_REQUIRED_LIBRARIES})
+     find_library(${lib}_LIBRARY
+@@ -167,7 +168,14 @@ if(NOT (${CMAKE_SYSTEM_NAME} MATCHES "Darwin"))
+   )
+   set(VULKAN_INCLUDE_DIR ${THIRDPARTY_DIR}/vulkan-1.0.49.0/include)
+ endif()
++endif()
++
++find_package(sdl2 REQUIRED)
++find_package(VulkanHeaders REQUIRED)
++find_package(VulkanLoader REQUIRED)
+ 
++list(APPEND SDL2_LIBRARIES "SDL2::SDL2")
++list(APPEND VULKAN_LIBRARY "Vulkan::Headers" "Vulkan::Loader")
+ 
+ ## Qt 5
+ ## Important :
+@@ -200,6 +208,7 @@ endforeach()
+ # Correct QT_FLAGS having semicolons, which break the compile step on POSIX
+ list(REMOVE_DUPLICATES QT_FLAGS)
+ 
++if(0)
+ ## OpenVR API path
+ find_library(OPENVR_LIBRARIES
+   NAMES
+@@ -215,7 +224,10 @@ find_library(OPENVR_LIBRARIES
+   NO_CMAKE_FIND_ROOT_PATH
+ )
+ set(OPENVR_INCLUDE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/../headers)
+-
++endif()
++find_package(PkgConfig REQUIRED)
++pkg_check_modules(OPENVR REQUIRED openvr)
++set(OPENVR_INCLUDE_DIR "${OPENVR_INCLUDE_DIRS}")
+ 
+ # -----------------------------------------------------------------------------
+ ## SHARED SOURCES ##
