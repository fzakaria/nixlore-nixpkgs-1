From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] fixup! fixup! nerfstudio: init at 1.1.2
Date: Mon, 17 Jun 2024 19:20:35 +0000
Message-ID: <320599.patch.85036cabd2c3@nixpkgs.nixlore.dev>
In-Reply-To: <320599@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599/commits/85036cabd2c3ee0eb491c95570168817f5c801ac
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open3d/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/op/open3d/package.nix b/pkgs/by-name/op/open3d/package.nix
index 651647bd752e..a9e568cfccbd 100644
--- a/pkgs/by-name/op/open3d/package.nix
+++ b/pkgs/by-name/op/open3d/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   assimp,
+  uvatlas,
   blas,
   boringssl,
   cmake,
@@ -118,6 +119,10 @@ stdenv.mkDerivation rec {
         "/usr/bin/matc" \
         "${lib.getExe' filament "matc"}"
 
+    substituteInPlace cpp/open3d/t/io/file_format/FilePCD.cpp cpp/open3d/io/file_format/FilePCD.cpp \
+      --replace-fail \
+        '<liblzf/lzf.h>' \
+        '<lzf.h>'
     sed -i "1r $extraFindPackagesPath" 3rdparty/find_dependencies.cmake
 
     rm -rf build/filament
@@ -138,6 +143,10 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = [
     # Remove noise
     "-Wno-int-to-pointer-cast"
+
+    # Whatever is wrogn with their buld system
+    "-I${lib.getDev liblzf}/include"
+    "-I${lib.getDev embree}/include"
   ];
 
   cmakeBuildDir = "builddir"; # build/ is checked in git
@@ -154,6 +163,7 @@ stdenv.mkDerivation rec {
       assimp
       blas
       boringssl
+      uvatlas
       curl
       draco.tinygltf
       eigen
