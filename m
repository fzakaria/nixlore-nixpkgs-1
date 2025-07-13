From: "Tau" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cubiomes-viewer: small refactor to conform with nixpkgs recommendations
Date: Sun, 13 Jul 2025 06:47:58 +0000
Message-ID: <424754.patch.abb9ac873cf6@nixpkgs.nixlore.dev>
In-Reply-To: <424754@nixpkgs.nixlore.dev>
References: <424754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424754/commits/abb9ac873cf67ee1904a719853c1f9f7ad422392
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use `finalAttrs:` pattern instead of `rec`
- remove `with lib;`
- use `tag` instead of `rev`
---
 pkgs/by-name/cu/cubiomes-viewer/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cu/cubiomes-viewer/package.nix b/pkgs/by-name/cu/cubiomes-viewer/package.nix
index fad763af0574..a385a51c8030 100644
--- a/pkgs/by-name/cu/cubiomes-viewer/package.nix
+++ b/pkgs/by-name/cu/cubiomes-viewer/package.nix
@@ -4,15 +4,14 @@
   fetchFromGitHub,
   qt5,
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cubiomes-viewer";
   version = "4.1.2";
 
   src = fetchFromGitHub {
     owner = "Cubitect";
-    repo = pname;
-    rev = version;
+    repo = "cubiomes-viewer";
+    tag = finalAttrs.version;
     hash = "sha256-izDKS08LNT2rV5rIxlWRHevJAKEbAVzekjfZy0Oen1I=";
     fetchSubmodules = true;
   };
@@ -51,7 +50,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/Cubitect/cubiomes-viewer";
     description = "Graphical Minecraft seed finder and map viewer";
@@ -60,8 +59,8 @@ stdenv.mkDerivation rec {
       Cubiomes Viewer provides a graphical interface for the efficient and flexible seed-finding
       utilities provided by cubiomes and a map viewer for the Minecraft biomes and structure generation.
     '';
-    platforms = platforms.all;
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ hqurve ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ hqurve ];
   };
-}
+})
