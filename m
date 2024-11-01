From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tabby: darwin sdk refactor
Date: Fri, 01 Nov 2024 15:57:39 +0000
Message-ID: <352908.patch.089b42ea867f@nixpkgs.nixlore.dev>
In-Reply-To: <352908@nixpkgs.nixlore.dev>
References: <352908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352908/commits/089b42ea867f297e61db29ef7ed56652745b2d99
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use macos 15 since upstream CI is tied to macos-latest github action
runner.
---
 pkgs/by-name/ta/tabby/package.nix | 24 ++++++------------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
index 03179482b4d8..273387813e11 100644
--- a/pkgs/by-name/ta/tabby/package.nix
+++ b/pkgs/by-name/ta/tabby/package.nix
@@ -13,17 +13,15 @@
 
   llama-cpp,
 
+  apple-sdk_15,
   autoAddDriverRunpath,
-  cudaSupport ? config.cudaSupport,
+  versionCheckHook,
 
+  cudaSupport ? config.cudaSupport,
   rocmSupport ? config.rocmSupport,
-
-  darwin,
   metalSupport ? stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64,
-
   # one of [ null "cpu" "rocm" "cuda" "metal" ];
   acceleration ? null,
-  versionCheckHook,
 }:
 
 let
@@ -106,19 +104,9 @@ let
   # TODO(ghthor): some of this can be removed
   darwinBuildInputs =
     [ llamaccpPackage ]
-    ++ optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        Foundation
-        Accelerate
-        CoreVideo
-        CoreGraphics
-      ]
-      ++ optionals enableMetal [
-        Metal
-        MetalKit
-      ]
-    );
+    ++ optionals stdenv.hostPlatform.isDarwin ([
+      apple-sdk_15
+    ]);
 
   cudaBuildInputs = [ llamaccpPackage ];
   rocmBuildInputs = [ llamaccpPackage ];
