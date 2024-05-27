From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] clang: Remove uneeded `self`
Date: Mon, 27 May 2024 19:30:51 +0000
Message-ID: <315170.patch.e8f0e65bf0ee@nixpkgs.nixlore.dev>
In-Reply-To: <315170@nixpkgs.nixlore.dev>
References: <315170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315170/commits/e8f0e65bf0eec4e66be82cd9c16f025f1666b253
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`finalAttrs` is good enough.
---
 pkgs/development/compilers/llvm/common/clang/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 58af0340a139..edbc3bfae4fa 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -30,7 +30,7 @@ let
       cp -r ${monorepoSrc}/clang-tools-extra "$out"
     '' else src;
 
-  self = stdenv.mkDerivation (finalAttrs: rec {
+in stdenv.mkDerivation (finalAttrs: rec {
     inherit pname version patches;
 
     src = src';
@@ -201,5 +201,4 @@ let
       # 12, but appears to occur only for cross compiles.
       NIX_CFLAGS_COMPILE = "-Wno-maybe-uninitialized";
     };
-  }));
-in self
+  }))
