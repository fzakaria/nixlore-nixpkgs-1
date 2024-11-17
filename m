From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] juce: reformat
Date: Sun, 17 Nov 2024 17:27:36 +0000
Message-ID: <356771.patch.e307440e58d0@nixpkgs.nixlore.dev>
In-Reply-To: <356771@nixpkgs.nixlore.dev>
References: <356771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356771/commits/e307440e58d0ae7feeec3571c206cbdc29c73e91
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/juce/default.nix | 69 ++++++++++++++------------
 1 file changed, 38 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
index 476913f0e7ca..3226da00d1ef 100644
--- a/pkgs/development/misc/juce/default.nix
+++ b/pkgs/development/misc/juce/default.nix
@@ -1,21 +1,22 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
 
-# Native build inputs
-, cmake
-, pkg-config
-, makeWrapper
+  # Native build inputs
+  cmake,
+  pkg-config,
+  makeWrapper,
 
-# Dependencies
-, alsa-lib
-, freetype
-, curl
-, libglvnd
-, webkitgtk_4_0
-, pcre
-, darwin
+  # Dependencies
+  alsa-lib,
+  freetype,
+  curl,
+  libglvnd,
+  webkitgtk_4_0,
+  pcre,
+  darwin,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,20 +44,23 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = [
-    freetype # libfreetype.so
-    curl # libcurl.so
-    (lib.getLib stdenv.cc.cc) # libstdc++.so libgcc_s.so
-    pcre # libpcre2.pc
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib # libasound.so
-    libglvnd # libGL.so
-    webkitgtk_4_0 # webkit2gtk-4.0
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Cocoa
-    darwin.apple_sdk.frameworks.MetalKit
-    darwin.apple_sdk.frameworks.WebKit
-  ];
+  buildInputs =
+    [
+      freetype # libfreetype.so
+      curl # libcurl.so
+      (lib.getLib stdenv.cc.cc) # libstdc++.so libgcc_s.so
+      pcre # libpcre2.pc
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib # libasound.so
+      libglvnd # libGL.so
+      webkitgtk_4_0 # webkit2gtk-4.0
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Cocoa
+      darwin.apple_sdk.frameworks.MetalKit
+      darwin.apple_sdk.frameworks.WebKit
+    ];
 
   meta = with lib; {
     description = "Cross-platform C++ application framework";
@@ -64,7 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = "JUCE is an open-source cross-platform C++ application framework for desktop and mobile applications, including VST, VST3, AU, AUv3, RTAS and AAX audio plug-ins";
     homepage = "https://github.com/juce-framework/JUCE";
     changelog = "https://github.com/juce-framework/JUCE/blob/${finalAttrs.version}/CHANGE_LIST.md";
-    license = with licenses; [ isc gpl3Plus ];
+    license = with licenses; [
+      isc
+      gpl3Plus
+    ];
     maintainers = with maintainers; [ kashw2 ];
     platforms = platforms.all;
   };
