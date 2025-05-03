From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultrastardx: remove no longer used pcre dependency
Date: Sat, 03 May 2025 16:15:34 +0000
Message-ID: <403953.patch.1db6b4269aa0@nixpkgs.nixlore.dev>
In-Reply-To: <403953@nixpkgs.nixlore.dev>
References: <403953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403953/commits/1db6b4269aa05e7f383633237d51a378c7acdfa8
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcre has been removed upstream in commit e512768dae87f4abd3d67dd4dfba3fb24e90575d in 2017. It builds fine without it and there's no mention of it during build output
---
 pkgs/by-name/ul/ultrastardx/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
index 5e903092fc25..d16855befab9 100644
--- a/pkgs/by-name/ul/ultrastardx/package.nix
+++ b/pkgs/by-name/ul/ultrastardx/package.nix
@@ -6,7 +6,6 @@
   pkg-config,
   lua,
   fpc,
-  pcre,
   portaudio,
   freetype,
   libpng,
@@ -26,7 +25,6 @@
 
 let
   sharedLibs = [
-    pcre
     portaudio
     freetype
     SDL2
@@ -65,11 +63,6 @@ stdenv.mkDerivation rec {
     libpng
   ] ++ sharedLibs;
 
-  postPatch = ''
-    substituteInPlace src/config.inc.in \
-      --subst-var-by libpcre_LIBNAME libpcre.so.1
-  '';
-
   preBuild =
     let
       items = lib.concatMapStringsSep " " (x: "-rpath ${lib.getLib x}/lib") sharedLibs;
