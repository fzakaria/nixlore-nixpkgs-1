From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zdoom: Migrate to by-name
Date: Mon, 31 Mar 2025 21:17:25 +0000
Message-ID: <395021.patch.922a4ab78081@nixpkgs.nixlore.dev>
In-Reply-To: <395021@nixpkgs.nixlore.dev>
References: <395021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395021/commits/922a4ab7808146b40563a9b433723f949a9b8635
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove zdoom and related packages from all-packages.nix
---
 .../by-name/do/doom-bcc/bcc-warning-fix.patch | 25 ++++++
 pkgs/by-name/do/doom-bcc/package.nix          | 37 +++++++++
 pkgs/by-name/zd/zdbsp/package.nix             | 42 ++++++++++
 pkgs/by-name/zd/zdoom/package.nix             | 82 +++++++++++++++++++
 pkgs/games/doom-ports/zdoom/bcc-git.nix       | 37 ---------
 .../doom-ports/zdoom/bcc-warning-fix.patch    | 25 ------
 pkgs/games/doom-ports/zdoom/default.nix       | 82 -------------------
 pkgs/games/doom-ports/zdoom/zdbsp.nix         | 42 ----------
 pkgs/top-level/all-packages.nix               |  6 --
 9 files changed, 186 insertions(+), 192 deletions(-)
 create mode 100644 pkgs/by-name/do/doom-bcc/bcc-warning-fix.patch
 create mode 100644 pkgs/by-name/do/doom-bcc/package.nix
 create mode 100644 pkgs/by-name/zd/zdbsp/package.nix
 create mode 100644 pkgs/by-name/zd/zdoom/package.nix
 delete mode 100644 pkgs/games/doom-ports/zdoom/bcc-git.nix
 delete mode 100644 pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch
 delete mode 100644 pkgs/games/doom-ports/zdoom/default.nix
 delete mode 100644 pkgs/games/doom-ports/zdoom/zdbsp.nix

diff --git a/pkgs/by-name/do/doom-bcc/bcc-warning-fix.patch b/pkgs/by-name/do/doom-bcc/bcc-warning-fix.patch
new file mode 100644
index 000000000000..4a352cb1e471
--- /dev/null
+++ b/pkgs/by-name/do/doom-bcc/bcc-warning-fix.patch
@@ -0,0 +1,25 @@
+From c6ac05c96b7908ccd35f3908fc0f13650b0583c0 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Ertugrul=20S=C3=B6ylemez?= <esz@posteo.de>
+Date: Sat, 3 Feb 2018 17:08:54 +0100
+Subject: [PATCH] Remove -Werror
+
+---
+ Makefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Makefile b/Makefile
+index bbe2c75..3357d2d 100644
+--- a/Makefile
++++ b/Makefile
+@@ -4,7 +4,7 @@ EXE=bcc
+ BUILD_DIR=build
+ CC=gcc
+ INCLUDE=-Isrc -I src/parse
+-OPTIONS=-Wall -Werror -Wno-unused -std=c99 -pedantic -Wstrict-aliasing \
++OPTIONS=-Wall -Wno-unused -std=c99 -pedantic -Wstrict-aliasing \
+ 	-Wstrict-aliasing=2 -Wmissing-field-initializers -D_BSD_SOURCE \
+ 	-D_DEFAULT_SOURCE $(INCLUDE)
+ VERSION_FILE=$(BUILD_DIR)/version.c
+-- 
+2.15.1
+
diff --git a/pkgs/by-name/do/doom-bcc/package.nix b/pkgs/by-name/do/doom-bcc/package.nix
new file mode 100644
index 000000000000..3c78b892970c
--- /dev/null
+++ b/pkgs/by-name/do/doom-bcc/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "doom-bcc";
+  version = "unstable-2018-01-04";
+
+  src = fetchFromGitHub {
+    owner = "wormt";
+    repo = "bcc";
+    rev = "d58b44d9f18b28fd732c27113e5607a454506d19";
+    sha256 = "1m83ip40ln61qrvb1fbgaqbld2xip9n3k817lwkk1936pml9zcrq";
+  };
+
+  enableParallelBuilding = true;
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
+  patches = [ ./bcc-warning-fix.patch ];
+
+  installPhase = ''
+    mkdir -p $out/{bin,lib,share/doc}
+    install -m755 bcc $out/bin/bcc
+    cp -av doc $out/share/doc/bcc
+    cp -av lib $out/lib/bcc
+  '';
+
+  meta = with lib; {
+    description = "Compiler for Doom/Hexen scripts (ACS, BCS)";
+    mainProgram = "bcc";
+    homepage = "https://github.com/wormt/bcc";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ertes ];
+  };
+}
diff --git a/pkgs/by-name/zd/zdbsp/package.nix b/pkgs/by-name/zd/zdbsp/package.nix
new file mode 100644
index 000000000000..bef477e1fc15
--- /dev/null
+++ b/pkgs/by-name/zd/zdbsp/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  cmake,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zdbsp";
+  version = "1.19";
+
+  src = fetchzip {
+    url = "https://zdoom.org/files/utils/zdbsp/zdbsp-${version}-src.zip";
+    sha256 = "sha256-DTj0jMNurvwRwMbo0L4+IeNlbfIwUbqcG1LKd68C08g=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    zlib
+  ];
+
+  installPhase = ''
+    install -Dm755 zdbsp $out/bin/zdbsp
+  '';
+
+  meta = with lib; {
+    homepage = "https://zdoom.org/wiki/ZDBSP";
+    description = "ZDoom's internal node builder for DOOM maps";
+    mainProgram = "zdbsp";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [
+      lassulus
+      siraben
+    ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/zd/zdoom/package.nix b/pkgs/by-name/zd/zdoom/package.nix
new file mode 100644
index 000000000000..d34f4498c5d6
--- /dev/null
+++ b/pkgs/by-name/zd/zdoom/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  p7zip,
+  cmake,
+  SDL2,
+  openal,
+  fluidsynth,
+  soundfont-fluid,
+  bzip2,
+  zlib,
+  libjpeg,
+  game-music-emu,
+  libsndfile,
+  mpg123,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zdoom";
+  majorVersion = "2.8";
+  version = "${majorVersion}.1";
+
+  src = fetchurl {
+    url = "https://zdoom.org/files/zdoom/${majorVersion}/zdoom-${version}-src.7z";
+    sha256 = "0453fqrh9l00xwphfxni5qkf9y134n3s1mr1dvi5cbkxcva7j8bq";
+  };
+
+  nativeBuildInputs = [
+    p7zip
+    cmake
+  ];
+  buildInputs = [
+    SDL2
+    openal
+    fluidsynth
+    bzip2
+    zlib
+    libjpeg
+    game-music-emu
+    libsndfile
+    mpg123
+  ];
+
+  cmakeFlags = [
+    "-DFORCE_INTERNAL_GME=OFF"
+    "-DGME_INCLUDE_DIR=${game-music-emu}/include"
+    "-DGME_LIBRARIES=${game-music-emu}/lib/libgme.so"
+  ];
+
+  sourceRoot = ".";
+
+  NIX_CFLAGS_LINK = [
+    "-lopenal"
+    "-lfluidsynth"
+  ];
+
+  preConfigure = ''
+    sed -i \
+      -e "s@/usr/share/sounds/sf2/@${soundfont-fluid}/share/soundfonts/@g" \
+      -e "s@FluidR3_GM.sf2@FluidR3_GM2-2.sf2@g" \
+      src/sound/music_fluidsynth_mididevice.cpp
+  '';
+
+  installPhase = ''
+    install -Dm755 zdoom "$out/lib/zdoom/zdoom"
+    for i in *.pk3; do
+      install -Dm644 "$i" "$out/lib/zdoom/$i"
+    done
+    mkdir -p $out/bin
+    ln -s $out/lib/zdoom/zdoom $out/bin/zdoom
+  '';
+
+  meta = with lib; {
+    homepage = "http://zdoom.org/";
+    description = "Enhanced port of the official DOOM source code";
+    # Doom source license, MAME license
+    license = licenses.unfreeRedistributable;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ lassulus ];
+  };
+}
diff --git a/pkgs/games/doom-ports/zdoom/bcc-git.nix b/pkgs/games/doom-ports/zdoom/bcc-git.nix
deleted file mode 100644
index 3c78b892970c..000000000000
--- a/pkgs/games/doom-ports/zdoom/bcc-git.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "doom-bcc";
-  version = "unstable-2018-01-04";
-
-  src = fetchFromGitHub {
-    owner = "wormt";
-    repo = "bcc";
-    rev = "d58b44d9f18b28fd732c27113e5607a454506d19";
-    sha256 = "1m83ip40ln61qrvb1fbgaqbld2xip9n3k817lwkk1936pml9zcrq";
-  };
-
-  enableParallelBuilding = true;
-  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
-
-  patches = [ ./bcc-warning-fix.patch ];
-
-  installPhase = ''
-    mkdir -p $out/{bin,lib,share/doc}
-    install -m755 bcc $out/bin/bcc
-    cp -av doc $out/share/doc/bcc
-    cp -av lib $out/lib/bcc
-  '';
-
-  meta = with lib; {
-    description = "Compiler for Doom/Hexen scripts (ACS, BCS)";
-    mainProgram = "bcc";
-    homepage = "https://github.com/wormt/bcc";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ertes ];
-  };
-}
diff --git a/pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch b/pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch
deleted file mode 100644
index 4a352cb1e471..000000000000
--- a/pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From c6ac05c96b7908ccd35f3908fc0f13650b0583c0 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Ertugrul=20S=C3=B6ylemez?= <esz@posteo.de>
-Date: Sat, 3 Feb 2018 17:08:54 +0100
-Subject: [PATCH] Remove -Werror
-
----
- Makefile | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/Makefile b/Makefile
-index bbe2c75..3357d2d 100644
---- a/Makefile
-+++ b/Makefile
-@@ -4,7 +4,7 @@ EXE=bcc
- BUILD_DIR=build
- CC=gcc
- INCLUDE=-Isrc -I src/parse
--OPTIONS=-Wall -Werror -Wno-unused -std=c99 -pedantic -Wstrict-aliasing \
-+OPTIONS=-Wall -Wno-unused -std=c99 -pedantic -Wstrict-aliasing \
- 	-Wstrict-aliasing=2 -Wmissing-field-initializers -D_BSD_SOURCE \
- 	-D_DEFAULT_SOURCE $(INCLUDE)
- VERSION_FILE=$(BUILD_DIR)/version.c
--- 
-2.15.1
-
diff --git a/pkgs/games/doom-ports/zdoom/default.nix b/pkgs/games/doom-ports/zdoom/default.nix
deleted file mode 100644
index d34f4498c5d6..000000000000
--- a/pkgs/games/doom-ports/zdoom/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  p7zip,
-  cmake,
-  SDL2,
-  openal,
-  fluidsynth,
-  soundfont-fluid,
-  bzip2,
-  zlib,
-  libjpeg,
-  game-music-emu,
-  libsndfile,
-  mpg123,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "zdoom";
-  majorVersion = "2.8";
-  version = "${majorVersion}.1";
-
-  src = fetchurl {
-    url = "https://zdoom.org/files/zdoom/${majorVersion}/zdoom-${version}-src.7z";
-    sha256 = "0453fqrh9l00xwphfxni5qkf9y134n3s1mr1dvi5cbkxcva7j8bq";
-  };
-
-  nativeBuildInputs = [
-    p7zip
-    cmake
-  ];
-  buildInputs = [
-    SDL2
-    openal
-    fluidsynth
-    bzip2
-    zlib
-    libjpeg
-    game-music-emu
-    libsndfile
-    mpg123
-  ];
-
-  cmakeFlags = [
-    "-DFORCE_INTERNAL_GME=OFF"
-    "-DGME_INCLUDE_DIR=${game-music-emu}/include"
-    "-DGME_LIBRARIES=${game-music-emu}/lib/libgme.so"
-  ];
-
-  sourceRoot = ".";
-
-  NIX_CFLAGS_LINK = [
-    "-lopenal"
-    "-lfluidsynth"
-  ];
-
-  preConfigure = ''
-    sed -i \
-      -e "s@/usr/share/sounds/sf2/@${soundfont-fluid}/share/soundfonts/@g" \
-      -e "s@FluidR3_GM.sf2@FluidR3_GM2-2.sf2@g" \
-      src/sound/music_fluidsynth_mididevice.cpp
-  '';
-
-  installPhase = ''
-    install -Dm755 zdoom "$out/lib/zdoom/zdoom"
-    for i in *.pk3; do
-      install -Dm644 "$i" "$out/lib/zdoom/$i"
-    done
-    mkdir -p $out/bin
-    ln -s $out/lib/zdoom/zdoom $out/bin/zdoom
-  '';
-
-  meta = with lib; {
-    homepage = "http://zdoom.org/";
-    description = "Enhanced port of the official DOOM source code";
-    # Doom source license, MAME license
-    license = licenses.unfreeRedistributable;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ lassulus ];
-  };
-}
diff --git a/pkgs/games/doom-ports/zdoom/zdbsp.nix b/pkgs/games/doom-ports/zdoom/zdbsp.nix
deleted file mode 100644
index bef477e1fc15..000000000000
--- a/pkgs/games/doom-ports/zdoom/zdbsp.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  cmake,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "zdbsp";
-  version = "1.19";
-
-  src = fetchzip {
-    url = "https://zdoom.org/files/utils/zdbsp/zdbsp-${version}-src.zip";
-    sha256 = "sha256-DTj0jMNurvwRwMbo0L4+IeNlbfIwUbqcG1LKd68C08g=";
-    stripRoot = false;
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    zlib
-  ];
-
-  installPhase = ''
-    install -Dm755 zdbsp $out/bin/zdbsp
-  '';
-
-  meta = with lib; {
-    homepage = "https://zdoom.org/wiki/ZDBSP";
-    description = "ZDoom's internal node builder for DOOM maps";
-    mainProgram = "zdbsp";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
-      lassulus
-      siraben
-    ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30280ebb977d..5d8d79fd0ecc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15612,12 +15612,6 @@ with pkgs;
 
   fmodex = callPackage ../games/doom-ports/zandronum/fmod.nix { };
 
-  doom-bcc = callPackage ../games/doom-ports/zdoom/bcc-git.nix { };
-
-  zdbsp = callPackage ../games/doom-ports/zdoom/zdbsp.nix { };
-
-  zdoom = callPackage ../games/doom-ports/zdoom { };
-
   pro-office-calculator = libsForQt5.callPackage ../games/pro-office-calculator { };
 
   qgo = libsForQt5.callPackage ../games/qgo { };
