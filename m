From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/71] waifu2x-converter-cpp: CUDA fixups
Date: Tue, 23 Apr 2024 03:55:01 +0000
Message-ID: <306172.patch.4ae3fecf471c@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/4ae3fecf471c005ee6bac221b044eb90a32f1cd6
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`opencv.cxxdev` provides all necessary CUDA utilities for this package.
---
 pkgs/tools/graphics/waifu2x-converter-cpp/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix b/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
index dd2c15c8fda4..ce9821ea3038 100644
--- a/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
+++ b/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
@@ -1,7 +1,4 @@
-{ cmake, fetchFromGitHub, makeWrapper, opencv4, lib, stdenv, ocl-icd, opencl-headers, OpenCL
-, config
-, cudaSupport ? config.cudaSupport, cudatoolkit ? null
-}:
+{ cmake, fetchFromGitHub, makeWrapper, opencv4, lib, stdenv, ocl-icd, opencl-headers, OpenCL }:
 
 stdenv.mkDerivation rec {
   pname = "waifu2x-converter-cpp";
@@ -20,9 +17,8 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    opencv4
-  ] ++ lib.optional cudaSupport cudatoolkit
-    ++ lib.optional stdenv.isDarwin OpenCL
+    (lib.getOutput "cxxdev" opencv4)
+  ] ++ lib.optional stdenv.isDarwin OpenCL
     ++ lib.optionals stdenv.isLinux [ ocl-icd opencl-headers ];
 
   nativeBuildInputs = [ cmake makeWrapper ];
