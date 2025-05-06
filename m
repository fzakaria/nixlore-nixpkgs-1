From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freewheeling: fix build
Date: Tue, 06 May 2025 11:59:04 +0000
Message-ID: <404620.patch.296779eaedc8@nixpkgs.nixlore.dev>
In-Reply-To: <404620@nixpkgs.nixlore.dev>
References: <404620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404620/commits/296779eaedc86a5bcdc2111f756d434599673706
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freewheeling/package.nix | 30 ++++++------------------
 1 file changed, 7 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/fr/freewheeling/package.nix b/pkgs/by-name/fr/freewheeling/package.nix
index 05a7189d9004..7d5c1f84ffa2 100644
--- a/pkgs/by-name/fr/freewheeling/package.nix
+++ b/pkgs/by-name/fr/freewheeling/package.nix
@@ -3,8 +3,6 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  autoreconfHook,
-  gnutls,
   freetype,
   fluidsynth,
   SDL,
@@ -18,11 +16,9 @@
   libSM,
   libsndfile,
   libogg,
-  libtool,
+  libX11,
+  nettle,
 }:
-let
-  makeSDLFlags = map (p: "-I${lib.getDev p}/include/SDL");
-in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freewheeling";
@@ -35,11 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xEZBE/7nUvK2hruqP6QQzlsIDmuniPZg7JEJkCEvzvU=";
   };
 
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    libtool
-  ];
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
     freetype
     fluidsynth
@@ -54,20 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
     libsndfile
     libogg
     libSM
-    (gnutls.overrideAttrs (oldAttrs: {
-      configureFlags = oldAttrs.configureFlags ++ [ "--enable-openssl-compatibility" ];
-    }))
+    libX11
+    nettle
   ];
-  env.NIX_CFLAGS_COMPILE = toString (
-    makeSDLFlags [
-      SDL
-      SDL_ttf
-      SDL_gfx
-    ]
-    ++ [ "-I${libxml2.dev}/include/libxml2" ]
-  );
 
-  hardeningDisable = [ "format" ];
+  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev libxml2}/include/libxml2";
 
   meta = {
     description = "Live looping instrument with JACK and MIDI support";
