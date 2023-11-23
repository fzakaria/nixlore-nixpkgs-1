From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] wlroots: 0.16.2 -> 0.17.0
Date: Thu, 23 Nov 2023 02:50:54 +0000
Message-ID: <269359.patch.01800a5ad15c@nixpkgs.nixlore.dev>
In-Reply-To: <269359@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359/commits/01800a5ad15c7c9de1ab9823a411f0b017714f50
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wlroots/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 42d7c5e2c035..8b4abf7d5d12 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -30,7 +30,7 @@
 }:
 
 let
-  generic = { version, hash, extraBuildInputs ? [ ], extraNativeBuildInputs ? [ ], extraPatch ? [ ], extraPostPatch ? "" }:
+  generic = { version, hash, extraBuildInputs ? [ ], extraNativeBuildInputs ? [ ], patches ? [ ], postPatch ? "" }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "wlroots";
       inherit version;
@@ -45,9 +45,7 @@ let
         inherit hash;
       };
 
-      patches = extraPatch;
-
-      postPatch = extraPostPatch;
+      inherit patches postPatch;
 
       # $out for the library and $examples for the example programs (in examples):
       outputs = [ "out" "examples" ];
@@ -123,7 +121,7 @@ rec {
   wlroots_0_16 = generic {
     version = "0.16.2";
     hash = "sha256-JeDDYinio14BOl6CbzAPnJDOnrk4vgGNMN++rcy2ItQ=";
-    extraPostPatch = ''
+    postPatch = ''
       substituteInPlace backend/drm/meson.build \
         --replace /usr/share/hwdata/ ${hwdata}/share/hwdata/
     '';
@@ -137,7 +135,7 @@ rec {
       libliftoff
       libdisplay-info
     ];
-    extraPatch = [
+    patches = [
       (fetchpatch {
         name = "tinywl-fix-wlroots-dependency-constraint-in-Makefile.patch";
         url = "https://gitlab.freedesktop.org/wlroots/wlroots/-/commit/fe53ec693789afb44c899cad8c2df70c8f9f9023.patch";
@@ -146,5 +144,5 @@ rec {
     ];
   };
 
-  wlroots = wlroots_0_16;
+  wlroots = wlroots_0_17;
 }
