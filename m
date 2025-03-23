From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Move 86box to by-name
Date: Sun, 23 Mar 2025 22:43:52 +0000
Message-ID: <392543.patch.fe03f8a909de@nixpkgs.nixlore.dev>
In-Reply-To: <392543@nixpkgs.nixlore.dev>
References: <392543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392543/commits/fe03f8a909de228ad31f6a08bcaba11d49f53df9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move darwin.patch

Move update.sh

Rename default.nix to package.nix

Fix eval error
---
 .../applications/emulators/86box/darwin.patch |  15 --
 pkgs/applications/emulators/86box/default.nix | 150 ------------------
 pkgs/applications/emulators/86box/update.sh   |  12 --
 pkgs/by-name/_8/_86box/darwin.patch           |  15 ++
 pkgs/by-name/_8/_86box/package.nix            | 150 ++++++++++++++++++
 pkgs/by-name/_8/_86box/update.sh              |  12 ++
 pkgs/top-level/all-packages.nix               |   2 +-
 7 files changed, 178 insertions(+), 178 deletions(-)
 delete mode 100644 pkgs/applications/emulators/86box/darwin.patch
 delete mode 100644 pkgs/applications/emulators/86box/default.nix
 delete mode 100755 pkgs/applications/emulators/86box/update.sh
 create mode 100644 pkgs/by-name/_8/_86box/darwin.patch
 create mode 100644 pkgs/by-name/_8/_86box/package.nix
 create mode 100755 pkgs/by-name/_8/_86box/update.sh

diff --git a/pkgs/applications/emulators/86box/darwin.patch b/pkgs/applications/emulators/86box/darwin.patch
deleted file mode 100644
index b63649c19d12..000000000000
--- a/pkgs/applications/emulators/86box/darwin.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/qt/qt_platform.cpp b/src/qt/qt_platform.cpp
-index 824f71023..1f38e4b5f 100644
---- a/src/qt/qt_platform.cpp
-+++ b/src/qt/qt_platform.cpp
-@@ -673,6 +673,10 @@ plat_init_rom_paths(void)
-         rom_add_path(QDir(path).filePath("86Box/roms").toUtf8().constData());
- #endif
-     }
-+
-+    #ifdef __APPLE__
-+    rom_add_path("@out@/share/86Box/roms/");
-+    #endif
- }
- 
- void
diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
deleted file mode 100644
index 51961cc76e5a..000000000000
--- a/pkgs/applications/emulators/86box/default.nix
+++ /dev/null
@@ -1,150 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  pkg-config,
-  makeWrapper,
-  freetype,
-  SDL2,
-  glib,
-  pcre2,
-  openal,
-  rtmidi,
-  fluidsynth,
-  jack2,
-  alsa-lib,
-  qt5,
-  libvncserver,
-  discord-gamesdk,
-  libpcap,
-  libslirp,
-  wayland,
-  wayland-scanner,
-  libsndfile,
-  flac,
-  libogg,
-  libvorbis,
-  libopus,
-  libmpg123,
-
-  enableDynarec ? with stdenv.hostPlatform; isx86 || isAarch,
-  enableNewDynarec ? enableDynarec && stdenv.hostPlatform.isAarch,
-  enableVncRenderer ? false,
-  enableWayland ? stdenv.hostPlatform.isLinux,
-  unfreeEnableDiscord ? false,
-  unfreeEnableRoms ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "86Box";
-  version = "4.2.1";
-
-  src = fetchFromGitHub {
-    owner = "86Box";
-    repo = "86Box";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ue5Coy2MpP7Iwl81KJPQPC7eD53/Db5a0PGIR+DdPYI=";
-  };
-
-  patches = [ ./darwin.patch ];
-
-  postPatch = ''
-    substituteAllInPlace src/qt/qt_platform.cpp
-  '';
-
-  nativeBuildInputs =
-    [
-      cmake
-      pkg-config
-      makeWrapper
-      qt5.wrapQtAppsHook
-    ]
-    ++ lib.optionals enableWayland [
-      extra-cmake-modules
-      wayland-scanner
-    ];
-
-  buildInputs =
-    [
-      freetype
-      fluidsynth
-      SDL2
-      glib
-      openal
-      rtmidi
-      pcre2
-      jack2
-      libpcap
-      libslirp
-      qt5.qtbase
-      qt5.qttools
-      libsndfile
-      flac.dev
-      libogg.dev
-      libvorbis.dev
-      libopus.dev
-      libmpg123.dev
-    ]
-    ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib
-    ++ lib.optional enableWayland wayland
-    ++ lib.optional enableVncRenderer libvncserver;
-
-  cmakeFlags =
-    lib.optional stdenv.hostPlatform.isDarwin "-DCMAKE_MACOSX_BUNDLE=OFF"
-    ++ lib.optional enableNewDynarec "-DNEW_DYNAREC=ON"
-    ++ lib.optional enableVncRenderer "-DVNC=ON"
-    ++ lib.optional (!enableDynarec) "-DDYNAREC=OFF"
-    ++ lib.optional (!unfreeEnableDiscord) "-DDISCORD=OFF";
-
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -Dm644 -t $out/share/applications $src/src/unix/assets/net.86box.86Box.desktop
-
-      for size in 48 64 72 96 128 192 256 512; do
-        install -Dm644 -t $out/share/icons/hicolor/"$size"x"$size"/apps \
-          $src/src/unix/assets/"$size"x"$size"/net.86box.86Box.png
-      done;
-    ''
-    + lib.optionalString unfreeEnableRoms ''
-      mkdir -p $out/share/86Box
-      ln -s ${finalAttrs.passthru.roms} $out/share/86Box/roms
-    '';
-
-  passthru = {
-    roms = fetchFromGitHub {
-      owner = "86Box";
-      repo = "roms";
-      rev = "v${finalAttrs.version}";
-      hash = "sha256-p3djn950mTUIchFCEg56JbJtIsUuxmqRdYFRl50kI5Y=";
-    };
-    updateScript = ./update.sh;
-  };
-
-  # Some libraries are loaded dynamically, but QLibrary doesn't seem to search
-  # the runpath, so use a wrapper instead.
-  preFixup =
-    let
-      libPath = lib.makeLibraryPath ([ libpcap ] ++ lib.optional unfreeEnableDiscord discord-gamesdk);
-      libPathVar = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
-    in
-    ''
-      makeWrapperArgs+=(--prefix ${libPathVar} : "${libPath}")
-    '';
-
-  meta = {
-    description = "Emulator of x86-based machines based on PCem";
-    mainProgram = "86Box";
-    homepage = "https://86box.net/";
-    changelog = "https://github.com/86Box/86Box/releases/tag/v${finalAttrs.version}";
-    license =
-      with lib.licenses;
-      [ gpl2Only ] ++ lib.optional (unfreeEnableDiscord || unfreeEnableRoms) unfree;
-    maintainers = with lib.maintainers; [
-      jchw
-      matteopacini
-    ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/applications/emulators/86box/update.sh b/pkgs/applications/emulators/86box/update.sh
deleted file mode 100755
index 8af12478529f..000000000000
--- a/pkgs/applications/emulators/86box/update.sh
+++ /dev/null
@@ -1,12 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p jq nix-prefetch-github common-updater-scripts
-
-set -euo pipefail
-
-latest_release=$(curl --silent https://api.github.com/repos/86Box/86Box/releases/latest)
-version=$(jq -r '.tag_name' <<<"$latest_release" | cut -c2-)
-main_hash=$(nix-prefetch-github --json --rev "v$version" 86Box 86Box | jq -r '.hash')
-roms_hash=$(nix-prefetch-github --json --rev "v$version" 86Box roms | jq -r '.hash')
-
-update-source-version _86Box "_$version" "$main_hash"
-update-source-version _86Box "$version" "$roms_hash" --source-key=roms
diff --git a/pkgs/by-name/_8/_86box/darwin.patch b/pkgs/by-name/_8/_86box/darwin.patch
new file mode 100644
index 000000000000..b63649c19d12
--- /dev/null
+++ b/pkgs/by-name/_8/_86box/darwin.patch
@@ -0,0 +1,15 @@
+diff --git a/src/qt/qt_platform.cpp b/src/qt/qt_platform.cpp
+index 824f71023..1f38e4b5f 100644
+--- a/src/qt/qt_platform.cpp
++++ b/src/qt/qt_platform.cpp
+@@ -673,6 +673,10 @@ plat_init_rom_paths(void)
+         rom_add_path(QDir(path).filePath("86Box/roms").toUtf8().constData());
+ #endif
+     }
++
++    #ifdef __APPLE__
++    rom_add_path("@out@/share/86Box/roms/");
++    #endif
+ }
+ 
+ void
diff --git a/pkgs/by-name/_8/_86box/package.nix b/pkgs/by-name/_8/_86box/package.nix
new file mode 100644
index 000000000000..51961cc76e5a
--- /dev/null
+++ b/pkgs/by-name/_8/_86box/package.nix
@@ -0,0 +1,150 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  pkg-config,
+  makeWrapper,
+  freetype,
+  SDL2,
+  glib,
+  pcre2,
+  openal,
+  rtmidi,
+  fluidsynth,
+  jack2,
+  alsa-lib,
+  qt5,
+  libvncserver,
+  discord-gamesdk,
+  libpcap,
+  libslirp,
+  wayland,
+  wayland-scanner,
+  libsndfile,
+  flac,
+  libogg,
+  libvorbis,
+  libopus,
+  libmpg123,
+
+  enableDynarec ? with stdenv.hostPlatform; isx86 || isAarch,
+  enableNewDynarec ? enableDynarec && stdenv.hostPlatform.isAarch,
+  enableVncRenderer ? false,
+  enableWayland ? stdenv.hostPlatform.isLinux,
+  unfreeEnableDiscord ? false,
+  unfreeEnableRoms ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "86Box";
+  version = "4.2.1";
+
+  src = fetchFromGitHub {
+    owner = "86Box";
+    repo = "86Box";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ue5Coy2MpP7Iwl81KJPQPC7eD53/Db5a0PGIR+DdPYI=";
+  };
+
+  patches = [ ./darwin.patch ];
+
+  postPatch = ''
+    substituteAllInPlace src/qt/qt_platform.cpp
+  '';
+
+  nativeBuildInputs =
+    [
+      cmake
+      pkg-config
+      makeWrapper
+      qt5.wrapQtAppsHook
+    ]
+    ++ lib.optionals enableWayland [
+      extra-cmake-modules
+      wayland-scanner
+    ];
+
+  buildInputs =
+    [
+      freetype
+      fluidsynth
+      SDL2
+      glib
+      openal
+      rtmidi
+      pcre2
+      jack2
+      libpcap
+      libslirp
+      qt5.qtbase
+      qt5.qttools
+      libsndfile
+      flac.dev
+      libogg.dev
+      libvorbis.dev
+      libopus.dev
+      libmpg123.dev
+    ]
+    ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib
+    ++ lib.optional enableWayland wayland
+    ++ lib.optional enableVncRenderer libvncserver;
+
+  cmakeFlags =
+    lib.optional stdenv.hostPlatform.isDarwin "-DCMAKE_MACOSX_BUNDLE=OFF"
+    ++ lib.optional enableNewDynarec "-DNEW_DYNAREC=ON"
+    ++ lib.optional enableVncRenderer "-DVNC=ON"
+    ++ lib.optional (!enableDynarec) "-DDYNAREC=OFF"
+    ++ lib.optional (!unfreeEnableDiscord) "-DDISCORD=OFF";
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 -t $out/share/applications $src/src/unix/assets/net.86box.86Box.desktop
+
+      for size in 48 64 72 96 128 192 256 512; do
+        install -Dm644 -t $out/share/icons/hicolor/"$size"x"$size"/apps \
+          $src/src/unix/assets/"$size"x"$size"/net.86box.86Box.png
+      done;
+    ''
+    + lib.optionalString unfreeEnableRoms ''
+      mkdir -p $out/share/86Box
+      ln -s ${finalAttrs.passthru.roms} $out/share/86Box/roms
+    '';
+
+  passthru = {
+    roms = fetchFromGitHub {
+      owner = "86Box";
+      repo = "roms";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-p3djn950mTUIchFCEg56JbJtIsUuxmqRdYFRl50kI5Y=";
+    };
+    updateScript = ./update.sh;
+  };
+
+  # Some libraries are loaded dynamically, but QLibrary doesn't seem to search
+  # the runpath, so use a wrapper instead.
+  preFixup =
+    let
+      libPath = lib.makeLibraryPath ([ libpcap ] ++ lib.optional unfreeEnableDiscord discord-gamesdk);
+      libPathVar = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
+    in
+    ''
+      makeWrapperArgs+=(--prefix ${libPathVar} : "${libPath}")
+    '';
+
+  meta = {
+    description = "Emulator of x86-based machines based on PCem";
+    mainProgram = "86Box";
+    homepage = "https://86box.net/";
+    changelog = "https://github.com/86Box/86Box/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      [ gpl2Only ] ++ lib.optional (unfreeEnableDiscord || unfreeEnableRoms) unfree;
+    maintainers = with lib.maintainers; [
+      jchw
+      matteopacini
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/_8/_86box/update.sh b/pkgs/by-name/_8/_86box/update.sh
new file mode 100755
index 000000000000..8af12478529f
--- /dev/null
+++ b/pkgs/by-name/_8/_86box/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p jq nix-prefetch-github common-updater-scripts
+
+set -euo pipefail
+
+latest_release=$(curl --silent https://api.github.com/repos/86Box/86Box/releases/latest)
+version=$(jq -r '.tag_name' <<<"$latest_release" | cut -c2-)
+main_hash=$(nix-prefetch-github --json --rev "v$version" 86Box 86Box | jq -r '.hash')
+roms_hash=$(nix-prefetch-github --json --rev "v$version" 86Box roms | jq -r '.hash')
+
+update-source-version _86Box "_$version" "$main_hash"
+update-source-version _86Box "$version" "$roms_hash" --source-key=roms
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83b12ea5784e..efb8fb43ea2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1310,7 +1310,7 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS
 
-  _86Box = callPackage ../applications/emulators/86box { };
+  _86Box = callPackage ../by-name/_8/_86box/package.nix { };
 
   _86Box-with-roms = _86Box.override {
     unfreeEnableRoms = true;
