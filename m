From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.38.1 -> 0.39.1
Date: Sat, 20 Apr 2024 12:55:42 +0000
Message-ID: <304725.c2067665214@nixpkgs.nixlore.dev>
In-Reply-To: <304725@nixpkgs.nixlore.dev>
References: <304725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304725#issuecomment-2067665214
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wineee I've tried making it build the subprojects directly but the derivation fails at the linking step. Not sure what might be wrong, maybe someone has an idea.

EDIT: there seems to be an issue with the Nix build, as running `meson setup build && ninja -C build` in a devshell works fine.

```diff
diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
index 4d8747b8f66b..cc0379ce1684 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , pkg-config
 , makeWrapper
+, cmake
 , meson
 , ninja
 , binutils
@@ -23,11 +24,12 @@
 , pciutils
 , systemd
 , tomlplusplus
-, udis86-hyprland
+, udis86
+, python3
 , wayland
 , wayland-protocols
 , wayland-scanner
-, wlroots-hyprland
+, wlroots
 , xcbutilwm
 , xwayland
 , debug ? false
@@ -45,7 +47,7 @@ assert lib.assertMsg (!enableNvidiaPatches) "The option `enableNvidiaPatches` ha
 assert lib.assertMsg (!hidpiXWayland) "The option `hidpiXWayland` has been removed. Please refer https://wiki.hyprland.org/Configuring/XWayland";
 
 let
-  wlr = wlroots-hyprland.override { inherit enableXWayland; };
+  # wlr = wlroots-hyprland.override { inherit enableXWayland; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + lib.optionalString debug "-debug";
@@ -54,12 +56,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "hyprwm";
     repo = finalAttrs.pname;
     rev = "v${finalAttrs.version}";
-    hash = "sha256-piBUBQsQ8R20/lX9GMJjwdntal6yfJZMVCIi21XCZ8Y=";
+    hash = "sha256-7L5rqQRYH2iyyP5g3IdXJSlATfgnKhuYMf65E48MVKw=";
+    fetchSubmodules = true;
   };
 
   patches = [
     # make meson use the provided dependencies instead of the git submodules
-    "${finalAttrs.src}/nix/patches/meson-build.patch"
+    # "${finalAttrs.src}/nix/patches/meson-build.patch"
   ];
 
   postPatch = ''
@@ -82,6 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     meson
     ninja
+    cmake
+    python3
     pkg-config
     wayland-scanner
   ];
@@ -93,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs =
-    wlr.buildInputs ++ [
+    wlroots.buildInputs ++ udis86.buildInputs ++ [
       cairo
       git
       hyprcursor
@@ -104,13 +109,11 @@ stdenv.mkDerivation (finalAttrs: {
       libinput
       libxkbcommon
       mesa
-      udis86-hyprland
       wayland
       wayland-protocols
       pango
       pciutils
       tomlplusplus
-      wlr
     ]
     ++ lib.optionals stdenv.hostPlatform.isMusl [ libexecinfo ]
     ++ lib.optionals enableXWayland [ libxcb xcbutilwm xwayland ]
@@ -130,7 +133,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    ln -s ${wlr}/include/wlr $dev/include/hyprland/wlroots
     ${lib.optionalString wrapRuntimeDeps ''
       wrapProgram $out/bin/Hyprland \
         --suffix PATH : ${lib.makeBinPath [binutils pciutils stdenv.cc]}
@@ -145,6 +147,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.bsd3;
     maintainers = with maintainers; [ wozeparrot fufexan ];
     mainProgram = "Hyprland";
-    platforms = wlr.meta.platforms;
+    platforms = wlroots.meta.platforms;
   };
 })
```
