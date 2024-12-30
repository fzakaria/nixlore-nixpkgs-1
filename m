From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostty: remove references to sources correctly
Date: Mon, 30 Dec 2024 02:25:26 +0000
Message-ID: <369282.patch.d28175ac1399@nixpkgs.nixlore.dev>
In-Reply-To: <369282@nixpkgs.nixlore.dev>
References: <369282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369282/commits/d28175ac1399c8c7df95b5bfec9da10e0d92d130
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line was previously in preFixup where the wrapper wasn't applied yet.
---
 pkgs/by-name/gh/ghostty/linux.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghostty/linux.nix b/pkgs/by-name/gh/ghostty/linux.nix
index 662e2932d0e6..ce2d6010f2b0 100644
--- a/pkgs/by-name/gh/ghostty/linux.nix
+++ b/pkgs/by-name/gh/ghostty/linux.nix
@@ -157,8 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
     rmdir $out/share/vim
     ln -s $vim $out/share/vim-plugins
 
-
-    remove-references-to -t ${finalAttrs.deps} $out/bin/ghostty
+    remove-references-to -t ${finalAttrs.deps} $out/bin/.ghostty-wrapped
   '';
 
   nativeInstallCheckInputs = [
