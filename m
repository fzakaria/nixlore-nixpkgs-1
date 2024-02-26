From: "Jim Fowler" <fowler@math.osu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update version of gargoyle which now depends on qt5
Date: Mon, 26 Feb 2024 17:29:58 +0000
Message-ID: <291614.patch.1d2ae60bc8e3@nixpkgs.nixlore.dev>
In-Reply-To: <291614@nixpkgs.nixlore.dev>
References: <291614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291614/commits/1d2ae60bc8e39b51adcb975c04feda6010401b7a
X-GitHub-Login: kisonecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gargoyle/darwin.sh   | 54 ------------------------------
 pkgs/games/gargoyle/default.nix | 58 ++++-----------------------------
 pkgs/top-level/all-packages.nix |  4 +--
 3 files changed, 7 insertions(+), 109 deletions(-)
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
index 9be95457b41c..43c0ce78c047 100644
--- a/pkgs/games/gargoyle/default.nix
+++ b/pkgs/games/gargoyle/default.nix
@@ -1,66 +1,20 @@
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
+{ lib, stdenv, fetchFromGitHub, cmake, qtbase, wrapQtAppsHook,
+  pkg-config, SDL2, SDL2_mixer }:
 
 stdenv.mkDerivation rec {
   pname = "gargoyle";
-  version = "2019.1.1";
+  version = "ce4c985a03553321fe7470621f32443e0eb118c4";
 
   src = fetchFromGitHub {
     owner = "garglk";
     repo = "garglk";
     rev = version;
-    sha256 = "0w54avmbp4i4zps2rb4acmpa641s6wvwbrln4vbdhcz97fx48nzz";
+    sha256 = "sha256-fAW4dsuHnMhFJXqpgUhlYaMey9RWVi/AsMyEAN1IMKc=";
   };
 
-  nativeBuildInputs = [ jam pkg-config ] ++ lib.optional stdenv.isDarwin cctools;
-
-  buildInputs = [ SDL SDL_mixer SDL_sound gtk2 ]
-    ++ lib.optionals stdenv.isDarwin [ smpeg libvorbis ];
-
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: build/linux.release/alan3/Location.o:(.bss+0x0): multiple definition of
-  #     `logFile'; build/linux.release/alan3/act.o:(.bss+0x0): first defined here
-  # TODO: drop once updated to 2022.1 or later.
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  buildPhase = jamenv + "jam -j$NIX_BUILD_CORES";
+  nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ];
 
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
-  '';
+  buildInputs = [ qtbase SDL2 SDL2_mixer ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6387c06fa33b..c4a53397ff98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37486,9 +37486,7 @@ with pkgs;
 
   garden-of-coloured-lights = callPackage ../games/garden-of-coloured-lights { allegro = allegro4; };
 
-  gargoyle = callPackage ../games/gargoyle {
-    inherit (darwin) cctools;
-  };
+  gargoyle = libsForQt5.callPackage ../games/gargoyle { };
 
   gav = callPackage ../games/gav { };
 
