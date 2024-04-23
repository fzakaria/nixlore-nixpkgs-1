From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/71] frei0r: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:39 +0000
Message-ID: <306172.patch.4156506db9d4@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/4156506db9d4668349d5999bc798905322a32bac
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/frei0r/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/frei0r/default.nix b/pkgs/development/libraries/frei0r/default.nix
index d05d8ddd5f4a..37f240c24e21 100644
--- a/pkgs/development/libraries/frei0r/default.nix
+++ b/pkgs/development/libraries/frei0r/default.nix
@@ -1,5 +1,4 @@
 { lib
-, config
 , stdenv
 , fetchFromGitHub
 , cairo
@@ -7,14 +6,14 @@
 , opencv
 , pcre
 , pkg-config
-, cudaSupport ? config.cudaSupport
-, cudaPackages
 }:
 
 stdenv.mkDerivation rec {
   pname = "frei0r-plugins";
   version = "2.3.3";
 
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "dyne";
     repo = "frei0r";
@@ -25,11 +24,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config ];
   buildInputs = [
     cairo
-    opencv
+    (lib.getOutput "cxxdev" opencv)
     pcre
-  ] ++ lib.optionals cudaSupport [
-    cudaPackages.cuda_cudart
-    cudaPackages.cuda_nvcc
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
