From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_synfigstudio:_1.5.1_=E2=86=92_1.5.3?=
Date: Sun, 20 Oct 2024 12:13:02 +0000
Message-ID: <350009.patch.a7503e67f3d1@nixpkgs.nixlore.dev>
In-Reply-To: <350009@nixpkgs.nixlore.dev>
References: <350009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350009/commits/a7503e67f3d188f67f827790e14f540a67c4752e
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/synfigstudio/default.nix          | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/graphics/synfigstudio/default.nix b/pkgs/applications/graphics/synfigstudio/default.nix
index 128d10295e5f..79ad559a5f38 100644
--- a/pkgs/applications/graphics/synfigstudio/default.nix
+++ b/pkgs/applications/graphics/synfigstudio/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , pkg-config
 , autoreconfHook
 , wrapGAppsHook3
@@ -29,12 +28,12 @@
 }:
 
 let
-  version = "1.5.1";
+  version = "1.5.3";
   src = fetchFromGitHub {
     owner = "synfig";
     repo = "synfig";
     rev = "v${version}";
-    hash = "sha256-9vBYESaSgW/1FWH2uFBvPiYvxLlX0LLNnd4S7ACJcwI=";
+    hash = "sha256-D+FUEyzJ74l0USq3V9HIRAfgyJfRP372aEKDqF8+hsQ=";
   };
 
   ETL = stdenv.mkDerivation {
@@ -56,17 +55,6 @@ let
     pname = "synfig";
     inherit version src;
 
-    patches = [
-      # Pull upstream fix for autoconf-2.72 support:
-      #   https://github.com/synfig/synfig/pull/2930
-      (fetchpatch {
-        name = "autoconf-2.72.patch";
-        url = "https://github.com/synfig/synfig/commit/80a3386c701049f597cf3642bb924d2ff832ae05.patch";
-        stripLen = 1;
-        hash = "sha256-7gX8tJCR81gw8ZDyNYa8UaeZFNOx4o1Lnq0cAcaKb2I=";
-      })
-    ];
-
     sourceRoot = "${src.name}/synfig-core";
 
     configureFlags = [
@@ -161,7 +149,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "2D animation program";
     homepage = "http://www.synfig.org";
-    license = licenses.gpl2Plus;
+    license = licenses.gpl3Plus;
     maintainers = [ ];
     platforms = platforms.linux ++ platforms.darwin;
   };
