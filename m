From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openvino: return to default stdenv, upgrade to tbb_2022_0
Date: Mon, 09 Dec 2024 17:03:55 +0000
Message-ID: <363643.patch.09b61573f1d5@nixpkgs.nixlore.dev>
In-Reply-To: <363643@nixpkgs.nixlore.dev>
References: <363643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363643/commits/09b61573f1d5e96532a7acd9fbd85b27c2f77654
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 7641287ebfff..dcbf5f65af0d 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -1,5 +1,5 @@
 { lib
-, gcc12Stdenv
+, stdenv
 , fetchFromGitHub
 , fetchurl
 , cudaSupport ? opencv.cudaSupport or false
@@ -27,7 +27,7 @@
 , protobuf
 , pugixml
 , snappy
-, tbb_2021_5
+, tbb_2022_0
 , cudaPackages
 }:
 
@@ -36,8 +36,6 @@ let
     cmakeBool
   ;
 
-  stdenv = gcc12Stdenv;
-
   # prevent scons from leaking in the default python version
   scons' = scons.override { inherit python3Packages; };
 
@@ -153,7 +151,7 @@ stdenv.mkDerivation rec {
     opencv.cxxdev
     pugixml
     snappy
-    tbb_2021_5
+    tbb_2022_0
   ] ++ lib.optionals cudaSupport [
     cudaPackages.cuda_cudart
   ];
