From: "Illia Bobyr" <illia.bobyr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: construct derivation on unsupported systems
Date: Tue, 05 Mar 2024 07:33:22 +0000
Message-ID: <293422.patch.4dc2cc7805f1@nixpkgs.nixlore.dev>
In-Reply-To: <293422@nixpkgs.nixlore.dev>
References: <293422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293422/commits/4dc2cc7805f1eb5db8b00696a9c9b09d047da1ec
X-GitHub-Login: illia-bobyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be better to construct the derivation even on unsupported systems.
For example, OfBorg and nixpkgs CI automation are confused when a package derivation can not be queried for the package `name`.

`mkDerivation` will show an appropriate error message if it is evaluated on an unsupported platform.
The list of supported platforms is already specified in `meta.platforms`, which provides an excellent error message.

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 pkgs/by-name/zo/zoom-us/package.nix | 53 ++++++++++++++---------------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index a3b6df3faa43..888531b32e53 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -50,18 +50,18 @@
   # This list can be overridden to add in extra packages
   # that are independent of the underlying package attrset
   targetPkgsFixed ? [ ],
-
 }:
 
 let
   inherit (stdenv.hostPlatform) system;
 
-  # Zoom versions are released at different times for each platform
-  # and often with different versions. We write them on three lines
-  # like this (rather than using {}) so that the updater script can
+  # Zoom versions are released at different times per platform and often with different versions.
+  # We write them on three lines like this (rather than using {}) so that the updater script can
   # find where to edit them.
   versions.aarch64-darwin = "6.5.7.60598";
   versions.x86_64-darwin = "6.5.7.60598";
+
+  # This is the fallback version so that evaluation can produce a meaningful result.
   versions.x86_64-linux = "6.5.7.3298";
 
   srcs = {
@@ -82,9 +82,9 @@ let
 
   unpacked = stdenv.mkDerivation {
     pname = "zoom";
-    version = versions.${system} or "";
+    version = versions.${system} or versions.x86_64-linux;
 
-    src = srcs.${system};
+    src = srcs.${system} or srcs.x86_64-linux;
 
     dontUnpack = stdenv.hostPlatform.isLinux;
     unpackPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -112,26 +112,26 @@ let
       cpio
     ];
 
-    installPhase = ''
-      runHook preInstall
-      ${
-        rec {
-          aarch64-darwin = ''
+    installPhase =
+      ''
+        runHook preInstall
+      ''
+      + (
+        if stdenv.hostPlatform.isDarwin then
+          ''
             mkdir -p $out/Applications
             cp -R zoom.us.app $out/Applications/
-          '';
-          # darwin steps same on both architectures
-          x86_64-darwin = aarch64-darwin;
-          x86_64-linux = ''
+          ''
+        else
+          ''
             mkdir $out
             tar -C $out -xf $src
             mv $out/usr/* $out/
-          '';
-        }
-        .${system}
-      }
-      runHook postInstall
-    '';
+          ''
+      )
+      + ''
+        runHook postInstall
+      '';
 
     postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
       makeWrapper $out/Applications/zoom.us.app/Contents/MacOS/zoom.us $out/bin/zoom
@@ -238,13 +238,10 @@ in
 if !stdenv.hostPlatform.isLinux then
   unpacked
 else
-  # We add the `unpacked` zoom archive to the FHS env
-  # and also bind-mount its `/opt` directory.
-  # This should assist Zoom in finding all its
-  # files in the places where it expects them to be.
+  # We add the `unpacked` zoom archive to the FHS env and also bind-mount its `/opt` directory.
+  # This should assist Zoom in finding all its files in the places where it expects them to be.
   buildFHSEnv {
-    pname = "zoom"; # Will also be the program's name!
-    version = versions.${system} or "";
+    inherit (unpacked) pname version;
 
     targetPkgs = pkgs: (linuxGetDependencies pkgs) ++ [ unpacked ];
     extraBwrapArgs = [ "--ro-bind ${unpacked}/opt /opt" ];
@@ -256,7 +253,7 @@ else
           $out/share/applications/Zoom.desktop \
           --replace-fail Exec={/usr/bin/,}zoom
 
-      # Backwards compatibility: we used to call it zoom-us
+      # Backwards compatibility: we also call it zoom-us
       ln -s $out/bin/{zoom,zoom-us}
     '';
 
