From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] moltenvk: build with the 14.4 SDK
Date: Sun, 06 Oct 2024 23:29:50 +0000
Message-ID: <346962.patch.0cabb33e1d57@nixpkgs.nixlore.dev>
In-Reply-To: <346962@nixpkgs.nixlore.dev>
References: <346962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346962/commits/0cabb33e1d57069bfd3b16857d57fb24b09ce4a4
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MoltenVK can take advantage of newer Metal features when built with the
latest Darwin SDK.
---
 pkgs/os-specific/darwin/moltenvk/default.nix | 14 ++++----------
 pkgs/top-level/darwin-packages.nix           |  9 +--------
 2 files changed, 5 insertions(+), 18 deletions(-)

diff --git a/pkgs/os-specific/darwin/moltenvk/default.nix b/pkgs/os-specific/darwin/moltenvk/default.nix
index 486a6a9b1f2d..808b1b281b69 100644
--- a/pkgs/os-specific/darwin/moltenvk/default.nix
+++ b/pkgs/os-specific/darwin/moltenvk/default.nix
@@ -3,19 +3,16 @@
   stdenv,
   fetchFromGitHub,
   gitUpdater,
+  apple-sdk_14,
+  darwinMinVersionHook,
   cereal,
   libcxx,
   glslang,
-  simd,
   spirv-cross,
   spirv-headers,
   spirv-tools,
   vulkan-headers,
   xcbuildHook,
-  AppKit,
-  Foundation,
-  Metal,
-  QuartzCore,
   enableStatic ? stdenv.hostPlatform.isStatic,
   # MoltenVK supports using private APIs to implement some Vulkan functionality.
   # Applications that use private APIs can’t be distributed on the App Store,
@@ -31,13 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   buildInputs = [
-    AppKit
-    Foundation
-    Metal
-    QuartzCore
+    apple-sdk_14
     cereal
+    (darwinMinVersionHook "10.15")
     glslang
-    simd
     spirv-cross
     spirv-headers
     spirv-tools
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index f0bdad863e90..eb25ad6a7b53 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -172,14 +172,7 @@ impure-cmds // appleSourcePackages // chooseLibs // {
 
   lsusb = callPackage ../os-specific/darwin/lsusb { };
 
-  moltenvk = callPackage ../os-specific/darwin/moltenvk {
-    stdenv = pkgs.overrideSDK stdenv {
-      darwinMinVersion = "10.15";
-      darwinSdkVersion = "12.3";
-    };
-    inherit (apple_sdk.frameworks) AppKit Foundation Metal QuartzCore;
-    inherit (apple_sdk.libs) simd;
-  };
+  moltenvk = callPackage ../os-specific/darwin/moltenvk { };
 
   openwith = callPackage ../os-specific/darwin/openwith { };
 
