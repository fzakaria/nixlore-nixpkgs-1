From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] artisan: add updateScript
Date: Fri, 02 May 2025 13:54:11 +0000
Message-ID: <403636.patch.42190cb7a791@nixpkgs.nixlore.dev>
In-Reply-To: <403636@nixpkgs.nixlore.dev>
References: <403636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403636/commits/42190cb7a79177c04ec84d858d0e1e5f6c4e761e
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artisan/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
index 9a71936c00a3..d5c2b7225fce 100644
--- a/pkgs/by-name/ar/artisan/package.nix
+++ b/pkgs/by-name/ar/artisan/package.nix
@@ -2,6 +2,7 @@
   lib,
   appimageTools,
   fetchurl,
+  nix-update-script,
 }:
 let
   pname = "artisan";
@@ -24,6 +25,10 @@ appimageTools.wrapType2 {
     install -m 444 -D ${appimageContents}/artisan.png $out/share/applications/artisan.png
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=v([\\d.]+)" ];
+  };
+
   meta = {
     description = "visual scope for coffee roasters";
     homepage = "https://artisan-scope.org/";
