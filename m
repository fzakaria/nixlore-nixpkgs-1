From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arashi: switch to new forgejo upstream
Date: Fri, 11 Dec 2026 19:18:14 +0000
Message-ID: <600966.patch.7789873325f9@nixpkgs.nixlore.dev>
In-Reply-To: <600966@nixpkgs.nixlore.dev>
References: <600966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600966/commits/7789873325f9b9e027c4e4c2c7ad671ccde8ab84
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arashi/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/arashi/package.nix b/pkgs/by-name/ar/arashi/package.nix
index 6f77e28d7101..8376fee8b0ee 100644
--- a/pkgs/by-name/ar/arashi/package.nix
+++ b/pkgs/by-name/ar/arashi/package.nix
@@ -1,17 +1,18 @@
 {
   lib,
   stdenvNoCC,
-  fetchFromGitHub,
+  fetchFromForgejo,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arashi";
   version = "25.10";
 
-  src = fetchFromGitHub {
-    owner = "0hStormy";
+  src = fetchFromForgejo {
+    domain = "git.0stormy.xyz";
+    owner = "stormy";
     repo = "Arashi";
     tag = finalAttrs.version;
-    hash = "sha256-NdsHnN3yd8i4g90BrFr6m1HGYr3WrFvULLXyY1MhOA8=";
+    hash = "sha256-Og0kO018Fk+8uBx40FRZF9B1lnAATPTKmT7A3r36GAA=";
   };
 
   installPhase = ''
