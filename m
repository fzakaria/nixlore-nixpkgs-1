From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFlutterApplication: add macos support
Date: Wed, 15 May 2024 04:37:02 +0000
Message-ID: <311848.patch.06656f862ea7@nixpkgs.nixlore.dev>
In-Reply-To: <311848@nixpkgs.nixlore.dev>
References: <311848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311848/commits/06656f862ea77a5ac32f40274b1583e1ef0881e5
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix        | 56 +++++++++++++++++--
 .../compilers/flutter/flutter-tools.nix       |  3 +
 2 files changed, 55 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 2af03d5f98e3..2494d4d6bdac 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -4,6 +4,9 @@
 , makeWrapper
 , wrapGAppsHook3
 , buildDartApplication
+, darwin
+, cocoapods
+, xcbuild
 , cacert
 , glib
 , flutter
@@ -11,13 +14,15 @@
 , jq
 , yq
 , moreutils
+, targetPlatform
 }:
 
-# absolutely no mac support for now
-
 { pubGetScript ? "flutter pub get"
 , flutterBuildFlags ? [ ]
-, targetFlutterPlatform ? "linux"
+, targetFlutterPlatform ?
+  if targetPlatform.isLinux then "linux"
+  else if targetPlatform.isDarwin then "macos"
+  else "universal"
 , extraWrapProgramArgs ? ""
 , ...
 }@args:
@@ -48,7 +53,7 @@ let
 
         export HOME="$NIX_BUILD_TOP"
         flutter config --no-analytics &>/dev/null # mute first-run
-        flutter config --enable-linux-desktop >/dev/null
+        flutter config --enable-${targetFlutterPlatform}-desktop >/dev/null
       '';
 
       inherit pubGetScript;
@@ -149,6 +154,49 @@ let
       '';
     };
 
+    macos = universal // {
+      outputs = universal.outputs or [ ] ++ [ "debug" ];
+
+      nativeBuildInputs = (universal.nativeBuildInputs or [ ]) ++ [
+        darwin.DarwinTools
+        cocoapods
+        xcbuild
+      ];
+      buildInputs = (universal.buildInputs or [ ]);
+
+      dontDartBuild = true;
+      buildPhase = universal.buildPhase or ''
+        runHook preBuild
+
+        mkdir -p build/flutter_assets/fonts
+
+        export HOME=$(mktemp -d)
+        flutter build macos -v --release --split-debug-info="$debug" ${builtins.concatStringsSep " " (map (flag: "\"${flag}\"") flutterBuildFlags)}
+
+        runHook postBuild
+      '';
+
+      dontDartInstall = true;
+      installPhase = universal.installPhase or ''
+        runHook preInstall
+
+        built=build/macos/*/release/bundle
+
+        mkdir -p $out/bin
+        mv $built $out/app
+
+        for f in $(find $out/app -iname "*.desktop" -type f); do
+          install -D $f $out/share/applications/$(basename $f)
+        done
+
+        for f in $(find $out/app -maxdepth 1 -type f); do
+          ln -s $f $out/bin/$(basename $f)
+        done
+
+        runHook postInstall
+      '';
+    };
+
     web = universal // {
       dontDartBuild = true;
       buildPhase = universal.buildPhase or ''
diff --git a/pkgs/development/compilers/flutter/flutter-tools.nix b/pkgs/development/compilers/flutter/flutter-tools.nix
index cf35ed8cbc45..91a8209bc825 100644
--- a/pkgs/development/compilers/flutter/flutter-tools.nix
+++ b/pkgs/development/compilers/flutter/flutter-tools.nix
@@ -5,6 +5,7 @@
 , git
 , which
 , dart
+, xcbuild
 , version
 , flutterSrc
 , patches ? [ ]
@@ -30,6 +31,8 @@ buildDartApplication.override { inherit dart; } rec {
   + lib.optionalString stdenv.isDarwin ''
     substituteInPlace lib/src/ios/xcodeproj.dart \
       --replace-fail arm64e arm64
+    substituteInPlace lib/src/ios/plist_parser.dart \
+      --replace-fail '/usr/bin/plutil' '${xcbuild}/bin/plutil'
   '';
 
   # When the JIT snapshot is being built, the application needs to run.
