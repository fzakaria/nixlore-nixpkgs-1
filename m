From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] changelog-d: Use justStaticExecutables
Date: Sun, 19 Nov 2023 20:49:49 +0000
Message-ID: <268578.patch.e7df89785f72@nixpkgs.nixlore.dev>
In-Reply-To: <268578@nixpkgs.nixlore.dev>
References: <268578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268578/commits/e7df89785f724c714e21754c7e1424bed8014414
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get the separate bin output to work.

(cherry picked from commit 9009c53c9719a509920824e480731431bb3b4622)
---
 pkgs/by-name/ch/changelog-d/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/changelog-d/package.nix b/pkgs/by-name/ch/changelog-d/package.nix
index 770673714475..f390596b5947 100644
--- a/pkgs/by-name/ch/changelog-d/package.nix
+++ b/pkgs/by-name/ch/changelog-d/package.nix
@@ -10,7 +10,7 @@
 let
   hsPkg = haskellPackages.changelog-d;
 
-  haskellModifications = x: x;
+  haskellModifications = haskell.lib.justStaticExecutables;
 
   mkDerivationOverrides = finalAttrs: oldAttrs: {
 
