From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] flutter: fixing cross builds
Date: Fri, 10 May 2024 16:19:52 +0000
Message-ID: <310630.patch.69f272040dc3@nixpkgs.nixlore.dev>
In-Reply-To: <310630@nixpkgs.nixlore.dev>
References: <310630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310630/commits/69f272040dc3832d5129a03ba56c2f42635a10df
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter/artifacts/fetch-artifacts.nix          |  7 +++----
 pkgs/development/compilers/flutter/default.nix     |  2 +-
 pkgs/development/compilers/flutter/wrapper.nix     | 14 +++++++-------
 3 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
index 1e152355d688..368c81f87dc2 100644
--- a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
+++ b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
@@ -5,13 +5,12 @@
 # https://github.com/flutter/flutter/issues/60118
 { lib
 , runCommand
-, xorg
 , cacert
-, unzip
+, flutter
 
 , flutterPlatform
 , systemPlatform
-, flutter
+, buildPackages
 , hash
 }:
 
@@ -42,7 +41,7 @@ let
 in
 runCommand "flutter-artifacts-${flutterPlatform}-${systemPlatform}"
 {
-  nativeBuildInputs = [ xorg.lndir flutter' unzip ];
+  nativeBuildInputs = with buildPackages; [ xorg.lndir flutter' unzip git ];
 
   NIX_FLUTTER_TOOLS_VM_OPTIONS = "--root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt";
   NIX_FLUTTER_OPERATING_SYSTEM = {
diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index fd5dd9220b4f..f00414f6cb00 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -65,7 +65,7 @@ let
         versionDir = ./versions + "/${version}";
         data = lib.importJSON (versionDir + "/data.json");
       in
-      lib.nameValuePair "v${version}" (wrapFlutter (mkFlutter ({
+      lib.nameValuePair "v${version}" (wrapFlutter( mkFlutter ({
         patches = (getPatches ./patches) ++ (getPatches (versionDir + "/patches"));
       } // data))))
     (builtins.readDir ./versions);
diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index f5b8b2e2059d..5b3645cd89b3 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -1,8 +1,10 @@
 { lib
 , stdenv
-, darwin
 , callPackage
 , flutter
+, buildPackages
+, targetPlatform
+, buildPlatform
 , supportedTargetFlutterPlatforms ? [
     "universal"
     "web"
@@ -17,10 +19,8 @@
 , extraCxxFlags ? [ ]
 , extraCFlags ? [ ]
 , extraLinkerFlags ? [ ]
-, makeWrapper
 , runCommandLocal
 , writeShellScript
-, wrapGAppsHook3
 , git
 , which
 , pkg-config
@@ -51,7 +51,7 @@ let
       src = callPackage ./artifacts/fetch-artifacts.nix {
         inherit flutterPlatform;
         systemPlatform = stdenv.hostPlatform.system;
-        flutter = callPackage ./wrapper.nix { inherit flutter; };
+        flutter = callPackage ./wrapper.nix { flutter = if buildPlatform.system == targetPlatform.system then flutter else buildPackages.flutter.unwrapped; };
         hash = artifactHashes.${flutterPlatform}.${stdenv.hostPlatform.system} or "";
       };
     }));
@@ -121,9 +121,9 @@ in
   pname = "flutter-wrapped";
   inherit (flutter) version;
 
-  nativeBuildInputs = [ makeWrapper ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ]
-    ++ lib.optionals supportsLinuxDesktopTarget [ glib wrapGAppsHook3 ];
+  nativeBuildInputs = with buildPackages; ([ makeWrapper ]
+    ++ lib.optionals stdenv.buildPlatform.isDarwin [ darwin.DarwinTools ]
+    ++ lib.optionals supportsLinuxDesktopTarget [ buildPackages.glib wrapGAppsHook3 ]);
 
   passthru = flutter.passthru // {
     inherit (flutter) version;
