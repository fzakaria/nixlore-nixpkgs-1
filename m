From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python311Packages.tensorflow-bin: Use CUDA 12
Date: Fri, 16 Aug 2024 01:40:04 +0000
Message-ID: <334996.patch.4aa67c9517ce@nixpkgs.nixlore.dev>
In-Reply-To: <334996@nixpkgs.nixlore.dev>
References: <334996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334996/commits/4aa67c9517ceada7f94e531ecec6899f938f12f4
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/bin.nix | 5 ++---
 pkgs/top-level/python-packages.nix                 | 2 +-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index 5b816bee894c..8e8fb14c5ff6 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -140,12 +140,11 @@ buildPythonPackage rec {
   postFixup =
     let
       # rpaths we only need to add if CUDA is enabled.
-      cudapaths = lib.optionals cudaSupport ([
+      cudapaths = lib.optionals cudaSupport [
         cudatoolkit.out
         cudatoolkit.lib
-      ] ++ lib.optionals (!cudaPackages.cudaFlags.isJetsonBuild) [
         cudnn
-      ]);
+      ];
 
       libpaths = [
         stdenv.cc.cc.lib
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c3fb9e6b5e2..0659918bfd9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15392,7 +15392,7 @@ self: super: with self; {
   tensorflow-bin = callPackage ../development/python-modules/tensorflow/bin.nix {
     inherit (pkgs.config) cudaSupport;
     # https://www.tensorflow.org/install/source#gpu
-    cudaPackages = pkgs.cudaPackages_11;
+    cudaPackages = pkgs.cudaPackages_12;
   };
 
   tensorflow-build = let
