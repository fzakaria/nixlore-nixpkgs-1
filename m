From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flutter: fix cross builds
Date: Thu, 30 May 2024 21:45:16 +0000
Message-ID: <316001.patch.c925b1e2b0f0@nixpkgs.nixlore.dev>
In-Reply-To: <316001@nixpkgs.nixlore.dev>
References: <316001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316001/commits/c925b1e2b0f0fdde0fceeb16b209e4fdf8ff3873
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix |  4 ++--
 pkgs/development/compilers/flutter/flutter.nix | 14 +++++---------
 pkgs/development/compilers/flutter/wrapper.nix | 12 +++++++-----
 pkgs/top-level/all-packages.nix                |  2 +-
 4 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 6d2d90466033..e22f384d48a9 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -19,7 +19,7 @@ let
       args = {
         inherit version engineVersion patches pubspecLock artifactHashes;
 
-        dart = dart.override {
+        dart = let dartOverride = {
           version = dartVersion;
           sources = {
             "${dartVersion}-x86_64-linux" = fetchzip {
@@ -39,7 +39,7 @@ let
               sha256 = dartHash.aarch64-darwin;
             };
           };
-        };
+        }; in dart.override dartOverride // (lib.optionalAttrs (dart ? __spliced) { __spliced = lib.mapAttrs (_: dart: dart.override dartOverride) dart.__spliced; });
         src = fetchFromGitHub {
           owner = "flutter";
           repo = "flutter";
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index aa73a62fab14..b48af357eaf7 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -9,10 +9,7 @@
 , stdenv
 , callPackage
 , makeWrapper
-, darwin
-, git
-, which
-, jq
+, buildPackages
 , flutterTools ? callPackage ./flutter-tools.nix {
     inherit dart version;
     flutterSrc = src;
@@ -28,9 +25,8 @@ let
       name = "flutter-${version}-unwrapped";
       inherit src patches version;
 
-      buildInputs = [ git ];
-      nativeBuildInputs = [ makeWrapper jq ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
+      nativeBuildInputs = with buildPackages; ([ makeWrapper jq git ]
+        ++ lib.optionals stdenv.buildPlatform.isDarwin [ darwin.DarwinTools ]);
 
       preConfigure = ''
         if [ "$(< bin/internal/engine.version)" != '${engineVersion}' ]; then
@@ -110,8 +106,8 @@ let
       '';
 
       doInstallCheck = true;
-      nativeInstallCheckInputs = [ which ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
+      nativeInstallCheckInputs = with buildPackages; ([ which ]
+        ++ lib.optionals stdenv.buildPlatform.isDarwin [ darwin.DarwinTools ]);
       installCheckPhase = ''
         runHook preInstallCheck
 
diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index f5b8b2e2059d..765becfeedb1 100644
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
@@ -51,7 +53,7 @@ let
       src = callPackage ./artifacts/fetch-artifacts.nix {
         inherit flutterPlatform;
         systemPlatform = stdenv.hostPlatform.system;
-        flutter = callPackage ./wrapper.nix { inherit flutter; };
+        flutter = callPackage ./wrapper.nix { flutter = if buildPlatform.system == targetPlatform.system then flutter else buildPackages.flutter.unwrapped; };
         hash = artifactHashes.${flutterPlatform}.${stdenv.hostPlatform.system} or "";
       };
     }));
@@ -121,9 +123,9 @@ in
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eca464c1d4ab..83d5e595f1d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15398,7 +15398,7 @@ with pkgs;
 
   fluidd = callPackage ../applications/misc/fluidd { };
 
-  flutterPackages = recurseIntoAttrs (callPackage ../development/compilers/flutter { });
+  flutterPackages = recurseIntoAttrs (callPackages ../development/compilers/flutter { });
   flutter = flutterPackages.stable;
   flutter322 = flutterPackages.v3_22;
   flutter319 = flutterPackages.v3_19;
