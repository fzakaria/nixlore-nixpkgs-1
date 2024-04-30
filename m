From: "Hannes" <33062605+HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] flutter: add `"android"` to `targetFlutterPlatform`
Date: Tue, 30 Apr 2024 12:45:51 +0000
Message-ID: <307983.patch.2d2d66faddb3@nixpkgs.nixlore.dev>
In-Reply-To: <307983@nixpkgs.nixlore.dev>
References: <307983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307983/commits/2d2d66faddb3ffa9c05bf60c07dec7aa87f86c6b
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/dart.section.md      |  7 ++-
 pkgs/build-support/flutter/default.nix        | 54 +++++++++++++++++++
 .../development/compilers/flutter/flutter.nix |  2 +-
 3 files changed, 61 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
index 019765f75354..ebdd164b7143 100644
--- a/doc/languages-frameworks/dart.section.md
+++ b/doc/languages-frameworks/dart.section.md
@@ -106,7 +106,12 @@ flutter.buildFlutterApplication {
   version = "0-unstable-2023-04-30";
 
   # To build for the Web, use the targetFlutterPlatform argument.
-  # targetFlutterPlatform = "web";
+  # targetFlutterPlatform = "web"; # other currently supported options: android, linux
+
+  # If building for android, you can provide which outputs you want to build.
+  # androidOutputs = [ "split" "fat" "bundle" ];
+  # a custom android sdk can also be provided
+  # androidSdk = pkgs.androidenv.androidPkgs_9_0.androidsdk;
 
   src = fetchFromGitHub {
     owner = "canonical";
diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 5d7cd7d984c1..c74599804c33 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -11,6 +11,8 @@
 , jq
 , yq
 , moreutils
+, androidenv
+, jdk17
 }:
 
 # absolutely no mac support for now
@@ -149,6 +151,58 @@ let
       '';
     };
 
+    android = with builtins; let
+        # androidOutputs = if args.buildTypes then args.buildTypes else [ "fat" "split" "bundle" ];
+        outputTypeCheck = type : if (elem type (args.buildTypes or [ "fat" "split" "bundle" ])) then "true" else "false";
+    in universal // {
+
+      nativeBuildInputs = (universal.nativeBuildInputs or [ ]) ++ [
+        args.androidSdk or androidenv.androidPkgs_9_0.androidsdk
+        jdk17
+        # pkgs-stable.androidenv.emulateApp #TODO: output avd running the apk into $out/bin/${pname} to make nix run .#android available or something
+      ];
+
+      buildInputs = (universal.buildInputs or [ ]) ++ [ 
+
+      ];
+
+      dontDartBuild = true;
+      buildPhase = universal.buildPhase or ''
+        runHook preBuild
+
+        mkdir -p build/flutter_assets/fonts
+
+        # build fat apk in build/app/outputs/flutter-apk/app-release.apk
+        ${outputTypeCheck "fat"} && flutter build apk -v --release ${builtins.concatStringsSep " " (map (flag: "\"${flag}\"") flutterBuildFlags)}
+        
+        # build thin apks in: build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk, build/app/outputs/flutter-apk/app-arm64-v8a-release.apk and build/app/outputs/flutter-apk/app-x86_64-release.apk
+        ${outputTypeCheck "split"} && flutter build apk -v --release --split-per-abi ${builtins.concatStringsSep " " (map (flag: "\"${flag}\"") flutterBuildFlags)}
+        
+        # build aab (for e.g. uploading to playstore) in
+        ${outputTypeCheck "bundle"} && flutter build appbundle -v --release ${builtins.concatStringsSep " " (map (flag: "\"${flag}\"") flutterBuildFlags)}
+
+        runHook postBuild
+      '';
+
+      dontDartInstall = true;
+      installPhase =
+      let
+        outname = args.pname or "app";
+      in universal.installPhase or ''
+        runHook preInstall
+
+        ${outputTypeCheck "fat"} && cp -r build/app/outputs/flutter-apk/app-release.apk $out/${outname}-fat.apk
+
+        ${outputTypeCheck "split"} && cp -r build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk $out/${outname}-armeabi-v7a.apk
+        ${outputTypeCheck "split"} && cp -r build/app/outputs/flutter-apk/app-arm64-v8a-release.apk $out/${outname}-arm64-v8a.apk
+        ${outputTypeCheck "split"} && cp -r build/app/outputs/flutter-apk/app-x86_64-release.apk $out/${outname}-x86_64.apk
+
+        ${outputTypeCheck "bundle"} && cp -r build/app/outputs/flutter-apk/app-release.aab $out/${outname}.aab
+
+        runHook postInstall
+      '';
+    };
+
     web = universal // {
       dontDartBuild = true;
       buildPhase = universal.buildPhase or ''
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index bce45f200c2d..7b446f782c1a 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -141,7 +141,7 @@ let
         homepage = "https://flutter.dev";
         license = licenses.bsd3;
         platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
-        maintainers = with maintainers; [ babariviere ericdallo FlafyDev hacker1024 ];
+        maintainers = with maintainers; [ babariviere ericdallo FlafyDev hacker1024 hannesgith ];
       };
     };
 in
