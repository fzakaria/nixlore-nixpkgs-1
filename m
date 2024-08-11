From: "Reikimann" <cbirkmand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat: Added option to disable the Wayland wrapper
Date: Sun, 11 Aug 2024 13:37:47 +0000
Message-ID: <333906.patch.a2c47d520f8b@nixpkgs.nixlore.dev>
In-Reply-To: <333906@nixpkgs.nixlore.dev>
References: <333906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333906/commits/a2c47d520f8bc09cb36cf963dc36e40e6113d09b
X-GitHub-Login: Reikimann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attribute set argument `enableWayland` added defaulting to
true, meaning no change for existing users.
This option is added to allow Anytype launcing in X11
environments. Setting the option to false circumvents Nvidia
pascal card issues with EGL drivers.
---
 pkgs/by-name/an/anytype/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 1f315abd6461..2113996615d2 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -1,4 +1,10 @@
-{ lib, fetchurl, appimageTools, makeWrapper }:
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+  enableWayland ? true,
+}:
 
 let
   pname = "anytype";
@@ -10,7 +16,8 @@ let
     hash = "sha256-4Tz080lNQXqTq+LEax4fYV27/DDSRUalpkO46KZ1ay8=";
   };
   appimageContents = appimageTools.extractType2 { inherit name src; };
-in appimageTools.wrapType2 {
+in
+appimageTools.wrapType2 {
   inherit name src;
 
   extraPkgs = pkgs: [ pkgs.libsecret ];
@@ -18,8 +25,15 @@ in appimageTools.wrapType2 {
   extraInstallCommands = ''
     mv $out/bin/${name} $out/bin/${pname}
     source "${makeWrapper}/nix-support/setup-hook"
-    wrapProgram $out/bin/${pname} \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+    ${
+      if enableWayland then
+        ''
+          wrapProgram $out/bin/${pname} \
+            --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+        ''
+      else
+        ""
+    }
     install -m 444 -D ${appimageContents}/anytype.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/anytype.desktop \
       --replace 'Exec=AppRun' 'Exec=${pname}'
