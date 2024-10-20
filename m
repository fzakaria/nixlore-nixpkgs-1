From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wivrn: add desktop dashboard
Date: Sun, 20 Oct 2024 03:31:25 +0000
Message-ID: <349910.patch.18bd94c4416c@nixpkgs.nixlore.dev>
In-Reply-To: <349910@nixpkgs.nixlore.dev>
References: <349910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349910/commits/18bd94c4416cfb9c7e9d556a53d92e249f99ec37
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wivrn/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 4e016ec68c1a..75b92b9be8a0 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -41,6 +41,8 @@
   vulkan-loader,
   vulkan-tools,
   x264,
+  wrapQtAppsHook,
+  makeDesktopItem,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wivrn";
@@ -95,6 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     python3
     glib # provide gdbus-codegen
+    wrapQtAppsHook
   ] ++ lib.optionals cudaSupport [ autoAddDriverRunpath ];
 
   buildInputs = [
@@ -131,13 +134,26 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WIVRN_USE_VAAPI" true)
     (lib.cmakeBool "WIVRN_USE_X264" true)
     (lib.cmakeBool "WIVRN_USE_NVENC" cudaSupport)
-    (lib.cmakeBool "WIVRN_USE_SYSTEMD" true)
     (lib.cmakeBool "WIVRN_USE_PIPEWIRE" true)
     (lib.cmakeBool "WIVRN_USE_PULSEAUDIO" true)
     (lib.cmakeBool "WIVRN_BUILD_CLIENT" false)
     (lib.cmakeBool "WIVRN_OPENXR_INSTALL_ABSOLUTE_RUNTIME_PATH" true)
     (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MONADO" "${finalAttrs.monado}")
+    (lib.cmakeFeature "WIVRN_BUILD_DASHBOARD" true)
+  ];
+
+    desktopItems = [
+    (makeDesktopItem {
+      name = "WiVRn Server";
+      desktopName = "WiVRn Server";
+      genericName = "WiVRn Server";
+      comment = "Play your PC VR games on a standalone headset";
+      icon = "io.github.wivrn.wivrn";
+      exec = "wivrn-dashboard";
+      type = "Application";
+      categories = [ "Network" "Game" ];
+    })
   ];
 
   passthru.updateScript = nix-update-script { };
