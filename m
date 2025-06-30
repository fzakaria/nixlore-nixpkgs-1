From: "Cameron Smith" <cameron.ray.smith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] star: add aarch64 support and fix compilation issues
Date: Mon, 30 Jun 2025 05:00:07 +0000
Message-ID: <421164.patch.36662db6cc40@nixpkgs.nixlore.dev>
In-Reply-To: <421164@nixpkgs.nixlore.dev>
References: <421164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421164/commits/36662db6cc4044395d7830733ff28bebcf23bee4
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - Add support for aarch64-linux and aarch64-darwin platforms
  - Disable AVX2 SIMD flags that are incompatible with ARM64
  - Use C++14 standard to avoid register keyword deprecation
  - Add SHM_NORESERVE=0 define for aarch64 platforms
  - Add OpenMP support for Darwin builds
---
 pkgs/by-name/st/star/package.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/star/package.nix b/pkgs/by-name/st/star/package.nix
index 0bd0790ddd23..5910b7b2824d 100644
--- a/pkgs/by-name/st/star/package.nix
+++ b/pkgs/by-name/st/star/package.nix
@@ -4,8 +4,10 @@
   fetchFromGitHub,
   xxd,
   zlib,
+  llvmPackages,
+  star,
+  testers,
 }:
-
 stdenv.mkDerivation rec {
   pname = "star";
   version = "2.7.11b";
@@ -21,7 +23,15 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ xxd ];
 
-  buildInputs = [ zlib ];
+  buildInputs = [ zlib ] ++ lib.optionals stdenv.isDarwin [ llvmPackages.openmp ];
+
+  makeFlags = [
+    "CXXFLAGS_SIMD="
+  ];
+
+  preBuild = ''
+    export CXXFLAGS="-std=c++14${lib.optionalString stdenv.isDarwin " -DSHM_NORESERVE=0"}"
+  '';
 
   buildFlags = [
     "STAR"
@@ -36,6 +46,12 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = star;
+    command = "STAR --version || true";
+    version = "${version}";
+  };
+
   meta = with lib; {
     description = "Spliced Transcripts Alignment to a Reference";
     homepage = "https://github.com/alexdobin/STAR";
@@ -43,6 +59,8 @@ stdenv.mkDerivation rec {
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
+      "aarch64-linux"
+      "aarch64-darwin"
     ];
     maintainers = [ maintainers.arcadio ];
   };
