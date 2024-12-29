From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ghostty: remove references to sources correctly
Date: Sun, 29 Dec 2024 09:16:38 +0000
Message-ID: <369046.patch.f67d319ae07a@nixpkgs.nixlore.dev>
In-Reply-To: <369046@nixpkgs.nixlore.dev>
References: <369046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369046/commits/f67d319ae07a6c6de71582f2436efd624eb38a88
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line was previously in preFixup where the wrapper wasn't applied yet.
---
 pkgs/by-name/gh/ghostty/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index dc5e936d2e14..7242ba82c9da 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -158,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $vim $out/share/vim-plugins
 
 
-    remove-references-to -t ${finalAttrs.deps} $out/bin/ghostty
+    remove-references-to -t ${finalAttrs.deps} $out/bin/.ghostty-wrapped
   '';
 
   nativeInstallCheckInputs = [
