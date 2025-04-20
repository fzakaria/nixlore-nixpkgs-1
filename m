From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gargoyle: 2019.1.1 -> 2023.1
Date: Sun, 20 Apr 2025 21:24:45 +0000
Message-ID: <400391.patch.e5ae91409174@nixpkgs.nixlore.dev>
In-Reply-To: <400391@nixpkgs.nixlore.dev>
References: <400391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400391/commits/e5ae91409174b1db34fad7b8ad844a4177c27a32
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gargoyle/darwin.sh   |  54 -----------
 pkgs/by-name/ga/gargoyle/package.nix | 131 +++++++++++----------------
 2 files changed, 55 insertions(+), 130 deletions(-)
 delete mode 100644 pkgs/by-name/ga/gargoyle/darwin.sh

diff --git a/pkgs/by-name/ga/gargoyle/darwin.sh b/pkgs/by-name/ga/gargoyle/darwin.sh
deleted file mode 100644
index ed0daec4ef1f..000000000000
--- a/pkgs/by-name/ga/gargoyle/darwin.sh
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
diff --git a/pkgs/by-name/ga/gargoyle/package.nix b/pkgs/by-name/ga/gargoyle/package.nix
index 7fb5dd5eb010..017bd76d7c18 100644
--- a/pkgs/by-name/ga/gargoyle/package.nix
+++ b/pkgs/by-name/ga/gargoyle/package.nix
@@ -2,104 +2,83 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  replaceVarsWith,
-  jam,
-  cctools,
+  fetchDebianPatch,
+  cmake,
   pkg-config,
-  SDL,
-  SDL_mixer,
-  SDL_sound,
-  gtk2,
+  fluidsynth,
+  fmt,
+  freetype,
+  libjpeg,
+  libopenmpt,
+  libpng,
+  libsndfile,
   libvorbis,
-  smpeg,
+  mpg123,
+  qt6,
 }:
 
-let
-
-  jamenv =
-    ''
-      unset AR
-    ''
-    + (
-      if stdenv.hostPlatform.isDarwin then
-        ''
-          export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${lib.getDev SDL}/include/SDL"
-          export GARGLKINI="$out/Applications/Gargoyle.app/Contents/Resources/garglk.ini"
-        ''
-      else
-        ''
-          export NIX_LDFLAGS="$NIX_LDFLAGS -rpath $out/libexec/gargoyle"
-          export DESTDIR="$out"
-          export _BINDIR=libexec/gargoyle
-          export _APPDIR=libexec/gargoyle
-          export _LIBDIR=libexec/gargoyle
-          export GARGLKINI="$out/etc/garglk.ini"
-        ''
-    );
-
-in
-
 stdenv.mkDerivation rec {
   pname = "gargoyle";
-  version = "2019.1.1";
+  version = "2023.1";
 
   src = fetchFromGitHub {
     owner = "garglk";
     repo = "garglk";
-    rev = version;
-    sha256 = "0w54avmbp4i4zps2rb4acmpa641s6wvwbrln4vbdhcz97fx48nzz";
+    tag = version;
+    hash = "sha256-XsN5FXWJb3DSOjipxr/HW9R7QS+7iEaITERTrbGEMwA=";
   };
 
+  patches = [
+    (fetchDebianPatch {
+      pname = "gargoyle-free";
+      version = "2023.1+dfsg";
+      debianRevision = "4";
+      patch = "ftbfs_gcc14.patch";
+      hash = "sha256-eMx/RlUpq5Ez+1L8VZo40Y3h2ZKkqiQEmKTlkZRMXnI=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace garglk/garglk.pc.in \
+      --replace "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
+      --replace "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
+  '';
+
   nativeBuildInputs = [
-    jam
+    cmake
     pkg-config
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin cctools;
+    qt6.wrapQtAppsHook
+  ];
 
   buildInputs =
     [
-      SDL
-      SDL_mixer
-      SDL_sound
-      gtk2
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      smpeg
+      fluidsynth
+      fmt
+      freetype
+      libjpeg
+      libopenmpt
+      libpng
+      libsndfile
       libvorbis
+      mpg123
+      qt6.qtbase
+      qt6.qtmultimedia
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      qt6.qtwayland
     ];
 
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: build/linux.release/alan3/Location.o:(.bss+0x0): multiple definition of
-  #     `logFile'; build/linux.release/alan3/act.o:(.bss+0x0): first defined here
-  # TODO: drop once updated to 2022.1 or later.
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  buildPhase = jamenv + "jam -j$NIX_BUILD_CORES";
-
-  installPhase =
-    if stdenv.hostPlatform.isDarwin then
-      (replaceVarsWith {
-        replacements = { inherit (stdenv) shell; };
-        isExecutable = true;
-        src = ./darwin.sh;
-      })
-    else
-      jamenv
-      + ''
-        jam -j$NIX_BUILD_CORES install
-        mkdir -p "$out/bin"
-        ln -s ../libexec/gargoyle/gargoyle "$out/bin"
-        mkdir -p "$out/etc"
-        cp garglk/garglk.ini "$out/etc"
-        mkdir -p "$out/share/applications"
-        cp garglk/gargoyle.desktop "$out/share/applications"
-        mkdir -p "$out/share/icons/hicolor/32x32/apps"
-        cp garglk/gargoyle-house.png "$out/share/icons/hicolor/32x32/apps"
-      '';
-
-  enableParallelBuilding = true;
+  cmakeFlags = [
+    (lib.cmakeFeature "INTERFACE" "QT")
+    (lib.cmakeFeature "SOUND" "QT")
+    (lib.cmakeBool "WITH_QT6" true)
+    # fatal error: 'macglk_startup.h' file not found
+    (lib.cmakeBool "WITH_AGILITY" (!stdenv.hostPlatform.isDarwin))
+    (lib.cmakeBool "WITH_LEVEL9" (!stdenv.hostPlatform.isDarwin))
+    (lib.cmakeBool "WITH_MAGNETIC" (!stdenv.hostPlatform.isDarwin))
+  ];
 
   meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
     homepage = "http://ccxvii.net/gargoyle/";
     license = licenses.gpl2Plus;
     description = "Interactive fiction interpreter GUI";
