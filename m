From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alda: 2.2.3 -> 2.3.1
Date: Sat, 21 Dec 2024 06:01:00 +0000
Message-ID: <367017.patch.2c5071d886eb@nixpkgs.nixlore.dev>
In-Reply-To: <367017@nixpkgs.nixlore.dev>
References: <367017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367017/commits/2c5071d886ebed7dd6302698a83d8b31f33815ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f2c121124ba78064edb4f8bdf01ebad48c6f498)
---
 pkgs/by-name/al/alda/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/al/alda/package.nix b/pkgs/by-name/al/alda/package.nix
index ca93785ef612..9dd53d82834a 100644
--- a/pkgs/by-name/al/alda/package.nix
+++ b/pkgs/by-name/al/alda/package.nix
@@ -6,18 +6,18 @@
   jre,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "alda";
-  version = "2.2.3";
+  version = "2.3.1";
 
   src_alda = fetchurl {
-    url = "https://alda-releases.nyc3.digitaloceanspaces.com/${version}/client/linux-amd64/alda";
-    hash = "sha256-cyOAXQ3ITIgy4QusjdYBNmNIzB6BzfbQEypvJbkbvWo=";
+    url = "https://alda-releases.nyc3.digitaloceanspaces.com/${finalAttrs.version}/client/linux-amd64/alda";
+    hash = "sha256-m4d3cLgqWmGMw0SM4J+7nvV/ytSoB7obMDiJCh3yboQ=";
   };
 
   src_player = fetchurl {
-    url = "https://alda-releases.nyc3.digitaloceanspaces.com/${version}/player/non-windows/alda-player";
-    hash = "sha256-HsX0mNWrusL2FaK2oK8xhmr/ai+3ZiMmrJk7oS3b93g=";
+    url = "https://alda-releases.nyc3.digitaloceanspaces.com/${finalAttrs.version}/player/non-windows/alda-player";
+    hash = "sha256-XwgOidQjnMClXPIS1JPzsVJ6c7vXwBHBAfUPX3WL8uU=";
   };
 
   dontUnpack = true;
@@ -29,18 +29,18 @@ stdenv.mkDerivation rec {
       binPath = lib.makeBinPath [ jre ];
     in
     ''
-      install -D $src_alda $out/bin/alda
-      install -D $src_player $out/bin/alda-player
+      install -D ${finalAttrs.src_alda} $out/bin/alda
+      install -D ${finalAttrs.src_player} $out/bin/alda-player
 
       wrapProgram $out/bin/alda --prefix PATH : $out/bin:${binPath}
       wrapProgram $out/bin/alda-player --prefix PATH : $out/bin:${binPath}
     '';
 
-  meta = with lib; {
+  meta = {
     description = "Music programming language for musicians";
     homepage = "https://alda.io";
-    license = licenses.epl10;
-    maintainers = [ maintainers.ericdallo ];
+    license = lib.licenses.epl10;
+    maintainers = [ lib.maintainers.ericdallo ];
     platforms = jre.meta.platforms;
   };
-}
+})
