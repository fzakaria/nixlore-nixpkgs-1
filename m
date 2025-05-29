From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] koboldcpp: 1.86.2 -> 1.92
Date: Thu, 29 May 2025 15:03:03 +0000
Message-ID: <412105.patch.69b0298f0735@nixpkgs.nixlore.dev>
In-Reply-To: <412105@nixpkgs.nixlore.dev>
References: <412105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412105/commits/69b0298f0735e0218945d2f8c9f3715ea92d4fe4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/LostRuins/koboldcpp/releases/tag/v1.92
Diff: https://github.com/LostRuins/koboldcpp/compare/v1.86.2...v1.92
(cherry picked from commit a547e041f6b367b6f129b2a4749a9750434468e8)
---
 pkgs/by-name/ko/koboldcpp/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 7b8acf13820a..c794db976700 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -25,6 +25,7 @@
 
   vulkanSupport ? (!stdenv.hostPlatform.isDarwin),
   vulkan-loader,
+  shaderc,
   metalSupport ? stdenv.hostPlatform.isDarwin,
   nix-update-script,
 }:
@@ -40,13 +41,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
-  version = "1.86.2";
+  version = "1.92";
 
   src = fetchFromGitHub {
     owner = "LostRuins";
     repo = "koboldcpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zB/X4tfygpf3ZrQ9FtQCd3sxN11Ewlxz1+YCiw7iUZU=";
+    hash = "sha256-tVY8j3RlRiZ3UK5YTzyhV77nk97jRF8frtjq4Ws84WU=";
   };
 
   enableParallelBuilding = true;
@@ -72,7 +73,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       clblast
       ocl-icd
     ]
-    ++ lib.optionals vulkanSupport [ vulkan-loader ];
+    ++ lib.optionals vulkanSupport [
+      vulkan-loader
+      shaderc
+    ];
 
   pythonPath = finalAttrs.pythonInputs;
 
