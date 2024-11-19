From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/93] libretro: make it a scope
Date: Tue, 19 Nov 2024 11:22:19 +0000
Message-ID: <357228.patch.205b85c7dee8@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/205b85c7dee809b1880cf3400ff577e55d96a8ce
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/retroarch/cores.nix | 17 +++++++----------
 .../emulators/retroarch/mkLibretroCore.nix      |  6 +++---
 pkgs/top-level/all-packages.nix                 |  9 +++------
 3 files changed, 13 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index f30d55ee4395..b113dbd9f666 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -1,4 +1,5 @@
 { lib
+, newScope
 , stdenv
 , gcc12Stdenv
 , alsa-lib
@@ -30,7 +31,6 @@
 , libxml2
 , libxmp
 , libzip
-, makeWrapper
 , mpg123
 , nasm
 , openssl
@@ -40,7 +40,6 @@
 , pkg-config
 , portaudio
 , python3
-, retroarch
 , sfml
 , snappy
 , speexdsp
@@ -49,7 +48,6 @@
 , xorg
 , xxd
 , xz
-, zlib
 }:
 
 let
@@ -67,7 +65,8 @@ let
     fetcherFn src;
 
   getCoreVersion = repo: (getCore repo).version;
-
+in
+lib.makeScope newScope (self: rec {
   mkLibretroCore =
     # Sometimes core name != repo name, so you may need to set them differently
     # when necessary:
@@ -82,12 +81,10 @@ let
     , version ? (getCoreVersion repo)
     , ...
     }@args:
-    import ./mkLibretroCore.nix ({
-      inherit lib stdenv core repo src version makeWrapper retroarch zlib;
+    self.callPackage ./mkLibretroCore.nix ({
+      inherit core repo src version;
+      retroarch = self.retroarchBare;
     } // args);
-in
-{
-  inherit mkLibretroCore;
 
   atari800 = mkLibretroCore {
     core = "atari800";
@@ -1168,4 +1165,4 @@ in
       license = lib.licenses.gpl2Only;
     };
   };
-}
+})
diff --git a/pkgs/applications/emulators/retroarch/mkLibretroCore.nix b/pkgs/applications/emulators/retroarch/mkLibretroCore.nix
index bf933bf70159..1d4a6ade42d3 100644
--- a/pkgs/applications/emulators/retroarch/mkLibretroCore.nix
+++ b/pkgs/applications/emulators/retroarch/mkLibretroCore.nix
@@ -3,7 +3,7 @@
 , core
 , repo
 , makeWrapper
-, retroarch
+, retroarchBare
 , zlib
 , makefile ? "Makefile.libretro"
 , extraBuildInputs ? [ ]
@@ -63,7 +63,7 @@ stdenv.mkDerivation ({
     runHook preInstall
 
     install -Dt ${coreDir} ${coreFilename}
-    makeWrapper ${retroarch}/bin/retroarch $out/bin/${mainProgram} \
+    makeWrapper ${retroarchBare}/bin/retroarch $out/bin/${mainProgram} \
       --add-flags "-L ${coreDir}/${coreFilename}"
 
     runHook postInstall
@@ -78,7 +78,7 @@ stdenv.mkDerivation ({
 
   meta = with lib; {
     inherit mainProgram;
-    inherit (retroarch.meta) platforms;
+    inherit (retroarchBare.meta) platforms;
     homepage = "https://www.libretro.com/";
     maintainers = with maintainers; teams.libretro.members ++ [ hrdinka ];
   } // (args.meta or { });
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3aa1e178d9e..a0d1954f1a1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1480,12 +1480,7 @@ with pkgs;
 
   retroarch-joypad-autoconfig = callPackage ../applications/emulators/retroarch/retroarch-joypad-autoconfig.nix { };
 
-  libretranslate = with python3.pkgs; toPythonApplication libretranslate;
-
-  libretro = recurseIntoAttrs
-    (callPackage ../applications/emulators/retroarch/cores.nix {
-      retroarch = retroarchBare;
-    });
+  libretro = recurseIntoAttrs (callPackage ../applications/emulators/retroarch/cores.nix { });
 
   libretro-core-info = callPackage ../applications/emulators/retroarch/libretro-core-info.nix { };
 
@@ -10020,6 +10015,8 @@ with pkgs;
     python = python3;
   };
 
+  libretranslate = with python3.pkgs; toPythonApplication libretranslate;
+
   librsb = callPackage ../development/libraries/librsb {
     # Taken from https://build.opensuse.org/package/view_file/science/librsb/librsb.spec
     memHierarchy = "L3:16/64/8192K,L2:16/64/2048K,L1:8/64/16K";
