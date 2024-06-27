From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openblas: update patch comments and add extra patch
Date: Thu, 27 Jun 2024 12:57:12 +0000
Message-ID: <322906.patch.d083aa788eb7@nixpkgs.nixlore.dev>
In-Reply-To: <322906@nixpkgs.nixlore.dev>
References: <322906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322906/commits/d083aa788eb7c24c121ce2a2f9ca58350eaa7235
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch has also been added in the Debian package (https://salsa.debian.org/science-team/openblas/-/commit/feb9339fdb995b6a6b4cf4affa002fc11b9bd6c1#8183018d97c56be2677673c09b7e30ea02bb9c9b)
---
 .../libraries/science/math/openblas/default.nix        | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 7fbfbdb3cb79..1ce8650c89ea 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -167,11 +167,21 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # fix position of endif - gemm3m tests should not be run in cross-compiles
+    # To remove in the next release of openblas > 0.3.27
     (fetchpatch {
       name = "no-gemm3m-tests-static.patch";
       url = "https://github.com/OpenMathLib/OpenBLAS/commit/48e017de095018c60d83355804a3075658b4970c.patch";
       hash = "sha256-Wa6EE0M1H0efVn26pOKpi0dFGLuPuzmvAzpBLrAYe5k=";
     })
+    # Fix FTBFS on big-endian 64-bit architectures (A long* pointer was incorrectly cast as an int*).
+    # To remove in the next release of openblas > 0.3.27
+    (fetchpatch {
+      name = "testsuite-64bit-big-endian.patch";
+      url = "https://github.com/OpenMathLib/OpenBLAS/commit/b1d722fc0cf563298de8c5ae66fc04a1901d4bf1.patch";
+      hash = "sha256-dMV/P0VkQjh6dcp6foJT0pBwtdJU+rgEBw71EwtpjeE=";
+    })
+
   ];
 
   postPatch = ''
