From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_tegola:_0.20.0_=E2=86=92_0.21.0?=
Date: Mon, 23 Dec 2024 21:27:41 +0000
Message-ID: <367745.patch.1680fa9aef29@nixpkgs.nixlore.dev>
In-Reply-To: <367745@nixpkgs.nixlore.dev>
References: <367745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367745/commits/1680fa9aef299f44597799dda410556ae1b3d7eb
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tegola/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/te/tegola/package.nix b/pkgs/by-name/te/tegola/package.nix
index 6d36b39d29c8..5ec1f983e343 100644
--- a/pkgs/by-name/te/tegola/package.nix
+++ b/pkgs/by-name/te/tegola/package.nix
@@ -5,13 +5,13 @@
   fetchFromGitHub,
 }:
 let
-  version = "0.20.0";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "go-spatial";
     repo = "tegola";
-    rev = "v${version}";
-    hash = "sha256-Jlpw3JaU5+DO7Z5qruEMoLRf95cPGd9Z+MeDGSgbMjc=";
+    tag = "v${version}";
+    hash = "sha256-EXCh+5t2+7j/huIKUWOqG7u+Lo4eziyvPkDGpw3xaO8=";
   };
 
   frontend = buildNpmPackage {
@@ -47,11 +47,11 @@ buildGoModule {
     go generate ./server
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.tegola.io/";
     description = "Mapbox Vector Tile server";
     mainProgram = "tegola";
-    maintainers = with maintainers; teams.geospatial.members ++ [ ingenieroariel ];
-    license = licenses.mit;
+    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ ingenieroariel ]);
+    license = lib.licenses.mit;
   };
 }
