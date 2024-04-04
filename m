From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: fix ANGLE vulkan backend on NixOS
Date: Thu, 04 Apr 2024 19:59:46 +0000
Message-ID: <293063.rc1552350223@nixpkgs.nixlore.dev>
In-Reply-To: <293063.rc1550751629@nixpkgs.nixlore.dev>
References: <293063@nixpkgs.nixlore.dev> <293063.rc1550751629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293063#discussion_r1552350223
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix

Hmm I see. I mean something like this (very hacky, please don't copy, just so you get the idea):

```diff
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 9da0f725ed56..375df59a5fcf 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -1,4 +1,4 @@
-{ newScope, config, stdenv, fetchurl, makeWrapper
+{ newScope, config, stdenv, fetchurl, makeWrapper, vulkan-loader
 , buildPackages
 , ed, gnugrep, coreutils, xdg-utils
 , glib, gtk3, gtk4, gnome, gsettings-desktop-schemas, gn, fetchgit
@@ -161,7 +161,15 @@ let
         chmod u+w $out/libexec/chromium
         cp -a ${widevineCdm}/WidevineCdm $out/libexec/chromium/
       ''
-    else browser;
+    else runCommand (browser.name + "-vulkan") { version = browser.version; } ''
+        mkdir -p $out
+        cp -a ${browser}/* $out/
+        chmod u+w $out/libexec/chromium
+
+        rm $out/libexec/chromium/libvulkan.so.1
+
+        ln -s -t "$out/libexec/chromium" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
+      '';
 
 in stdenv.mkDerivation {
   pname = lib.optionalString ungoogled "ungoogled-"
@@ -187,7 +195,7 @@ in stdenv.mkDerivation {
 
   buildCommand = let
     browserBinary = "${chromiumWV}/libexec/chromium/chromium";
-    libPath = lib.makeLibraryPath [ libva pipewire wayland gtk3 gtk4 libkrb5 ];
+    libPath = lib.makeLibraryPath [ libva pipewire wayland gtk3 gtk4 libkrb5 vulkan-loader ];
 
   in with lib; ''
     mkdir -p "$out/bin"
```
