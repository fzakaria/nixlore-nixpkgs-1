From: "normalc" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ruffle-bin: wip: add openh264-2.4.1
Date: Mon, 13 Jan 2025 18:32:29 +0000
Message-ID: <373520.patch.aaf7f0b278eb@nixpkgs.nixlore.dev>
In-Reply-To: <373520@nixpkgs.nixlore.dev>
References: <373520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373520/commits/aaf7f0b278ebd694150629842d89f445db779196
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruffle when using openh264, will check for openh264-2.4.1.so at
runtime, if it doesn't find one, it will download it and place it in
its cache. This patch prevents that from happening.
---
 pkgs/by-name/ru/ruffle-bin/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ru/ruffle-bin/package.nix b/pkgs/by-name/ru/ruffle-bin/package.nix
index eba8c41733ed..4f6a2cf369e8 100644
--- a/pkgs/by-name/ru/ruffle-bin/package.nix
+++ b/pkgs/by-name/ru/ruffle-bin/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  fetchFromGitHub,
   wrapGAppsHook3,
   autoPatchelfHook,
   alsa-lib,
@@ -10,6 +11,7 @@
   vulkan-loader,
   xorg,
   nix-update-script,
+  openh264,
   xorgSupport ? stdenvNoCC.hostPlatform.isLinux,
 }:
 let
@@ -17,6 +19,15 @@ let
   version = "nightly-2025-01-13";
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
 
+  openh264-2-4-1 = openh264.overrideAttrs (old: {
+    src = fetchFromGitHub {
+      owner = "cisco";
+      repo = "openh264";
+      rev = "v2.4.1";
+      hash = "sha256-ai7lcGcQQqpsLGSwHkSs7YAoEfGCIbxdClO6JpGA+MI=";
+    };
+    postPatch = "";
+  });
   x86_64-linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit
       pname
@@ -46,6 +57,7 @@ let
         wayland
         libxkbcommon
         vulkan-loader
+        openh264-2-4-1
       ]
       ++ lib.optionals xorgSupport [
         xorg.libX11
