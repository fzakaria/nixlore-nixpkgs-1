From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imgui: add docking and multi-viewports feature
Date: Sun, 30 Mar 2025 05:38:08 +0000
Message-ID: <394529.patch.c98699be130b@nixpkgs.nixlore.dev>
In-Reply-To: <394529@nixpkgs.nixlore.dev>
References: <394529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394529/commits/c98699be130bd43b46d6f76a52212b34f423cfe0
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/imgui/default.nix | 27 +++++++++++++++-----
 pkgs/top-level/all-packages.nix              |  1 +
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
index a629a6a480db..ce078a913626 100644
--- a/pkgs/development/libraries/imgui/default.nix
+++ b/pkgs/development/libraries/imgui/default.nix
@@ -41,9 +41,27 @@
   IMGUI_FREETYPE ? false,
   IMGUI_FREETYPE_LUNASVG ? false,
   IMGUI_USE_WCHAR32 ? false,
+  # Enable docking and multi-viewports features[^2]
+  # [^2]: https://github.com/ocornut/imgui/wiki/Docking
+  dockingSupport ? false,
 }:
 
 let
+  version = "1.91.9b";
+  srcs = {
+    master = fetchFromGitHub {
+      owner = "ocornut";
+      repo = "imgui";
+      tag = "v${version}";
+      hash = "sha256-dkukDP0HD8CHC2ds0kmqy7KiGIh4148hMCyA1QF3IMo=";
+    };
+    docking = fetchFromGitHub {
+      owner = "ocornut";
+      repo = "imgui";
+      tag = "v${version}-docking";
+      hash = "sha256-mQOJ6jCN+7VopgZ61yzaCnt4R1QLrW7+47xxMhFRHLQ=";
+    };
+  };
   vcpkgSource = applyPatches {
     inherit (vcpkg) src;
     patches = [
@@ -58,7 +76,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imgui";
-  version = "1.91.9b";
+  inherit version;
   outputs = [
     # Note: no "dev" because vcpkg installs include/ and imgui-config.cmake
     # into different prefixes but expects the merged layout at import time
@@ -66,12 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     "lib"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ocornut";
-    repo = "imgui";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-dkukDP0HD8CHC2ds0kmqy7KiGIh4148hMCyA1QF3IMo=";
-  };
+  src = if dockingSupport then srcs.docking else srcs.master;
 
   cmakeRules = "${vcpkgSource}/ports/imgui";
   postPatch = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 378ef7094719..ff6641897e5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9218,6 +9218,7 @@ with pkgs;
   imgui = callPackage ../development/libraries/imgui {
     stdenv = if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "11.0" else stdenv;
   };
+  imgui-docking = imgui.override { dockingSupport = true; };
 
   imlib2Full = imlib2.override {
     # Compilation error on Darwin with librsvg. For more information see:
