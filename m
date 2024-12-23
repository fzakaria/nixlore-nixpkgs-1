From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Mon, 23 Dec 2024 16:32:16 +0000
Message-ID: <367113.c2559995076@nixpkgs.nixlore.dev>
In-Reply-To: <367113@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#issuecomment-2559995076
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kolaente you seem to have disabled maintainer access to your fork, so here are the patches

qtutils fix
```diff
commit 47ad1ef537d44fab7bca52a468325655e0a2ae93
Author: Mihai Fufezan <mihai@fufexan.net>
Date:   Mon Dec 23 18:24:07 2024 +0200

    hyprland-qtutils: fix build

diff --git a/pkgs/by-name/hy/hyprland-qtutils/package.nix b/pkgs/by-name/hy/hyprland-qtutils/package.nix
index 64f674234e04..e9a6d8d29e6a 100644
--- a/pkgs/by-name/hy/hyprland-qtutils/package.nix
+++ b/pkgs/by-name/hy/hyprland-qtutils/package.nix
@@ -1,30 +1,17 @@
 {
   lib,
-  stdenv,
-  aquamarine,
-  cairo,
-  cmake,
+  gcc14Stdenv,
   fetchFromGitHub,
-  hyprcursor,
-  hyprgraphics,
-  hyprlang,
+  cmake,
+  pkg-config,
   hyprutils,
-  libinput,
-  pango,
   pciutils,
-  pixman,
-  pkg-config,
   qt6,
-  re2,
-  wayland-protocols,
-  xgboost,
-  xorg,
 }:
 let
-  inherit (lib.sources) cleanSource cleanSourceWith;
-  inherit (lib.strings) hasSuffix makeBinPath;
+  inherit (lib.strings) makeBinPath;
 in
-stdenv.mkDerivation (finalAttrs: {
+gcc14Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprland-qtutils";
   version = "0.1.1";
 
@@ -32,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "hyprwm";
     repo = "hyprland-qtutils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dj9dpVwpyTmUyVu4jtaIU39bHgVkoZjv6cgYfWyHc9E=";
+    hash = "sha256-Zp2cQOo1D7WH7ml5nV7mLyto0l19gTaWnbDb6zty1Qs=";
   };
 
   nativeBuildInputs = [
@@ -42,22 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    aquamarine
-    cairo
-    hyprcursor
-    hyprgraphics
-    hyprlang
     hyprutils
-    libinput
-    pango
-    pixman
     qt6.qtbase
     qt6.qtsvg
     qt6.qtwayland
-    re2
-    wayland-protocols
-    xgboost
-    xorg.libXcursor
   ];
 
   preFixup = ''

```
Adding qtutils to hyprland
```diff
commit c88de3ba4f6c9bd0ceb55bd231cea9516c87f2f8
Author: Mihai Fufezan <mihai@fufexan.net>
Date:   Mon Dec 23 18:29:37 2024 +0200

    hyprland: add hyprland-qtutils to runtime

diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 303063b06493..8df4e6eebb39 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -15,6 +15,7 @@
   git,
   hyprcursor,
   hyprgraphics,
+  hyprland-qtutils,
   hyprlang,
   hyprutils,
   hyprwayland-scanner,
@@ -197,6 +198,7 @@ customStdenv.mkDerivation (finalAttrs: {
         --suffix PATH : ${
           makeBinPath [
             binutils
+            hyprland-qtutils
             pciutils
             pkgconf
           ]

```
