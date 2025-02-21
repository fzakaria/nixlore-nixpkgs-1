From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] opencl-headers: add opencl-clhpp to passthru.tests
Date: Fri, 21 Feb 2025 21:59:27 +0000
Message-ID: <384056.patch.30953f5ff276@nixpkgs.nixlore.dev>
In-Reply-To: <384056@nixpkgs.nixlore.dev>
References: <384056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384056/commits/30953f5ff2763bc4464ec4ea6010614489e9dd17
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencl-headers/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencl-headers/package.nix b/pkgs/by-name/op/opencl-headers/package.nix
index 7f7882b1a79c..b0bfde105a11 100644
--- a/pkgs/by-name/op/opencl-headers/package.nix
+++ b/pkgs/by-name/op/opencl-headers/package.nix
@@ -7,6 +7,7 @@
   ocl-icd,
   tesseract,
   testers,
+  opencl-clhpp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,7 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
 
   passthru.tests = {
-    inherit ocl-icd tesseract hashcat;
+    inherit
+      ocl-icd
+      tesseract
+      hashcat
+      opencl-clhpp
+      ;
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
       moduleNames = [ "OpenCL-Headers" ];
