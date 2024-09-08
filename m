From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] guile_1_8_8: use fetchFromSavannah
Date: Sun, 08 Sep 2024 22:57:15 +0000
Message-ID: <340618.patch.7a1feafccf9d@nixpkgs.nixlore.dev>
In-Reply-To: <340618@nixpkgs.nixlore.dev>
References: <340618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340618/commits/7a1feafccf9d3167f3a0aa34ead00844321277b7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile_1_8_8/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gu/guile_1_8_8/package.nix b/pkgs/by-name/gu/guile_1_8_8/package.nix
index b10a2e4aebc8..86787e6319ed 100644
--- a/pkgs/by-name/gu/guile_1_8_8/package.nix
+++ b/pkgs/by-name/gu/guile_1_8_8/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPackages,
-  fetchurl,
+  fetchFromSavannah,
   gawk,
   gmp,
   libtool,
@@ -16,9 +16,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "guile";
   version = "1.8.8";
 
-  src = fetchurl {
-    url = "mirror://gnu/guile/guile-${finalAttrs.version}.tar.gz";
-    sha256 = "0l200a0v7h8bh0cwz6v7hc13ds39cgqsmfrks55b1rbj5vniyiy3";
+  src = fetchFromSavannah {
+    repo = "guile";
+    rev = "release_${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
+    hash = "sha256-6VE9hcufUwfy5urLDJphjBGbVIFQx/ZP93pYvv254fU=";
   };
 
   patches = [
