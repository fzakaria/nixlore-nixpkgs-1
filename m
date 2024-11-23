From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] retroarch-bare: add passthru.wrapper, refactor derivation to use it
Date: Sat, 23 Nov 2024 11:44:53 +0000
Message-ID: <358405.patch.bc078e1e31f0@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405/commits/bc078e1e31f041f3a43985a0d9352d128eba0421
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/default.nix           | 46 +++++++++++++++----
 .../emulators/retroarch/wrapper.nix           | 17 +++----
 pkgs/top-level/all-packages.nix               | 17 ++-----
 3 files changed, 50 insertions(+), 30 deletions(-)

diff --git a/pkgs/applications/emulators/retroarch/default.nix b/pkgs/applications/emulators/retroarch/default.nix
index 0b9863f54a50..96696f8659d8 100644
--- a/pkgs/applications/emulators/retroarch/default.nix
+++ b/pkgs/applications/emulators/retroarch/default.nix
@@ -1,11 +1,7 @@
 {
   lib,
   stdenv,
-  nixosTests,
-  enableNvidiaCgToolkit ? false,
-  withGamemode ? stdenv.hostPlatform.isLinux,
-  withVulkan ? stdenv.hostPlatform.isLinux,
-  withWayland ? stdenv.hostPlatform.isLinux,
+  # deps
   alsa-lib,
   dbus,
   fetchFromGitHub,
@@ -28,18 +24,30 @@
   makeWrapper,
   mbedtls_2,
   mesa,
+  nixosTests,
   nvidia_cg_toolkit,
   pkg-config,
   python3,
-  qtbase,
+  qt5,
   SDL2,
   spirv-tools,
   udev,
   vulkan-loader,
   wayland,
   wayland-scanner,
-  wrapQtAppsHook,
   zlib,
+  # wrapper deps
+  libretro-core-info,
+  retroarch-assets,
+  retroarch-bare,
+  retroarch-joypad-autoconfig,
+  runCommand,
+  symlinkJoin,
+  # params
+  enableNvidiaCgToolkit ? false,
+  withGamemode ? stdenv.hostPlatform.isLinux,
+  withVulkan ? stdenv.hostPlatform.isLinux,
+  withWayland ? stdenv.hostPlatform.isLinux,
 }:
 
 let
@@ -60,7 +68,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-    wrapQtAppsHook
+    qt5.wrapQtAppsHook
   ] ++ lib.optional withWayland wayland ++ lib.optional (runtimeLibs != [ ]) makeWrapper;
 
   buildInputs =
@@ -73,7 +81,7 @@ stdenv.mkDerivation rec {
       libxml2
       mbedtls_2
       python3
-      qtbase
+      qt5.qtbase
       SDL2
       spirv-tools
       zlib
@@ -137,6 +145,26 @@ stdenv.mkDerivation rec {
     updateScript = gitUpdater {
       rev-prefix = "v";
     };
+    wrapper =
+      {
+        cores ? [ ],
+        settings ? { },
+      }:
+      import ./wrapper.nix {
+        inherit
+          lib
+          makeWrapper
+          retroarch-bare
+          runCommand
+          symlinkJoin
+          cores
+          ;
+        settings = {
+          assets_directory = "${retroarch-assets}/share/retroarch/assets";
+          joypad_autoconfig_dir = "${retroarch-joypad-autoconfig}/share/libretro/autoconfig";
+          libretro_info_path = "${libretro-core-info}/share/retroarch/cores";
+        } // settings;
+      };
   };
 
   meta = with lib; {
diff --git a/pkgs/applications/emulators/retroarch/wrapper.nix b/pkgs/applications/emulators/retroarch/wrapper.nix
index 0aa608174a64..bdfaabcfbfc8 100644
--- a/pkgs/applications/emulators/retroarch/wrapper.nix
+++ b/pkgs/applications/emulators/retroarch/wrapper.nix
@@ -1,9 +1,9 @@
 {
   lib,
   makeWrapper,
-  retroarch,
-  symlinkJoin,
+  retroarch-bare,
   runCommand,
+  symlinkJoin,
   cores ? [ ],
   settings ? { },
 }:
@@ -36,15 +36,15 @@ let
   );
 in
 symlinkJoin {
-  name = "retroarch-with-cores-${lib.getVersion retroarch}";
+  name = "retroarch-with-cores-${lib.getVersion retroarch-bare}";
 
-  paths = [ retroarch ] ++ cores;
+  paths = [ retroarch-bare ] ++ cores;
 
   nativeBuildInputs = [ makeWrapper ];
 
   passthru = {
     inherit cores;
-    unwrapped = retroarch;
+    unwrapped = retroarch-bare;
   };
 
   postBuild = ''
@@ -55,15 +55,17 @@ symlinkJoin {
     wrapProgram $out/bin/retroarch ${wrapperArgs}
   '';
 
-  meta = with retroarch.meta; {
-    inherit
+  meta = {
+    inherit (retroarch-bare.meta)
       changelog
       description
       homepage
       license
+      mainProgram
       maintainers
       platforms
       ;
+
     longDescription =
       ''
         RetroArch is the reference frontend for the libretro API.
@@ -71,6 +73,5 @@ symlinkJoin {
       + lib.optionalString (cores != [ ]) ''
         The following cores are included: ${lib.concatStringsSep ", " (map (c: c.core) cores)}
       '';
-    mainProgram = "retroarch";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9e2dacb6ae1..339703815acc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1454,27 +1454,18 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS/RETROARCH
 
-  retroarchBare = qt5.callPackage ../applications/emulators/retroarch { };
+  retroarch-bare = qt5.callPackage ../applications/emulators/retroarch { };
 
-  retroarchFull = retroarch.override {
+  retroarch-full = wrapRetroArch {
     cores = builtins.filter
       # Remove cores not supported on platform
       (c: c ? libretroCore && (lib.meta.availableOn stdenv.hostPlatform c))
       (builtins.attrValues libretro);
   };
 
-  wrapRetroArch = { retroarch, settings ? {} }:
-    callPackage ../applications/emulators/retroarch/wrapper.nix
-      { inherit retroarch settings; };
+  wrapRetroArch = retroarch-bare.wrapper;
 
-  retroarch = wrapRetroArch {
-    retroarch = retroarchBare;
-    settings = {
-      assets_directory = "${retroarch-assets}/share/retroarch/assets";
-      joypad_autoconfig_dir = "${retroarch-joypad-autoconfig}/share/libretro/autoconfig";
-      libretro_info_path = "${libretro-core-info}/share/retroarch/cores";
-    };
-  };
+  retroarch = retroarch-bare.wrapper;
 
   libretro = recurseIntoAttrs (callPackage ../applications/emulators/retroarch/cores.nix { });
 
