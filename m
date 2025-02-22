From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vegur: fix URLs
Date: Sat, 22 Feb 2025 06:52:24 +0000
Message-ID: <384162.patch.1a6396711a26@nixpkgs.nixlore.dev>
In-Reply-To: <384162@nixpkgs.nixlore.dev>
References: <384162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384162/commits/1a6396711a260ac0b0b03757daf4b98a7ce6512f
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source URL for the vegur font has changed since 0.701 was released.
The derivation is available in the cache but without access to the
cache, the build will fail.

Additionally, the homepage URL has changed.
---
 pkgs/by-name/ve/vegur/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vegur/package.nix b/pkgs/by-name/ve/vegur/package.nix
index 316a7c4ee01c..16d2ce61d537 100644
--- a/pkgs/by-name/ve/vegur/package.nix
+++ b/pkgs/by-name/ve/vegur/package.nix
@@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation {
   version = "${majorVersion}.${minorVersion}";
 
   src = fetchzip {
-    url = "https://dotcolon.net/download/fonts/vegur_${majorVersion}${minorVersion}.zip";
+    url = "https://dotcolon.net/files/fonts/vegur_${majorVersion}${minorVersion}.zip";
     hash = "sha256-sGb3mEb3g15ZiVCxEfAanly8zMUopLOOjw8W4qbXLPA=";
     stripRoot = false;
   };
@@ -27,10 +27,10 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = with lib; {
-    homepage = "http://dotcolon.net/font/vegur/";
+    homepage = "http://dotcolon.net/fonts/vegur/";
     description = "Humanist sans serif font";
     platforms = platforms.all;
     maintainers = with maintainers; [ minijackson ];
     license = licenses.cc0;
   };
-}
+})
