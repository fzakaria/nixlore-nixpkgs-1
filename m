From: "Rebecca Kelly" <bk@ancilla.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] crossfire-*: move to pkgs/by-name/
Date: Wed, 25 Oct 2023 01:30:43 +0000
Message-ID: <263261.patch.8f7058820fb5@nixpkgs.nixlore.dev>
In-Reply-To: <263261@nixpkgs.nixlore.dev>
References: <263261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263261/commits/8f7058820fb5941b16de68d14e0d7b99e57bf165
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This covers the server, maps, arch, and client packages. It also gets rid of the
whole hashes-and-versions-in-a-separate-file thing which made sense when I first
wrote it but is kind of clunky now.
---
 pkgs/by-name/cr/crossfire-arch/package.nix    | 30 ++++++++
 pkgs/by-name/cr/crossfire-client/package.nix  | 72 ++++++++++++++++++
 pkgs/by-name/cr/crossfire-maps/package.nix    | 30 ++++++++
 pkgs/by-name/cr/crossfire-server/package.nix  | 60 +++++++++++++++
 ...-cstdint-include-to-crossfire-server.patch | 13 ----
 pkgs/games/crossfire/crossfire-arch.nix       | 32 --------
 pkgs/games/crossfire/crossfire-client.nix     | 74 -------------------
 pkgs/games/crossfire/crossfire-maps.nix       | 32 --------
 pkgs/games/crossfire/crossfire-server.nix     | 60 ---------------
 pkgs/games/crossfire/default.nix              | 29 --------
 pkgs/top-level/all-packages.nix               | 10 +--
 11 files changed, 196 insertions(+), 246 deletions(-)
 create mode 100644 pkgs/by-name/cr/crossfire-arch/package.nix
 create mode 100644 pkgs/by-name/cr/crossfire-client/package.nix
 create mode 100644 pkgs/by-name/cr/crossfire-maps/package.nix
 create mode 100644 pkgs/by-name/cr/crossfire-server/package.nix
 delete mode 100644 pkgs/games/crossfire/add-cstdint-include-to-crossfire-server.patch
 delete mode 100644 pkgs/games/crossfire/crossfire-arch.nix
 delete mode 100644 pkgs/games/crossfire/crossfire-client.nix
 delete mode 100644 pkgs/games/crossfire/crossfire-maps.nix
 delete mode 100644 pkgs/games/crossfire/crossfire-server.nix
 delete mode 100644 pkgs/games/crossfire/default.nix

diff --git a/pkgs/by-name/cr/crossfire-arch/package.nix b/pkgs/by-name/cr/crossfire-arch/package.nix
new file mode 100644
index 000000000000..1d15d5f7f8e6
--- /dev/null
+++ b/pkgs/by-name/cr/crossfire-arch/package.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  lib,
+  fetchgit,
+}:
+
+stdenv.mkDerivation {
+  pname = "crossfire-arch";
+  version = "2025-04";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/crossfire/crossfire-arch";
+    rev = "876eb50b9199e9aa06175b7a7d85832662be3f78";
+    hash = "sha256-jDiAKcjWYvjGiD68LuKlZS4sOR9jW3THp99kAEdE+y0=";
+  };
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -a . "$out/"
+  '';
+
+  meta = with lib; {
+    description = "Archetype data for the Crossfire free MMORPG";
+    homepage = "http://crossfire.real-time.com/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    hydraPlatforms = [ ];
+    maintainers = with maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/by-name/cr/crossfire-client/package.nix b/pkgs/by-name/cr/crossfire-client/package.nix
new file mode 100644
index 000000000000..58bc840c8c1e
--- /dev/null
+++ b/pkgs/by-name/cr/crossfire-client/package.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+  lib,
+  fetchgit,
+  cmake,
+  pkg-config,
+  perl,
+  vala,
+  gtk2,
+  pcre,
+  zlib,
+  libGL,
+  libGLU,
+  libpng,
+  fribidi,
+  harfbuzzFull,
+  xorg,
+  util-linux,
+  curl,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  libselinux,
+  libsepol,
+}:
+
+stdenv.mkDerivation {
+  pname = "crossfire-client";
+  version = "2025-01";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/crossfire/crossfire-client";
+    hash = "sha256-iFm9yVEIBwngr8/0f9TRS4Uw0hnjrW6ngMRfsWY6TX0=";
+    rev = "c69f578add358c1db567f6b46f532dd038d2ade0";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    perl
+    vala
+  ];
+  buildInputs = [
+    gtk2
+    pcre
+    zlib
+    libGL
+    libGLU
+    libpng
+    fribidi
+    harfbuzzFull
+    xorg.libpthreadstubs
+    xorg.libXdmcp
+    curl
+    SDL2
+    SDL2_image
+    SDL2_mixer
+    util-linux
+    libselinux
+    libsepol
+  ];
+  hardeningDisable = [ "format" ];
+
+  meta = with lib; {
+    description = "GTKv2 client for the Crossfire free MMORPG";
+    mainProgram = "crossfire-client-gtk2";
+    homepage = "http://crossfire.real-time.com/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/by-name/cr/crossfire-maps/package.nix b/pkgs/by-name/cr/crossfire-maps/package.nix
new file mode 100644
index 000000000000..99f4372833b7
--- /dev/null
+++ b/pkgs/by-name/cr/crossfire-maps/package.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  lib,
+  fetchgit,
+}:
+
+stdenv.mkDerivation {
+  pname = "crossfire-maps";
+  version = "2025-04";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/crossfire/crossfire-maps";
+    rev = "ec57d473064ed1732adb1897415b56f96fbd9382";
+    hash = "sha256-hJOMa8c80T4/NC37NKM270LDHNqWK6NZfKvKnFno9TE=";
+  };
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -a . "$out/"
+  '';
+
+  meta = with lib; {
+    description = "Map data for the Crossfire free MMORPG";
+    homepage = "http://crossfire.real-time.com/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    hydraPlatforms = [ ];
+    maintainers = with maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/by-name/cr/crossfire-server/package.nix b/pkgs/by-name/cr/crossfire-server/package.nix
new file mode 100644
index 000000000000..58d8d510ff74
--- /dev/null
+++ b/pkgs/by-name/cr/crossfire-server/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  pkgs,
+  fetchgit,
+  autoconf,
+  automake,
+  libtool,
+  flex,
+  perl,
+  check,
+  pkg-config,
+  python3,
+  # Included here so that hosts using custom maps/archetypes can easily override.
+  maps ? pkgs.crossfire-maps,
+  arch ? pkgs.crossfire-arch,
+}:
+
+stdenv.mkDerivation {
+  pname = "crossfire-server";
+  version = "2025-04";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/crossfire/crossfire-server";
+    rev = "5f742b9f9f785e4a59a3a463bee1f31c9bc67098";
+    hash = "sha256-e7e3xN7B1cv9+WkZGzOJgrFer50Cs0L/2dYB9RmGCiE=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    flex
+    perl
+    check
+    pkg-config
+    python3
+  ];
+  hardeningDisable = [ "format" ];
+
+  preConfigure = ''
+    ln -s ${arch} lib/arch
+    ln -s ${maps} lib/maps
+    sh autogen.sh
+  '';
+
+  configureFlags = [ "--with-python=${python3}" ];
+
+  postInstall = ''
+    ln -s ${maps} "$out/share/crossfire/maps"
+  '';
+
+  meta = with lib; {
+    description = "Server for the Crossfire free MMORPG";
+    homepage = "http://crossfire.real-time.com/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/games/crossfire/add-cstdint-include-to-crossfire-server.patch b/pkgs/games/crossfire/add-cstdint-include-to-crossfire-server.patch
deleted file mode 100644
index 73c69f533613..000000000000
--- a/pkgs/games/crossfire/add-cstdint-include-to-crossfire-server.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/include/Treasures.h b/include/Treasures.h
-index 614078f..a00b4f6 100644
---- a/include/Treasures.h
-+++ b/include/Treasures.h
-@@ -13,6 +13,8 @@
- #ifndef TREASURES_H
- #define TREASURES_H
- 
-+#include <cstdint>
-+
- #include "AssetsCollection.h"
- 
- extern "C" {
diff --git a/pkgs/games/crossfire/crossfire-arch.nix b/pkgs/games/crossfire/crossfire-arch.nix
deleted file mode 100644
index 5b46a61ad61c..000000000000
--- a/pkgs/games/crossfire/crossfire-arch.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchgit,
-  version,
-  rev,
-  hash,
-}:
-
-stdenv.mkDerivation {
-  pname = "crossfire-arch";
-  version = rev;
-
-  src = fetchgit {
-    url = "https://git.code.sf.net/p/crossfire/crossfire-arch";
-    inherit hash rev;
-  };
-
-  installPhase = ''
-    mkdir -p "$out"
-    cp -a . "$out/"
-  '';
-
-  meta = with lib; {
-    description = "Archetype data for the Crossfire free MMORPG";
-    homepage = "http://crossfire.real-time.com/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    hydraPlatforms = [ ];
-    maintainers = with maintainers; [ ToxicFrog ];
-  };
-}
diff --git a/pkgs/games/crossfire/crossfire-client.nix b/pkgs/games/crossfire/crossfire-client.nix
deleted file mode 100644
index af29da33cf68..000000000000
--- a/pkgs/games/crossfire/crossfire-client.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchgit,
-  cmake,
-  pkg-config,
-  perl,
-  vala,
-  gtk2,
-  pcre,
-  zlib,
-  libGL,
-  libGLU,
-  libpng,
-  fribidi,
-  harfbuzzFull,
-  xorg,
-  util-linux,
-  curl,
-  SDL2,
-  SDL2_image,
-  SDL2_mixer,
-  libselinux,
-  libsepol,
-  version,
-  rev,
-  hash,
-}:
-
-stdenv.mkDerivation {
-  pname = "crossfire-client";
-  version = rev;
-
-  src = fetchgit {
-    url = "https://git.code.sf.net/p/crossfire/crossfire-client";
-    inherit hash rev;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    perl
-    vala
-  ];
-  buildInputs = [
-    gtk2
-    pcre
-    zlib
-    libGL
-    libGLU
-    libpng
-    fribidi
-    harfbuzzFull
-    xorg.libpthreadstubs
-    xorg.libXdmcp
-    curl
-    SDL2
-    SDL2_image
-    SDL2_mixer
-    util-linux
-    libselinux
-    libsepol
-  ];
-  hardeningDisable = [ "format" ];
-
-  meta = with lib; {
-    description = "GTKv2 client for the Crossfire free MMORPG";
-    mainProgram = "crossfire-client-gtk2";
-    homepage = "http://crossfire.real-time.com/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ ToxicFrog ];
-  };
-}
diff --git a/pkgs/games/crossfire/crossfire-maps.nix b/pkgs/games/crossfire/crossfire-maps.nix
deleted file mode 100644
index 3bbdb2945167..000000000000
--- a/pkgs/games/crossfire/crossfire-maps.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchgit,
-  version,
-  rev,
-  hash,
-}:
-
-stdenv.mkDerivation {
-  pname = "crossfire-maps";
-  version = rev;
-
-  src = fetchgit {
-    url = "https://git.code.sf.net/p/crossfire/crossfire-maps";
-    inherit hash rev;
-  };
-
-  installPhase = ''
-    mkdir -p "$out"
-    cp -a . "$out/"
-  '';
-
-  meta = with lib; {
-    description = "Map data for the Crossfire free MMORPG";
-    homepage = "http://crossfire.real-time.com/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    hydraPlatforms = [ ];
-    maintainers = with maintainers; [ ToxicFrog ];
-  };
-}
diff --git a/pkgs/games/crossfire/crossfire-server.nix b/pkgs/games/crossfire/crossfire-server.nix
deleted file mode 100644
index 8e2368d97d77..000000000000
--- a/pkgs/games/crossfire/crossfire-server.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchgit,
-  autoconf,
-  automake,
-  libtool,
-  flex,
-  perl,
-  check,
-  pkg-config,
-  python3,
-  version,
-  rev,
-  hash,
-  maps,
-  arch,
-}:
-
-stdenv.mkDerivation {
-  pname = "crossfire-server";
-  version = rev;
-
-  src = fetchgit {
-    url = "https://git.code.sf.net/p/crossfire/crossfire-server";
-    inherit hash rev;
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
-    flex
-    perl
-    check
-    pkg-config
-    python3
-  ];
-  hardeningDisable = [ "format" ];
-
-  preConfigure = ''
-    ln -s ${arch} lib/arch
-    ln -s ${maps} lib/maps
-    sh autogen.sh
-  '';
-
-  configureFlags = [ "--with-python=${python3}" ];
-
-  postInstall = ''
-    ln -s ${maps} "$out/share/crossfire/maps"
-  '';
-
-  meta = with lib; {
-    description = "Server for the Crossfire free MMORPG";
-    homepage = "http://crossfire.real-time.com/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ ToxicFrog ];
-  };
-}
diff --git a/pkgs/games/crossfire/default.nix b/pkgs/games/crossfire/default.nix
deleted file mode 100644
index 48993b49d8e7..000000000000
--- a/pkgs/games/crossfire/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ callPackage, ... }:
-
-rec {
-  crossfire-client = callPackage ./crossfire-client.nix {
-    version = "latest";
-    rev = "c69f578add358c1db567f6b46f532dd038d2ade0";
-    hash = "sha256-iFm9yVEIBwngr8/0f9TRS4Uw0hnjrW6ngMRfsWY6TX0=";
-  };
-
-  crossfire-server = callPackage ./crossfire-server.nix {
-    version = "latest";
-    rev = "5f742b9f9f785e4a59a3a463bee1f31c9bc67098";
-    hash = "sha256-e7e3xN7B1cv9+WkZGzOJgrFer50Cs0L/2dYB9RmGCiE=";
-    maps = crossfire-maps;
-    arch = crossfire-arch;
-  };
-
-  crossfire-arch = callPackage ./crossfire-arch.nix {
-    version = "latest";
-    rev = "876eb50b9199e9aa06175b7a7d85832662be3f78";
-    hash = "sha256-jDiAKcjWYvjGiD68LuKlZS4sOR9jW3THp99kAEdE+y0=";
-  };
-
-  crossfire-maps = callPackage ./crossfire-maps.nix {
-    version = "latest";
-    rev = "ec57d473064ed1732adb1897415b56f96fbd9382";
-    hash = "sha256-hJOMa8c80T4/NC37NKM270LDHNqWK6NZfKvKnFno9TE=";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index edb35316c35e..54597ef53db8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17238,12 +17238,10 @@ with pkgs;
 
   crawl = callPackage ../games/crawl { };
 
-  inherit (import ../games/crossfire pkgs)
-    crossfire-server
-    crossfire-arch
-    crossfire-maps
-    crossfire-client
-    ;
+  crossfire-arch = callPackage ../by-name/cr/crossfire-arch/package.nix { };
+  crossfire-client = callPackage ../by-name/cr/crossfire-client/package.nix { };
+  crossfire-maps = callPackage ../by-name/cr/crossfire-maps/package.nix { };
+  crossfire-server = callPackage ../by-name/cr/crossfire-server/package.nix { };
 
   curseofwar = callPackage ../games/curseofwar { SDL = null; };
   curseofwar-sdl = callPackage ../games/curseofwar { ncurses = null; };
