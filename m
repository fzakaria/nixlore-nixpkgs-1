From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Sat, 14 Sep 2024 13:05:39 +0000
Message-ID: <326699.rc1759733631@nixpkgs.nixlore.dev>
In-Reply-To: <326699.rc1759407216@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev> <326699.rc1759407216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#discussion_r1759733631
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      xorg.libX11
> +      xorg.libXcursor
> +      xorg.libXext
> +      xorg.libXfixes
> +      xorg.libXi
> +      xorg.libXrandr
> +    ]
> +    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Cocoa ]);

I'm not sure if this is the best way of doing this, but I managed to build it on x86_64-darwin with the following:
```patch
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index eafb252d4baa..2b272e0a994a 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  overrideSDK,
   fetchFromGitHub,
   alsa-lib,
   cmake,
@@ -23,7 +24,14 @@
   wayland,
   xorg,
 }:
-stdenv.mkDerivation (finalAttrs: {
+let
+  stdenv' =
+    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64 then
+      overrideSDK stdenv "11.0"
+    else
+      stdenv;
+in
+stdenv'.mkDerivation (finalAttrs: {
   pname = "sdl3";
   version = "3.1.2-unstable-2024-08-01";
 
@@ -53,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs =
-    lib.optionals stdenv.isLinux [
+    lib.optionals stdenv'.isLinux [
       alsa-lib
       dbus
       fcitx5
@@ -79,7 +87,12 @@ stdenv.mkDerivation (finalAttrs: {
       xorg.libXi
       xorg.libXrandr
     ]
-    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Cocoa ]);
+    ++ lib.optionals stdenv'.isDarwin (with darwin.apple_sdk; [
+      frameworks.AVFoundation
+      frameworks.Cocoa
+      frameworks.ForceFeedback
+      libs.xpc
+    ]);
 
   passthru = {
     tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
```
