From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] etlegacy: enable builds on darwin
Date: Mon, 01 Apr 2024 19:20:16 +0000
Message-ID: <300770.patch.7bb8b57cc3c8@nixpkgs.nixlore.dev>
In-Reply-To: <300770@nixpkgs.nixlore.dev>
References: <300770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300770/commits/7bb8b57cc3c89ca333a5561e7724ad58e73b718d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy-base/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/etlegacy-base/package.nix b/pkgs/by-name/et/etlegacy-base/package.nix
index 66715dd6aad4..9109d66e4423 100644
--- a/pkgs/by-name/et/etlegacy-base/package.nix
+++ b/pkgs/by-name/et/etlegacy-base/package.nix
@@ -20,6 +20,7 @@
 , SDL2
 , sqlite
 , zlib
+, libiconv
 }:
 let
   version = "2.82.0";
@@ -67,6 +68,8 @@ stdenv.mkDerivation {
     SDL2
     sqlite
     zlib
+  ] ++ lib.optionals stdenv.isDarwin [
+    libiconv
   ];
 
   preBuild = ''
@@ -110,6 +113,6 @@ stdenv.mkDerivation {
     '';
     mainProgram = "etl";
     maintainers = with lib.maintainers; [ ashleyghooper drupol ];
-    platforms = lib.platforms.linux;
+    platforms =  lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
