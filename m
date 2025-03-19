From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] makeFontsCache: fix cross compilation
Date: Wed, 19 Mar 2025 16:04:46 +0000
Message-ID: <391305.patch.e021ee13f909@nixpkgs.nixlore.dev>
In-Reply-To: <391305@nixpkgs.nixlore.dev>
References: <391305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391305/commits/e021ee13f909e6eb7c019b5cd1acf9eac0cd0f67
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lifting the `callPackage` to scope level ensures splicing works as expected.
we still need to emulate fc-cache to produce usable cache entries though.
---
 .../libraries/fontconfig/make-fonts-cache.nix  | 18 ++++++++++++++----
 pkgs/top-level/all-packages.nix                |  5 +----
 2 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
index a1ac7d1b9859..9054cf6756ba 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
@@ -1,13 +1,20 @@
 {
-  runCommand,
-  lib,
+  buildPackages,
   fontconfig,
+  lib,
+  runCommand,
+  stdenv,
+}:
+let
+  fontconfig' = fontconfig;
+in
+{
+  fontconfig ? fontconfig',
   fontDirectories,
 }:
 
 runCommand "fc-cache"
   {
-    nativeBuildInputs = [ fontconfig.bin ];
     preferLocalBuild = true;
     allowSubstitutes = false;
     passAsFile = [ "fontDirs" ];
@@ -29,8 +36,11 @@ runCommand "fc-cache"
     cat "$fontDirsPath" >> fonts.conf
     echo "</fontconfig>" >> fonts.conf
 
+    # N.B.: fc-cache keys its cache entries by architecture.
+    # We must invoke the host `fc-cache` (not the build fontconfig) if we want
+    # the cache to be usable by the host.
     mkdir -p $out
-    fc-cache -sv
+    ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe' fontconfig "fc-cache"} -sv
 
     # This is not a cache dir in the normal sense -- it won't be automatically
     # recreated.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db392a2b84ea..9d8ccbae637d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8764,10 +8764,7 @@ with pkgs;
 
   makeFontsConf = callPackage ../development/libraries/fontconfig/make-fonts-conf.nix { };
 
-  makeFontsCache = let fontconfig_ = fontconfig; in {fontconfig ? fontconfig_, fontDirectories}:
-    callPackage ../development/libraries/fontconfig/make-fonts-cache.nix {
-      inherit fontconfig fontDirectories;
-    };
+  makeFontsCache = callPackage ../development/libraries/fontconfig/make-fonts-cache.nix { };
 
   freenect = callPackage ../development/libraries/freenect {
     inherit (darwin.apple_sdk.frameworks) Cocoa GLUT;
