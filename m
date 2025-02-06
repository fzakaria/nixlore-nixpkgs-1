From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papers: 47.0 -> 47.3
Date: Thu, 06 Feb 2025 05:52:43 +0000
Message-ID: <379765.patch.278f6f9b59df@nixpkgs.nixlore.dev>
In-Reply-To: <379765@nixpkgs.nixlore.dev>
References: <379765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379765/commits/278f6f9b59dfcd472ed1a563e185f51ffc60d8c0
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/Incubator/papers/-/compare/47.0...47.3
---
 pkgs/by-name/pa/papers/package.nix | 22 ++--------------------
 1 file changed, 2 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
index aa877d8d8d5e..dfd126181208 100644
--- a/pkgs/by-name/pa/papers/package.nix
+++ b/pkgs/by-name/pa/papers/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -35,12 +34,11 @@
   exempi,
   cargo,
   rustPlatform,
-  rustfmt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "papers";
-  version = "47.0";
+  version = "47.3";
 
   outputs = [
     "out"
@@ -50,18 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/papers/${lib.versions.major finalAttrs.version}/papers-${finalAttrs.version}.tar.xz";
-    hash = "sha256-z2nrCjcX/jVAEWFuL2Ajg4FP9Xt6nqzzBsZ25k2PZmY=";
+    hash = "sha256-PlhTk+gef6D5r55U38hvYSa1w9hS6pDf3DumsHlSxKo=";
   };
 
-  # FIXME: remove in next version
-  patches = [
-    (fetchpatch {
-      name = "fix-crash-when-drag-and-drop";
-      url = "https://gitlab.gnome.org/GNOME/Incubator/papers/-/commit/455ad2aebe5e5d5a57a2f4defc6af054927eac73.patch";
-      hash = "sha256-PeWlFhvM8UzUFRaK9k/9Txwgta/EiFnMRjHwld3O+cU=";
-    })
-  ];
-
   cargoRoot = "shell-rs";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -87,9 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     yelp-tools
     cargo
     rustPlatform.cargoSetupHook
-    # FIXME: remove rustfmt in next version
-    # https://gitlab.gnome.org/GNOME/Incubator/papers/-/commit/d0093c8c9cbacfbdafd70b6024982638b30a2591
-    rustfmt
   ];
 
   buildInputs =
@@ -130,10 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
       "-Dnautilus=false"
     ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "16"
-  ) "-Wno-error=incompatible-function-pointer-types";
-
   postInstall = ''
     substituteInPlace $out/share/thumbnailers/papers.thumbnailer \
       --replace-fail '=papers-thumbnailer' "=$out/bin/papers-thumbnailer"
