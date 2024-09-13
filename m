From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jimtcl: 0.82 -> 0.83
Date: Fri, 13 Sep 2024 12:27:44 +0000
Message-ID: <341577.patch.1ea7a1d16944@nixpkgs.nixlore.dev>
In-Reply-To: <341577@nixpkgs.nixlore.dev>
References: <341577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341577/commits/1ea7a1d169445ffb5d2b88342e84708978027802
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/msteveb/jimtcl/compare/0.82...0.83
---
 pkgs/by-name/ji/jimtcl/package.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ji/jimtcl/package.nix b/pkgs/by-name/ji/jimtcl/package.nix
index 13181a2c0e5c..ea488d1f3142 100644
--- a/pkgs/by-name/ji/jimtcl/package.nix
+++ b/pkgs/by-name/ji/jimtcl/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
 
   asciidoc,
   pkg-config,
@@ -10,8 +11,8 @@
 
   sqlite,
   readline,
-  SDL,
-  SDL_gfx,
+  SDL2,
+  SDL2_gfx,
   openssl,
 
   SDLSupport ? true,
@@ -19,15 +20,24 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jimtcl";
-  version = "0.82";
+  version = "0.83";
 
   src = fetchFromGitHub {
     owner = "msteveb";
     repo = "jimtcl";
     rev = finalAttrs.version;
-    sha256 = "sha256-CDjjrxpoTbLESAbCiCjQ8+E/oJP87gDv9SedQOzH3QY=";
+    sha256 = "sha256-O7hYQgI5P9jpX1Emb4NeDTtIlALXBeJI+RMca7638Ug=";
   };
 
+  # https://github.com/msteveb/jimtcl/issues/308
+  patches = [
+    (fetchpatch {
+      name = "jimtcl-readline-stdio.patch";
+      url = "https://github.com/msteveb/jimtcl/commit/35e0e1f9b1f018666e5170a35366c5fc3b97309c.patch";
+      hash = "sha256-EvhDoovEGcGjBsS/4g5bv/x7smdUZEL6L+KeHTfzY14=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     asciidoc
@@ -41,8 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
       openssl
     ]
     ++ (lib.optionals SDLSupport [
-      SDL
-      SDL_gfx
+      SDL2
+      SDL2_gfx
     ]);
 
   configureFlags = [
@@ -53,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-ext=sqlite3"
     "--with-ext=readline"
     "--with-ext=json"
-    "--enable-utf8"
     "--ipv6"
   ] ++ (lib.optional SDLSupport "--with-ext=sdl");
 
