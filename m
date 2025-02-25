From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] mirtk: disable DrawEM module; remove itk_5_2 dep
Date: Tue, 25 Feb 2025 18:36:07 +0000
Message-ID: <385080.patch.130aa5f82555@nixpkgs.nixlore.dev>
In-Reply-To: <385080@nixpkgs.nixlore.dev>
References: <385080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385080/commits/130aa5f82555bd4bb340e381c0fe70f5cb95446c
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/mirtk/default.nix          | 18 +++++++++---------
 pkgs/top-level/all-packages.nix                |  2 +-
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/science/biology/mirtk/default.nix b/pkgs/development/libraries/science/biology/mirtk/default.nix
index 86bf1a1a93b7..f294494f3167 100644
--- a/pkgs/development/libraries/science/biology/mirtk/default.nix
+++ b/pkgs/development/libraries/science/biology/mirtk/default.nix
@@ -8,7 +8,6 @@
   eigen,
   libGLU,
   fltk,
-  itk,
   vtk_9_2,
   zlib,
   tbb,
@@ -27,19 +26,21 @@ stdenv.mkDerivation {
   };
 
   cmakeFlags = [
+    "-DMODULE_PointSet=ON"
+    "-DMODULE_IO=ON"
+    "-DMODULE_Registration=ON"
+    "-DMODULE_Transformation=ON"
+    "-DMODULE_Deformable=ON"
+    "-DMODULE_DrawEM=OFF"
+    "-DMODULE_Mapping=ON"
+    "-DMODULE_Scripting=ON"
+    "-DMODULE_Viewer=ON"
     "-DWITH_VTK=ON"
-    "-DBUILD_ALL_MODULES=ON"
     "-DWITH_TBB=ON"
-    "-DWITH_ITK=ON"
     "-DWITH_GIFTICLIB=ON"
     "-DWITH_NIFTILIB=ON"
   ];
 
-  # tries to download data during configuration
-  postPatch = ''
-    substituteInPlace Packages/DrawEM/CMakeLists.txt --replace "include(Atlases.cmake)" ""
-  '';
-
   # tests don't seem to be maintained and gtest fails to link with BUILD_TESTING=ON;
   # unclear if specific to Nixpkgs
   doCheck = false;
@@ -55,7 +56,6 @@ stdenv.mkDerivation {
     boost186
     eigen
     fltk
-    itk
     libGLU
     python3
     tbb
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf6ebb8818bb..8d837e613f43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17741,7 +17741,7 @@ with pkgs;
     autoconf = buildPackages.autoconf269;
   };
 
-  mirtk = callPackage ../development/libraries/science/biology/mirtk { itk = itk_5_2; };
+  mirtk = callPackage ../development/libraries/science/biology/mirtk { };
 
   nest = callPackage ../applications/science/biology/nest { };
 
