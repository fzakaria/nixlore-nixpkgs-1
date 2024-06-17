From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fixup! fixup! fixup! nerfstudio: init at 1.1.2
Date: Mon, 17 Jun 2024 19:20:32 +0000
Message-ID: <320599.patch.6d192c8a0bea@nixpkgs.nixlore.dev>
In-Reply-To: <320599@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599/commits/6d192c8a0bead98a27e238e601b86e8def03e287
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open3d/package.nix | 47 ++++++++++++------------------
 1 file changed, 18 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/op/open3d/package.nix b/pkgs/by-name/op/open3d/package.nix
index 35e381b7ead7..3f7a06761a52 100644
--- a/pkgs/by-name/op/open3d/package.nix
+++ b/pkgs/by-name/op/open3d/package.nix
@@ -2,42 +2,42 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmake,
-  withPython ? false,
-  ispc,
-  jsoncpp,
-  vulkan-loader,
-  vulkan-headers,
-  glfw3,
-  xorg,
   assimp,
-  pkg-config,
   blas,
+  boringssl,
+  cmake,
+  config,
+  cudaSupport ? config.cudaSupport,
   curl,
+  draco,
   eigen,
   embree,
+  filament,
+  fmt,
   glew,
+  glfw3,
   imgui,
-  nasm,
-  tinyobjloader,
+  ispc,
+  jsoncpp,
   libjpeg,
-  filament,
   libjpeg_turbo,
+  liblzf,
   libpng,
   libz,
-  liblzf,
   msgpack,
-  fmt,
   nanoflann,
-  boringssl,
+  nasm,
+  pkg-config,
   qhull,
   stdgpu,
   tbb,
-  draco,
+  tinyobjloader,
   vtk,
+  vulkan-headers,
+  vulkan-loader,
+  withPython ? false,
+  xorg,
   zeromq,
-  config,
-  cudaSupport ? false,
 }:
 
 let
@@ -62,20 +62,9 @@ stdenv.mkDerivation rec {
     ./Findliblzf.cmake
   ];
   extraFindPackages = ''
-    # find_package(jsoncpp REQUIRED GLOBAL)
-    # add_library(jsoncpp ALIAS jsoncpp_lib)
-
     find_package(msgpack REQUIRED GLOBAL)
     find_package(TinyGLTF REQUIRED GLOBAL)
     add_library(TinyGLTF::TinyGLTF ALIAS tinygltf::tinygltf)
-
-    # find_package(ZeroMQ REQUIRED GLOBAL)
-    # libzmq, libzmq-static
-    # add_library(Open3D::3rdparty_zeromq ALIAS libzmq-static)
-
-    # find_package(PkgConfig REQUIRED)
-    # pkg_check_modules(LIBCURL libcurl REQUIRED IMPORTED_TARGET)
-    # add_library(ext_curl ALIAS PkgConfig::LIBCURL)
   '';
   passAsFile = [ "extraFindPackages" ];
 
