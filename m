From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcft: devendor nanosvg
Date: Sat, 14 Sep 2024 08:25:36 +0000
Message-ID: <341772.patch.ddaf347aee62@nixpkgs.nixlore.dev>
In-Reply-To: <341772@nixpkgs.nixlore.dev>
References: <341772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341772/commits/ddaf347aee621490122df2749225a87dbe7b2b2d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an uninitialized memory error with GCC 14.
---
 pkgs/development/libraries/fcft/default.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/fcft/default.nix b/pkgs/development/libraries/fcft/default.nix
index 87070ac1fb72..ec8c9962125e 100644
--- a/pkgs/development/libraries/fcft/default.nix
+++ b/pkgs/development/libraries/fcft/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, lib, fetchFromGitea, pkg-config, meson, ninja, scdoc
-, freetype, fontconfig, pixman, tllist, check
+{ stdenv, lib, fetchFromGitea, fetchpatch, pkg-config, meson, ninja, scdoc
+, freetype, fontconfig, nanosvg, pixman, tllist, check
 # Text shaping methods to enable, empty list disables all text shaping.
 # See `availableShapingTypes` or upstream meson_options.txt for available types.
 , withShapingTypes ? [ "grapheme" "run" ]
@@ -27,15 +27,26 @@ stdenv.mkDerivation rec {
     hash = "sha256-Wgm2QdW4rg573soF/8HhDmlyN4S2cA0VWOejow464gU=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "system-nanosvg.patch";
+      url = "https://codeberg.org/dnkl/fcft/commit/5cee776e1d7f1bdb0df383c3dd798831a6fe4fa0.patch";
+      excludes = [ "CHANGELOG.md" ];
+      hash = "sha256-yRBtKCKT/Oih66/OQqt4GPg3GfHmhiLM8mlLEWYYRC0=";
+    })
+  ];
+
   depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [ pkg-config meson ninja scdoc ];
-  buildInputs = [ freetype fontconfig pixman tllist ]
+  buildInputs = [ freetype fontconfig nanosvg pixman tllist ]
     ++ lib.optionals (withShapingTypes != []) [ harfbuzz ]
     ++ lib.optionals (builtins.elem "run" withShapingTypes) [ utf8proc ];
   nativeCheckInputs = [ check ];
 
   mesonBuildType = "release";
-  mesonFlags = builtins.map (t:
+  mesonFlags = [
+    (lib.mesonEnable "system-nanosvg" true)
+  ] ++ builtins.map (t:
     lib.mesonEnable "${t}-shaping" (lib.elem t withShapingTypes)
   ) availableShapingTypes;
 
