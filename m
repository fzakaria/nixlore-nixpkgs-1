From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ghostty: modernize + cleanup darwin expression
Date: Tue, 31 Dec 2024 00:47:16 +0000
Message-ID: <369529.patch.c8e668b7d42d@nixpkgs.nixlore.dev>
In-Reply-To: <369529@nixpkgs.nixlore.dev>
References: <369529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369529/commits/c8e668b7d42df9c311bf25c7e6e83690de17b78f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `sha256` -> hash
- Don't unnecessarily override installPhase
---
 pkgs/by-name/gh/ghostty/darwin.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gh/ghostty/darwin.nix b/pkgs/by-name/gh/ghostty/darwin.nix
index 868b514cd47a..a2c2dcd96b20 100644
--- a/pkgs/by-name/gh/ghostty/darwin.nix
+++ b/pkgs/by-name/gh/ghostty/darwin.nix
@@ -1,31 +1,28 @@
 {
   lib,
   stdenvNoCC,
-  fetchurl,
   _7zz,
+  fetchurl,
   makeBinaryWrapper,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchurl {
     url = "https://release.files.ghostty.org/${finalAttrs.version}/Ghostty.dmg";
-    sha256 = "sha256-CR96Kz9BYKFtfVKygiEku51XFJk4FfYqfXACeYQ3JlI=";
+    hash = "sha256-CR96Kz9BYKFtfVKygiEku51XFJk4FfYqfXACeYQ3JlI=";
   };
 
+  sourceRoot = ".";
+
   nativeBuildInputs = [
     _7zz
     makeBinaryWrapper
   ];
 
-  sourceRoot = ".";
-  installPhase = ''
-    runHook preInstall
-
+  postInstall = ''
     mkdir -p $out/Applications
     mv Ghostty.app $out/Applications/
     makeWrapper $out/Applications/Ghostty.app/Contents/MacOS/ghostty $out/bin/ghostty
-
-    runHook postInstall
   '';
 
   # For use in our shared postFixup
