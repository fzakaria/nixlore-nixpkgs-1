From: "tilpner" <git@tilpner.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vivictpp: 1.0.0 -> 1.1.0
Date: Wed, 25 Sep 2024 20:44:20 +0000
Message-ID: <344523.patch.58494bfe4617@nixpkgs.nixlore.dev>
In-Reply-To: <344523@nixpkgs.nixlore.dev>
References: <344523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344523/commits/58494bfe4617939610d76a59e49943cb0a5c5e95
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vivictpp/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vi/vivictpp/package.nix b/pkgs/by-name/vi/vivictpp/package.nix
index 114718177afe..5dd777995ba2 100644
--- a/pkgs/by-name/vi/vivictpp/package.nix
+++ b/pkgs/by-name/vi/vivictpp/package.nix
@@ -4,10 +4,11 @@
 , SDL2, SDL2_ttf
 , freetype, harfbuzz
 , ffmpeg
-, cacert }:
+, cacert
+, zlib }:
 
 let
-  version = "1.0.0";
+  version = "1.1.0";
   withSubprojects = stdenv.mkDerivation {
     name = "sources-with-subprojects";
 
@@ -15,7 +16,7 @@ let
       owner = "vivictorg";
       repo = "vivictpp";
       rev = "v${version}";
-      hash = "sha256-dCtMjemEjXe63ELAfQhzJl3GecqWLcjL2y5Htn6hYgU=";
+      hash = "sha256-ScuCOmcK714YXEHncizwj6EWdiNIJA1xRMn5gfmg4K4=";
     };
 
     nativeBuildInputs = [
@@ -33,9 +34,9 @@ let
     '';
 
     outputHashMode = "recursive";
-    outputHash = "sha256-a7NBQJt5T+KwP8Djc8TQiVLNZF8UcXlXrv2G/dZ54aM=";
+    outputHash = "sha256-/6nuTKjQEXfJlHkTkeX/A4PeGb8SOk6Q801gjx1SB6M=";
   };
-in stdenv.mkDerivation rec {
+in stdenv.mkDerivation {
   pname = "vivictpp";
   inherit version;
 
@@ -57,6 +58,7 @@ in stdenv.mkDerivation rec {
     freetype
     harfbuzz
     ffmpeg
+    zlib
   ];
 
   preConfigure = ''
