From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsv: 0.3.8-alpha -> 0.4.4-alpha
Date: Sun, 23 Mar 2025 19:14:53 +0000
Message-ID: <392490.patch.8d27ef5bf686@nixpkgs.nixlore.dev>
In-Reply-To: <392490@nixpkgs.nixlore.dev>
References: <392490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392490/commits/8d27ef5bf68689b1a3dc285baff671b6e16e35ca
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update to latest tag (`0.4.4-alpha`), fixing build failure with GCC 14
- replace `with lib;` on `meta`
- replace `rec` with `finalAttrs`
---
 pkgs/by-name/zs/zsv/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/zs/zsv/package.nix b/pkgs/by-name/zs/zsv/package.nix
index 0413b032601c..b057b2d47c2a 100644
--- a/pkgs/by-name/zs/zsv/package.nix
+++ b/pkgs/by-name/zs/zsv/package.nix
@@ -6,15 +6,15 @@
   jq,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zsv";
-  version = "0.3.8-alpha";
+  version = "0.4.4-alpha";
 
   src = fetchFromGitHub {
     owner = "liquidaty";
     repo = "zsv";
-    rev = "v${version}";
-    hash = "sha256-+6oZvMlfLVTDLRlqOpgdZP2YxT6Zlt13wBMFlryBrXY=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-XZE7jMQaPP2B1OIlkHucNrtiJy8wMEVY9gcc5X4FyNI=";
   };
 
   nativeBuildInputs = [ perl ];
@@ -25,13 +25,13 @@ stdenv.mkDerivation rec {
     "--jq-prefix=${lib.getLib jq}"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "World's fastest (simd) CSV parser, with an extensible CLI";
     mainProgram = "zsv";
     homepage = "https://github.com/liquidaty/zsv";
-    changelog = "https://github.com/liquidaty/zsv/releases/tag/v${version}";
-    license = licenses.mit;
+    changelog = "https://github.com/liquidaty/zsv/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
     maintainers = [ ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
-}
+})
