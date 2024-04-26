From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snes9x: register preliminary support for Qt and MacOS interfaces
Date: Fri, 26 Apr 2024 12:04:09 +0000
Message-ID: <306958.patch.bfd77d6d8fce@nixpkgs.nixlore.dev>
In-Reply-To: <306958@nixpkgs.nixlore.dev>
References: <306958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306958/commits/bfd77d6d8fce3c55fd3b37654b56f6f05a14c14b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- strictDeps
- add update script
---
 pkgs/by-name/sn/snes9x/package.nix | 54 +++++++++++++++++++++++-------
 pkgs/top-level/all-packages.nix    |  6 +++-
 2 files changed, 47 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index c3d19bac383b..bb561546efde 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -21,16 +21,21 @@
   portaudio,
   pulseaudio,
   python3,
+  qt6,
   stdenv,
+  unstableGitUpdater,
   util-linuxMinimal,
+  wayland,
   wrapGAppsHook,
   zlib,
   # Boolean flags
-  withGtk ? false,
+  interface ? "x11",
 }:
 
+assert lib.elem interface [ "gtk" "qt" "x11" "macos" ];
+assert (interface == "macos") -> stdenv.isDarwin;
 stdenv.mkDerivation (finalAttrs: {
-  pname = "snes9x" + lib.optionalString withGtk "-gtk";
+  pname = "snes9x-${interface}";
   version = "1.62.3-unstable-2024-04-22";
 
   src = fetchFromGitHub {
@@ -42,12 +47,18 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    SDL2
     pkg-config
     python3
   ]
-  ++ lib.optionals withGtk [
+  ++ lib.optionals (interface == "gtk" || interface == "qt") [
     cmake
     ninja
+  ]
+  ++ lib.optionals (interface == "qt") [
+    qt6.wrapQtAppsHook
+  ]
+  ++ lib.optionals (interface == "gtk") [
     wrapGAppsHook
   ];
 
@@ -63,12 +74,16 @@ stdenv.mkDerivation (finalAttrs: {
     libselinux
     util-linuxMinimal # provides libmount
   ]
-  ++ lib.optionals (!withGtk) [
+  ++ lib.optionals (interface == "x11") [
     libpng
     libXext
     libXinerama
   ]
-  ++ lib.optionals withGtk [
+  ++ lib.optionals (interface == "qt") [
+    qt6.qtbase
+    wayland
+  ]
+  ++ lib.optionals (interface == "gtk") [
     gtkmm3
     libepoxy
     libXdmcp
@@ -78,6 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
   ];
 
+  strictDeps = true;
+
   hardeningDisable = [ "format" ];
 
   configureFlags = lib.optionals stdenv.hostPlatform.sse4_1Support [
@@ -87,11 +104,18 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-avx2"
   ];
 
-  preConfigure = ''
-    cd ${if withGtk then "gtk" else "unix"}
+  preConfigure = let
+    directory = {
+      "gtk" = "gtk";
+      "macos" = "macos";
+      "qt" = "qt";
+      "x11" = "unix";
+    }.${interface};
+  in ''
+    cd ${directory}
   '';
 
-  installPhase = lib.optionalString (!withGtk) ''
+  installPhase = lib.optionalString (interface == "x11") ''
     runHook preInstall
 
     install -Dm755 snes9x -t "$out/bin/"
@@ -102,9 +126,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = let
-    interface = if withGtk then "GTK" else "X11";
-  in
+  passthru = {
+    updateScript = unstableGitUpdater {};
+  };
+
+  meta =
     {
       homepage = "https://www.snes9x.com";
       description = "Super Nintendo Entertainment System (SNES) emulator, ${interface} version";
@@ -126,6 +152,10 @@ stdenv.mkDerivation (finalAttrs: {
         thiagokokada
       ];
       platforms = lib.platforms.unix;
-      broken = (withGtk && stdenv.isDarwin);
+      broken = (interface == "gtk" && stdenv.isDarwin)
+               # [ AndersonTorres ] qt has no native install phase
+               || (interface == "qt")
+               # [ AndersonTorres ] I don't have a Darwin machine to play with
+               || (interface == "macos");
     };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c5051bdf790..5582d5a60de7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2796,7 +2796,11 @@ with pkgs;
   simplenes = callPackage ../applications/emulators/simplenes { };
 
   snes9x-gtk = snes9x.override {
-    withGtk = true;
+    interface = "gtk";
+  };
+
+  snes9x-x11 = snes9x.override {
+    interface = "x11";
   };
 
   tamatool = callPackage ../applications/emulators/tamatool { };
