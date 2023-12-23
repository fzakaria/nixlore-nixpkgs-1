From: "Daniel Nilsson" <vq@erq.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gargoyle: 2019.1.1 -> 2023.1
Date: Sat, 23 Dec 2023 11:27:53 +0000
Message-ID: <276280.patch.b1bccd8294ad@nixpkgs.nixlore.dev>
In-Reply-To: <276280@nixpkgs.nixlore.dev>
References: <276280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276280/commits/b1bccd8294adf832affc32af8f6c39d92e26a86d
X-GitHub-Login: vq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- latest released version

- uses cmake instad of jam
---
 pkgs/games/gargoyle/darwin.sh   | 54 --------------------------
 pkgs/games/gargoyle/default.nix | 68 ++++++++-------------------------
 pkgs/top-level/all-packages.nix |  4 +-
 3 files changed, 16 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/games/gargoyle/darwin.sh

diff --git a/pkgs/games/gargoyle/darwin.sh b/pkgs/games/gargoyle/darwin.sh
deleted file mode 100644
index ed0daec4ef1f..000000000000
--- a/pkgs/games/gargoyle/darwin.sh
+++ /dev/null
@@ -1,54 +0,0 @@
-#!@shell@
-
-set -e
-
-GARGDIST=build/macosx.release
-BUNDLE=${out}/Applications/Gargoyle.app/Contents
-TERPS="
-advsys/advsys
-agility/agility
-alan2/alan2
-alan3/alan3
-bocfel/bocfel
-frotz/frotz
-garglk/gargoyle
-geas/geas
-git/git
-glulxe/glulxe
-hugo/hugo
-jacl/jacl
-level9/level9
-magnetic/magnetic
-nitfol/nitfol
-scare/scare
-scott/scott
-tads/tadsr
-"
-
-mkdir -p $BUNDLE/MacOS
-mkdir -p $BUNDLE/Frameworks
-mkdir -p $BUNDLE/Resources
-mkdir -p $BUNDLE/PlugIns
-
-install_name_tool -id @executable_path/../Frameworks/libgarglk.dylib $GARGDIST/garglk/libgarglk.dylib
-for file in $TERPS
-do
-install_name_tool -change @executable_path/libgarglk.dylib @executable_path/../Frameworks/libgarglk.dylib $GARGDIST/$file || true
-cp -f $GARGDIST/$file $BUNDLE/PlugIns
-done
-
-cp -f garglk/launcher.plist $BUNDLE/Info.plist
-cp -f $GARGDIST/garglk/gargoyle $BUNDLE/MacOS/Gargoyle
-cp -f $GARGDIST/garglk/libgarglk.dylib $BUNDLE/Frameworks
-cp -f $GARGDIST/garglk/libgarglk.dylib $BUNDLE/PlugIns
-cp -f garglk/launchmac.nib $BUNDLE/Resources/MainMenu.nib
-cp -f garglk/garglk.ini $BUNDLE/Resources
-cp -f garglk/*.icns $BUNDLE/Resources
-cp -f licenses/* $BUNDLE/Resources
-
-mkdir $BUNDLE/Resources/Fonts
-cp fonts/LiberationMono*.ttf $BUNDLE/Resources/Fonts
-cp fonts/LinLibertine*.otf $BUNDLE/Resources/Fonts
-
-mkdir -p ${out}/bin
-ln -s $BUNDLE/MacOS/Gargoyle ${out}/bin/gargoyle
diff --git a/pkgs/games/gargoyle/default.nix b/pkgs/games/gargoyle/default.nix
index 9be95457b41c..23d35c8031a9 100644
--- a/pkgs/games/gargoyle/default.nix
+++ b/pkgs/games/gargoyle/default.nix
@@ -1,72 +1,34 @@
-{ lib, stdenv, fetchFromGitHub, substituteAll, jam, cctools, pkg-config
-, SDL, SDL_mixer, SDL_sound, gtk2, libvorbis, smpeg }:
-
-let
-
-  jamenv = ''
-    unset AR
-  '' + (if stdenv.isDarwin then ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${lib.getDev SDL}/include/SDL"
-    export GARGLKINI="$out/Applications/Gargoyle.app/Contents/Resources/garglk.ini"
-  '' else ''
-    export NIX_LDFLAGS="$NIX_LDFLAGS -rpath $out/libexec/gargoyle"
-    export DESTDIR="$out"
-    export _BINDIR=libexec/gargoyle
-    export _APPDIR=libexec/gargoyle
-    export _LIBDIR=libexec/gargoyle
-    export GARGLKINI="$out/etc/garglk.ini"
-  '');
-
-in
+{ lib, fetchFromGitHub, stdenv, cmake, pkg-config
+, SDL2, SDL2_mixer, fmt, freetype, libjpeg_turbo
+, qt5, libsndfile
+}:
 
 stdenv.mkDerivation rec {
   pname = "gargoyle";
-  version = "2019.1.1";
+  version = "2023.1";
+
+  allowSubstitutes = false;
 
   src = fetchFromGitHub {
     owner = "garglk";
     repo = "garglk";
     rev = version;
-    sha256 = "0w54avmbp4i4zps2rb4acmpa641s6wvwbrln4vbdhcz97fx48nzz";
+    sha256 = "sha256-XsN5FXWJb3DSOjipxr/HW9R7QS+7iEaITERTrbGEMwA=";
   };
 
-  nativeBuildInputs = [ jam pkg-config ] ++ lib.optional stdenv.isDarwin cctools;
+  nativeBuildInputs = [ cmake qt5.wrapQtAppsHook pkg-config ];
 
-  buildInputs = [ SDL SDL_mixer SDL_sound gtk2 ]
-    ++ lib.optionals stdenv.isDarwin [ smpeg libvorbis ];
+  buildInputs = [
+    SDL2 SDL2_mixer fmt freetype libjpeg_turbo qt5.qtbase libsndfile
+  ];
 
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: build/linux.release/alan3/Location.o:(.bss+0x0): multiple definition of
-  #     `logFile'; build/linux.release/alan3/act.o:(.bss+0x0): first defined here
-  # TODO: drop once updated to 2022.1 or later.
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  buildPhase = jamenv + "jam -j$NIX_BUILD_CORES";
-
-  installPhase =
-  if stdenv.isDarwin then
-  (substituteAll {
-    inherit (stdenv) shell;
-    isExecutable = true;
-    src = ./darwin.sh;
-  })
-  else jamenv + ''
-    jam -j$NIX_BUILD_CORES install
-    mkdir -p "$out/bin"
-    ln -s ../libexec/gargoyle/gargoyle "$out/bin"
-    mkdir -p "$out/etc"
-    cp garglk/garglk.ini "$out/etc"
-    mkdir -p "$out/share/applications"
-    cp garglk/gargoyle.desktop "$out/share/applications"
-    mkdir -p "$out/share/icons/hicolor/32x32/apps"
-    cp garglk/gargoyle-house.png "$out/share/icons/hicolor/32x32/apps"
+  preFixup = ''
+    sed 's/\/\//\//g' -i $out/lib/pkgconfig/garglk.pc
   '';
 
-  enableParallelBuilding = true;
-
   meta = with lib; {
     broken = stdenv.isDarwin;
-    homepage = "http://ccxvii.net/gargoyle/";
+    homepage = "https://ccxvii.net/gargoyle/";
     license = licenses.gpl2Plus;
     description = "Interactive fiction interpreter GUI";
     platforms = platforms.unix;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e050f3da42d..384ad4261074 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37818,9 +37818,7 @@ with pkgs;
 
   garden-of-coloured-lights = callPackage ../games/garden-of-coloured-lights { allegro = allegro4; };
 
-  gargoyle = callPackage ../games/gargoyle {
-    inherit (darwin) cctools;
-  };
+  gargoyle = callPackage ../games/gargoyle { };
 
   gav = callPackage ../games/gav { };
 
