From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] guile_1_8_8: use fetchFromSavannah
Date: Fri, 04 Oct 2024 22:47:15 +0000
Message-ID: <346539.patch.4d3dc9629e6b@nixpkgs.nixlore.dev>
In-Reply-To: <346539@nixpkgs.nixlore.dev>
References: <346539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346539/commits/4d3dc9629e6b67e26693a81c8f48bf586b6ea08e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile_1_8_8/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gu/guile_1_8_8/package.nix b/pkgs/by-name/gu/guile_1_8_8/package.nix
index 11e57c93fa07..b02e71da50eb 100644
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
