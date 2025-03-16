From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] colmap: drop libsForQt5.callPackage
Date: Sun, 16 Mar 2025 15:28:14 +0000
Message-ID: <390412.patch.f2cf8cbc768d@nixpkgs.nixlore.dev>
In-Reply-To: <390412@nixpkgs.nixlore.dev>
References: <390412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390412/commits/f2cf8cbc768dee7db0bd2dee05b65ea93fe589fb
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colmap/package.nix | 3 +--
 pkgs/top-level/all-packages.nix    | 1 -
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
index 1db5b562a079..ba975fb6dc00 100644
--- a/pkgs/by-name/co/colmap/package.nix
+++ b/pkgs/by-name/co/colmap/package.nix
@@ -11,7 +11,6 @@
   glog,
   libGLU,
   glew,
-  qtbase,
   flann,
   cgal,
   gmp,
@@ -71,7 +70,7 @@ stdenv'.mkDerivation rec {
       glog
       libGLU
       glew
-      qtbase
+      qt5.qtbase
       flann
       lz4
       cgal
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39af160d6431..f77d7a718a65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5577,7 +5577,6 @@ with pkgs;
     inherit (llvmPackages) lld stdenv;
   };
 
-  colmap = libsForQt5.callPackage ../by-name/co/colmap/package.nix { };
   colmapWithCuda = colmap.override { cudaSupport = true; };
 
   opensplatWithCuda = opensplat.override { cudaSupport = true; };
