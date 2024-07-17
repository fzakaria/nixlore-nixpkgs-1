From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] upscayl-ncnn: init at 20240601-103425
Date: Wed, 17 Jul 2024 13:29:12 +0000
Message-ID: <327919.patch.28ff185db16d@nixpkgs.nixlore.dev>
In-Reply-To: <327919@nixpkgs.nixlore.dev>
References: <327919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327919/commits/28ff185db16df4261348dd73e3f56973024bb521
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix_deprecated_glslang_include.patch      | 38 +++++++++++
 pkgs/by-name/up/upscayl-ncnn/package.nix      | 66 +++++++++++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/up/upscayl-ncnn/fix_deprecated_glslang_include.patch
 create mode 100644 pkgs/by-name/up/upscayl-ncnn/package.nix

diff --git a/pkgs/by-name/up/upscayl-ncnn/fix_deprecated_glslang_include.patch b/pkgs/by-name/up/upscayl-ncnn/fix_deprecated_glslang_include.patch
new file mode 100644
index 000000000000..2bd5c7833818
--- /dev/null
+++ b/pkgs/by-name/up/upscayl-ncnn/fix_deprecated_glslang_include.patch
@@ -0,0 +1,38 @@
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 7e4da27..0cd566d 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -98,28 +98,12 @@ else()
+ endif()
+ 
+ if(USE_SYSTEM_NCNN)
+-    set(GLSLANG_TARGET_DIR "GLSLANG-NOTFOUND" CACHE PATH "Absolute path to glslangTargets.cmake directory")
+-    if(NOT GLSLANG_TARGET_DIR AND NOT DEFINED ENV{GLSLANG_TARGET_DIR})
+-        message(WARNING "GLSLANG_TARGET_DIR must be defined! USE_SYSTEM_NCNN will be turned off.")
++    find_package(glslang)
++    add_library(SPIRV ALIAS glslang::SPIRV)
++    add_library(glslang ALIAS glslang::glslang)
++    if (NOT TARGET glslang OR NOT TARGET SPIRV)
++        message(WARNING "glslang or SPIRV target not found! USE_SYSTEM_NCNN will be turned off.")
+         set(USE_SYSTEM_NCNN OFF)
+-    else()
+-        message(STATUS "Using glslang install located at ${GLSLANG_TARGET_DIR}")
+-
+-        find_package(Threads)
+-
+-        include("${GLSLANG_TARGET_DIR}/OSDependentTargets.cmake")
+-        include("${GLSLANG_TARGET_DIR}/OGLCompilerTargets.cmake")
+-        if(EXISTS "${GLSLANG_TARGET_DIR}/HLSLTargets.cmake")
+-            # hlsl support can be optional
+-            include("${GLSLANG_TARGET_DIR}/HLSLTargets.cmake")
+-        endif()
+-        include("${GLSLANG_TARGET_DIR}/glslangTargets.cmake")
+-        include("${GLSLANG_TARGET_DIR}/SPIRVTargets.cmake")
+-
+-        if (NOT TARGET glslang OR NOT TARGET SPIRV)
+-            message(WARNING "glslang or SPIRV target not found! USE_SYSTEM_NCNN will be turned off.")
+-            set(USE_SYSTEM_NCNN OFF)
+-        endif()
+     endif()
+ endif()
+ 
diff --git a/pkgs/by-name/up/upscayl-ncnn/package.nix b/pkgs/by-name/up/upscayl-ncnn/package.nix
new file mode 100644
index 000000000000..3d50df7a2ce3
--- /dev/null
+++ b/pkgs/by-name/up/upscayl-ncnn/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ncnn,
+  glslang,
+  libwebp,
+  vulkan-headers,
+  vulkan-loader,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "upscayl-ncnn";
+  version = "20240601-103425";
+
+  src = fetchFromGitHub {
+    owner = "upscayl";
+    repo = "upscayl-ncnn";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-rGnjL+sU5x3VXHnvuYXVdxGmHdj9eBkIZK3CwL89lN0=";
+  };
+
+  patches = [
+    # those cmake files used are deprecated by glslang
+    # and have invalid paths when built by Nix
+    # https://github.com/upscayl/upscayl-ncnn/pull/5
+    ./fix_deprecated_glslang_include.patch
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    ncnn
+    glslang
+    libwebp
+    vulkan-headers
+    vulkan-loader
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_NCNN" true)
+    (lib.cmakeBool "USE_SYSTEM_WEBP" true)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 upscayl-bin $out/bin/upscayl-ncnn
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Upscayl backend powered by the NCNN framework and Real-ESRGAN architecture";
+    homepage = "https://github.com/upscayl/upscayl-ncnn";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "upscayl-ncnn";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.all;
+  };
+})
