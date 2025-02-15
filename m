From: =?utf-8?q?Andr=C3=A9_Schr=C3=B6der?= <andre.schroeder@andresco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clang-tools: add meta.mainProgram
Date: Sat, 15 Feb 2025 14:44:10 +0000
Message-ID: <382325.patch.ecb9d7424670@nixpkgs.nixlore.dev>
In-Reply-To: <382325@nixpkgs.nixlore.dev>
References: <382325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382325/commits/ecb9d74246709e3f9400f8d27a442081d7c5163e
X-GitHub-Login: schra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to be able to write `lib.getExe pkgs.clang-tools`
---
 pkgs/development/compilers/llvm/common/clang-tools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
index 7ecf0c5c431d..b90b7063ba6a 100644
--- a/pkgs/development/compilers/llvm/common/clang-tools/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation {
   meta = llvm_meta // {
     description = "Standalone command line tools for C++ development";
     maintainers = with lib.maintainers; [ patryk27 ];
+    mainProgram = "clangd";
   };
 }
