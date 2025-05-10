From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmp-library: init at 3.0.0
Date: Sat, 10 May 2025 01:22:10 +0000
Message-ID: <405747.patch.d194b7334f28@nixpkgs.nixlore.dev>
In-Reply-To: <405747@nixpkgs.nixlore.dev>
References: <405747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405747/commits/d194b7334f28373cb1df070a8b7b10e84ac98c8b
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pm/pmp-library/cmake_find_package.patch   |  52 +++++++++
 pkgs/by-name/pm/pmp-library/package.nix       | 101 ++++++++++++++++++
 2 files changed, 153 insertions(+)
 create mode 100644 pkgs/by-name/pm/pmp-library/cmake_find_package.patch
 create mode 100644 pkgs/by-name/pm/pmp-library/package.nix

diff --git a/pkgs/by-name/pm/pmp-library/cmake_find_package.patch b/pkgs/by-name/pm/pmp-library/cmake_find_package.patch
new file mode 100644
index 000000000000..fe03dae69909
--- /dev/null
+++ b/pkgs/by-name/pm/pmp-library/cmake_find_package.patch
@@ -0,0 +1,52 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 6ad955f..ae3584b 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -23,8 +23,6 @@ set(EXECUTABLE_OUTPUT_PATH ${PROJECT_BINARY_DIR})
+ set(CMAKE_MODULE_PATH ${PROJECT_SOURCE_DIR}/cmake)
+ 
+ if(PMP_BUILD_VIS)
+-  set(GLFW_SOURCE_DIR "external/glfw-3.3.8")
+-  set(GLEW_SOURCE_DIR "external/glew-2.2.0")
+   set(IMGUI_SOURCE_DIR "external/imgui-1.89.8")
+   set(STB_IMAGE_SOURCE_DIR "external/stb_image-2.28")
+   set(STB_IMAGE_WRITE_SOURCE_DIR "external/stb_image_write-1.16")
+@@ -32,34 +30,13 @@ if(PMP_BUILD_VIS)
+   add_subdirectory(${STB_IMAGE_WRITE_SOURCE_DIR})
+   add_subdirectory(${STB_IMAGE_SOURCE_DIR})
+ 
+-  # Building only the GLFW lib
+-  set(BUILD_SHARED_LIBS
+-      OFF
+-      CACHE BOOL "")
+-  set(GLFW_BUILD_EXAMPLES
+-      OFF
+-      CACHE BOOL "")
+-  set(GLFW_BUILD_TESTS
+-      OFF
+-      CACHE BOOL "")
+-  set(GLFW_BUILD_DOCS
+-      OFF
+-      CACHE BOOL "")
+-  set(GLFW_INSTALL
+-      OFF
+-      CACHE BOOL "")
+-
+   # setup use of GLFW and GLEW
+   if(NOT EMSCRIPTEN)
+-    add_subdirectory(${GLFW_SOURCE_DIR} ${GLEW_SOURCE_DIR})
+-
++    find_package(glfw3 REQUIRED)
++    find_package(GLEW REQUIRED)
++    
+     add_definitions(-DGLEW_STATIC)
+-    add_library(glew STATIC ${GLEW_SOURCE_DIR}/src/glew.c
+-                            ${GLEW_SOURCE_DIR}/include)
+-    set_property(TARGET glew PROPERTY POSITION_INDEPENDENT_CODE ON)
+-    target_include_directories(glew PUBLIC ${GLEW_SOURCE_DIR}/include
+-                                           ${GLFW_SOURCE_DIR}/include)
+-    target_link_libraries(glew ${GLFW_LIBRARIES})
++    add_library(glew ALIAS GLEW::GLEW)
+   endif()
+ 
+   # setup IMGUI
diff --git a/pkgs/by-name/pm/pmp-library/package.nix b/pkgs/by-name/pm/pmp-library/package.nix
new file mode 100644
index 000000000000..f3614f02a63c
--- /dev/null
+++ b/pkgs/by-name/pm/pmp-library/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  eigen,
+  gtest,
+  glew,
+  glfw,
+  libGL,
+  libX11,
+  libXcursor,
+  libXi,
+  libXinerama,
+  libXrandr,
+  nix-update-script,
+  withViewer ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pmp-library";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "pmp-library";
+    repo = "pmp-library";
+    tag = finalAttrs.version;
+    hash = "sha256-h9uYGEg+0Pzj5eQl5Suuj0ePsCzPHOI0kLJEsa32nVQ=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  patches = [
+    # Vendor in nixpkgs libraries for `glew` and `glfw`, imgui is
+    # unvendored due to a build failure
+    ./cmake_find_package.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    eigen
+  ];
+
+  buildInputs =
+    lib.optionals withViewer [
+      glew
+      glfw
+    ]
+    ++ lib.optionals (withViewer && stdenv.hostPlatform.isLinux) [
+      libGL
+      libX11
+      libXcursor
+      libXi
+      libXinerama
+      libXrandr
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "PMP_BUILD_DOCS" false)
+    (lib.cmakeBool "PMP_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "PMP_BUILD_VIS" withViewer)
+    (lib.cmakeFeature "EIGEN3_INCLUDE_DIR" "${eigen}/include/eigen3")
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  nativeCheckInputs = [ gtest ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C++ Library for processing and visualizing polygon surface meshes";
+    longDescription = ''
+      The Polygon Mesh Processing Library is a modern C++ open-source
+      library for processing and visualizing polygon surface meshes.
+      Its main features are:
+      - An efficient and easy-to-use mesh data structure
+      - Standard algorithms such as decimation, remeshing, subdivision,
+        or smoothing
+      - Ready-to-use visualization tools
+      - Seamless cross-compilation to JavaScript
+    '';
+    homepage = "https://www.pmp-library.org";
+    changelog = "https://github.com/pmp-library/pmp-library/blob/${finalAttrs.version}/CHANGELOG.md";
+    # Upstream uses a MIT-style license with an explicit employer disclaimer
+    # to clarify that the contributor’s employer bears no responsibility.
+    # See: https://github.com/pmp-library/pmp-library/issues/237
+    license = {
+      shortName = "MIT License with employer disclaimer";
+      fullName = "MIT License with employer disclaimer";
+      free = true;
+      redistributable = true;
+      url = "https://github.com/pmp-library/pmp-library/blob/${finalAttrs.version}/LICENSE.txt";
+    };
+    maintainers = with lib.maintainers; [ yzx9 ];
+    platforms = lib.platforms.all;
+  };
+})
