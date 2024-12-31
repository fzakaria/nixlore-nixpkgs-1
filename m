From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ghostty: use binary wrapper on darwin
Date: Tue, 31 Dec 2024 00:47:13 +0000
Message-ID: <369529.patch.c489bb11c8c5@nixpkgs.nixlore.dev>
In-Reply-To: <369529@nixpkgs.nixlore.dev>
References: <369529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369529/commits/c489bb11c8c51801bb2bc673a07c8f033e37fe86
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't require any of the features exclusive to script-based wrappers
---
 pkgs/by-name/gh/ghostty/darwin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghostty/darwin.nix b/pkgs/by-name/gh/ghostty/darwin.nix
index d0007e0f0658..72c901ccaafa 100644
--- a/pkgs/by-name/gh/ghostty/darwin.nix
+++ b/pkgs/by-name/gh/ghostty/darwin.nix
@@ -3,7 +3,7 @@
   stdenvNoCC,
   fetchurl,
   _7zz,
-  makeWrapper,
+  makeBinaryWrapper,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     _7zz
-    makeWrapper
+    makeBinaryWrapper
   ];
 
   sourceRoot = ".";
