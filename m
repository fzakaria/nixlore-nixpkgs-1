From: "the-furry-hubofeverything" <hubblethewolverine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blender: implement multi version packages
Date: Sun, 21 Apr 2024 12:26:58 +0000
Message-ID: <305727.patch.fc165045e83b@nixpkgs.nixlore.dev>
In-Reply-To: <305727@nixpkgs.nixlore.dev>
References: <305727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305727/commits/fc165045e83bd1c8d480068d5036b6d02d0b2b63
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolves #256845

blender_3_6: init 3.6.11
blender_4_0: init 4.1.1

added hubble to maintainers
---
 pkgs/applications/misc/blender/default.nix  | 27 +++++++++++++++++++++
 pkgs/applications/misc/blender/generic.nix  |  8 ++++--
 pkgs/applications/misc/blender/versions.nix | 13 ++++++++++
 pkgs/top-level/all-packages.nix             | 16 ++++++++----
 4 files changed, 57 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/applications/misc/blender/default.nix
 create mode 100644 pkgs/applications/misc/blender/versions.nix

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
new file mode 100644
index 000000000000..ef03afe556db
--- /dev/null
+++ b/pkgs/applications/misc/blender/default.nix
@@ -0,0 +1,27 @@
+{
+  callPackage,
+  darwinFrameworks,
+  openexr_3,
+  lib,
+}: let
+  versions = import ./versions.nix;
+  latestStable = lib.last (builtins.sort lib.versionOlder (builtins.attrNames versions));
+  latestLTS = lib.last (builtins.sort lib.versionOlder (builtins.attrNames (lib.filterAttrs (_: v: v.isLTS == true) versions)));
+
+  packages = hipSupport:
+    lib.mapAttrs' (version: info:
+      lib.nameValuePair "blender${lib.optionalString hipSupport "-hip"}_${version}" (callPackage ./generic.nix {
+        inherit (darwinFrameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
+        inherit (info) hash version;
+        inherit hipSupport;
+        openexr = openexr_3;
+      }))
+    versions;
+in
+  lib.recurseIntoAttrs
+  (packages false
+    // packages true
+    // {
+      stable = (packages false)."blender_${latestStable}";
+      lts = (packages false)."blender_${latestLTS}";
+    })
diff --git a/pkgs/applications/misc/blender/generic.nix b/pkgs/applications/misc/blender/generic.nix
index 8cc7d4dd01f6..d1a9c3a63ef3 100644
--- a/pkgs/applications/misc/blender/generic.nix
+++ b/pkgs/applications/misc/blender/generic.nix
@@ -78,6 +78,9 @@
   waylandSupport ? stdenv.isLinux,
   zlib,
   zstd,
+
+  version,
+  hash,
 }:
 
 let
@@ -99,11 +102,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "blender";
-  version = "4.1.1";
+  inherit version;
 
   src = fetchurl {
     url = "https://download.blender.org/source/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    hash = "sha256-T7s69k0/hN9ccQN0hFQibBiFwawu1Tc9DOoegOgsCEg=";
+    inherit hash;
   };
 
   patches = [ ./draco.patch ] ++ lib.optional stdenv.isDarwin ./darwin.patch;
@@ -377,6 +380,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       goibhniu
       veprbl
+      hubble
     ];
     mainProgram = "blender";
   };
diff --git a/pkgs/applications/misc/blender/versions.nix b/pkgs/applications/misc/blender/versions.nix
new file mode 100644
index 000000000000..599de9292c63
--- /dev/null
+++ b/pkgs/applications/misc/blender/versions.nix
@@ -0,0 +1,13 @@
+{
+  "4_1" = {
+    version = "4.1.1";
+    hash = "sha256-T7s69k0/hN9ccQN0hFQibBiFwawu1Tc9DOoegOgsCEg=";
+    isLTS = false;
+  };
+
+  "3_6" = {
+    version = "3.6.11";
+    hash = "sha256-mbCrE/flrGIC3VBkn1TrDyZ2pt3gxzhPNPWyXnoJ55I=";
+    isLTS = true;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 889d9b3cd0cf..2d91a6c0ec89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30065,12 +30065,18 @@ with pkgs;
 
   bleachbit = callPackage ../applications/misc/bleachbit { };
 
-  blender = callPackage  ../applications/misc/blender {
-    openexr = openexr_3;
-    inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
-  };
+  blender = blenderVersions.stable;
+
+  blender-lts = blenderVersions.lts;
 
-  blender-hip = blender.override { hipSupport = true; };
+  blender-hip = blenderVersions.stable.override { hipSupport = true; };
+
+  blender-hip-lts = blenderVersions.lts.override { hipSupport = true; };
+
+  blenderVersions = (import ../applications/misc/blender {
+    inherit callPackage lib openexr_3;
+    darwinFrameworks = darwin.apple_sdk.frameworks;
+  });
 
   blflash = callPackage ../tools/misc/blflash { };
 
