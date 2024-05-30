From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildFlutterApplication: fix cross compiling
Date: Thu, 30 May 2024 21:45:18 +0000
Message-ID: <316001.patch.1dc993386025@nixpkgs.nixlore.dev>
In-Reply-To: <316001@nixpkgs.nixlore.dev>
References: <316001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316001/commits/1dc9933860250e74b8c8b86edd41dc534d39a41e
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 2af03d5f98e3..0235d372fd41 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -1,16 +1,11 @@
 { lib
 , callPackage
 , runCommand
-, makeWrapper
-, wrapGAppsHook3
 , buildDartApplication
 , cacert
 , glib
 , flutter
-, pkg-config
-, jq
-, yq
-, moreutils
+, buildPackages
 }:
 
 # absolutely no mac support for now
@@ -40,7 +35,7 @@ let
         #
         # Instead, Flutter is patched to allow the path to the Dart binary used for
         # Pub commands to be overriden.
-        export NIX_FLUTTER_PUB_DART="${runCommand "dart-with-certs" { nativeBuildInputs = [ makeWrapper ]; } ''
+        export NIX_FLUTTER_PUB_DART="${runCommand "dart-with-certs" { nativeBuildInputs = [ buildPackages.makeWrapper ]; } ''
           mkdir -p "$out/bin"
           makeWrapper ${flutter.dart}/bin/dart "$out/bin/dart" \
             --add-flags "--root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt"
@@ -72,12 +67,12 @@ let
 
       extraPackageConfigSetup = ''
         # https://github.com/flutter/flutter/blob/3.13.8/packages/flutter_tools/lib/src/dart/pub.dart#L755
-        if [ "$('${yq}/bin/yq' '.flutter.generate // false' pubspec.yaml)" = "true" ]; then
-          '${jq}/bin/jq' '.packages |= . + [{
+        if [ "$('${buildPackages.yq}/bin/yq' '.flutter.generate // false' pubspec.yaml)" = "true" ]; then
+          '${buildPackages.jq}/bin/jq' '.packages |= . + [{
             name: "flutter_gen",
             rootUri: "flutter_gen",
             languageVersion: "2.12",
-          }]' "$out" | '${moreutils}/bin/sponge' "$out"
+          }]' "$out" | '${buildPackages.moreutils}/bin/sponge' "$out"
         fi
       '';
     };
@@ -85,7 +80,7 @@ let
     linux = universal // {
       outputs = universal.outputs or [ ] ++ [ "debug" ];
 
-      nativeBuildInputs = (universal.nativeBuildInputs or [ ]) ++ [
+      nativeBuildInputs = (universal.nativeBuildInputs or [ ]) ++ (with buildPackages; [
         wrapGAppsHook3
 
         # Flutter requires pkg-config for Linux desktop support, and many plugins
@@ -95,7 +90,7 @@ let
         # added here as well so the setup hook adds plugin dependencies to the
         # pkg-config search paths.
         pkg-config
-      ];
+      ]);
 
       buildInputs = (universal.buildInputs or [ ]) ++ [ glib ];
 
