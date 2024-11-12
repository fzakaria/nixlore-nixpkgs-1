From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] use finalAttrs
Date: Tue, 12 Nov 2024 09:11:05 +0000
Message-ID: <355379.patch.8ad93f39fcbc@nixpkgs.nixlore.dev>
In-Reply-To: <355379@nixpkgs.nixlore.dev>
References: <355379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355379/commits/8ad93f39fcbc9f296a2543d02d86b8e2d83c41f3
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunarml/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lu/lunarml/package.nix b/pkgs/by-name/lu/lunarml/package.nix
index 406589e05f44..f8ea875361a3 100644
--- a/pkgs/by-name/lu/lunarml/package.nix
+++ b/pkgs/by-name/lu/lunarml/package.nix
@@ -5,18 +5,15 @@
 , lua5_3
 }:
 
-let
+stdenvNoCC.mkDerivation (finalAttrs: {
   version = "0.2.0";
-in
-stdenvNoCC.mkDerivation {
-  inherit version;
 
   pname = "lunarml";
 
   src = fetchFromGitHub {
     owner = "minoki";
     repo = "LunarML";
-    rev = "refs/tags/v${version}";
+    rev = "refs/tags/v${finalAttrs.version}";
     hash = "sha256-w0DWvFegAdpJTab60cDLA+tketmMYeKApx1rCNr27i4=";
   };
 
@@ -55,4 +52,4 @@ stdenvNoCC.mkDerivation {
     maintainers = with lib.maintainers; [ toastal ratsclub ];
     platforms = mlton.meta.platforms;
   };
-}
+})
