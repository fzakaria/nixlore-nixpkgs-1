From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python312Packages.torchvision: 0.21.0 -> 0.22.0
Date: Tue, 17 Jun 2025 11:54:30 +0000
Message-ID: <417514.patch.7a89da994a8c@nixpkgs.nixlore.dev>
In-Reply-To: <417514@nixpkgs.nixlore.dev>
References: <417514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417514/commits/7a89da994a8c14c3e4b1bfe554471263a847403f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/pytorch/vision/compare/refs/tags/v0.21.0...refs/tags/v0.22.0

Changelog: https://github.com/pytorch/vision/releases/tag/v0.22.0
(cherry picked from commit 6b2e25201ddc2d9105e0a1cc409708c7139b8acc)
---
 .../python-modules/torchvision/default.nix    | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index c7af5d89b760..6c2dc697492c 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -29,7 +29,7 @@ let
   inherit (torch) cudaCapabilities cudaPackages cudaSupport;
 
   pname = "torchvision";
-  version = "0.21.0";
+  version = "0.22.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -40,7 +40,7 @@ buildPythonPackage {
     owner = "pytorch";
     repo = "vision";
     tag = "v${version}";
-    hash = "sha256-eDWw1Lt/sUc2Xt6cqOM5xaOfmsm+NEL5lZO+cIJKMtU=";
+    hash = "sha256-+70Rhfma4dM5tRlYNz0cuuTIxRbYf6dsnAhvkw7a5kM=";
   };
 
   nativeBuildInputs = [
@@ -71,15 +71,15 @@ buildPythonPackage {
     scipy
   ];
 
-  preConfigure =
-    ''
-      export TORCHVISION_INCLUDE="${libjpeg_turbo.dev}/include/"
-      export TORCHVISION_LIBRARY="${libjpeg_turbo}/lib/"
-    ''
-    + lib.optionalString cudaSupport ''
-      export TORCH_CUDA_ARCH_LIST="${lib.concatStringsSep ";" cudaCapabilities}"
-      export FORCE_CUDA=1
-    '';
+  env =
+    {
+      TORCHVISION_INCLUDE = "${libjpeg_turbo.dev}/include/";
+      TORCHVISION_LIBRARY = "${libjpeg_turbo}/lib/";
+    }
+    // lib.optionalAttrs cudaSupport {
+      TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" cudaCapabilities}";
+      FORCE_CUDA = 1;
+    };
 
   # tests download big datasets, models, require internet connection, etc.
   doCheck = false;
