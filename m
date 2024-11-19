From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] treewide: use new cargo fetcher nixfmt part
Date: Tue, 19 Nov 2024 13:17:44 +0000
Message-ID: <357265.patch.b2bb7f982f24@nixpkgs.nixlore.dev>
In-Reply-To: <357265@nixpkgs.nixlore.dev>
References: <357265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357265/commits/b2bb7f982f24a94039b2467cd0b770c702c6006b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/psst/default.nix      |  26 ++-
 pkgs/applications/video/gyroflow/default.nix  |  51 +++++-
 .../plugins/obs-livesplit-one/default.nix     |  30 ++--
 .../video/youtube-tui/default.nix             |  53 +++---
 .../window-managers/i3/workstyle.nix          |   7 +-
 .../tools/amazon-qldb-shell/default.nix       |  20 ++-
 pkgs/development/tools/cotton/default.nix     |  16 +-
 .../tools/database/prisma-engines/default.nix |  33 ++--
 pkgs/development/tools/devpod/default.nix     | 122 ++++++++------
 .../tools/rust/humility/default.nix           |  33 ++--
 .../tools/worker-build/default.nix            |  13 +-
 pkgs/servers/search/lnx/default.nix           |  21 ++-
 pkgs/servers/search/qdrant/default.nix        |  59 ++++---
 pkgs/servers/search/quickwit/default.nix      |  27 +--
 pkgs/servers/sql/materialize/default.nix      | 159 ++++++++++++------
 15 files changed, 430 insertions(+), 240 deletions(-)

diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
index 24dad343fc54..9933485a1002 100644
--- a/pkgs/applications/audio/psst/default.nix
+++ b/pkgs/applications/audio/psst/default.nix
@@ -1,4 +1,18 @@
-{ lib, fetchFromGitHub, rustPlatform, alsa-lib, atk, cairo, dbus, gdk-pixbuf, glib, gtk3, pango, pkg-config, makeDesktopItem }:
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  alsa-lib,
+  atk,
+  cairo,
+  dbus,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  pango,
+  pkg-config,
+  makeDesktopItem,
+}:
 
 let
   desktopItem = makeDesktopItem {
@@ -7,7 +21,10 @@ let
     comment = "Fast and multi-platform Spotify client with native GUI";
     desktopName = "Psst";
     type = "Application";
-    categories = [ "Audio" "AudioVideo" ];
+    categories = [
+      "Audio"
+      "AudioVideo"
+    ];
     icon = "psst";
     terminal = false;
     startupWMClass = "psst-gui";
@@ -67,7 +84,10 @@ rustPlatform.buildRustPackage rec {
     description = "Fast and multi-platform Spotify client with native GUI";
     homepage = "https://github.com/jpochyla/psst";
     license = licenses.mit;
-    maintainers = with maintainers; [ vbrandl peterhoeg ];
+    maintainers = with maintainers; [
+      vbrandl
+      peterhoeg
+    ];
     mainProgram = "psst-gui";
   };
 }
diff --git a/pkgs/applications/video/gyroflow/default.nix b/pkgs/applications/video/gyroflow/default.nix
index 5d3673c2b23d..941427b94f5b 100644
--- a/pkgs/applications/video/gyroflow/default.nix
+++ b/pkgs/applications/video/gyroflow/default.nix
@@ -1,6 +1,23 @@
-{ lib, rustPlatform, fetchFromGitHub, callPackage, makeDesktopItem
-, clang, copyDesktopItems, patchelf, pkg-config, wrapQtAppsHook
-, alsa-lib, bash, ffmpeg, mdk-sdk, ocl-icd, opencv, qtbase, qtdeclarative, qtsvg
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  callPackage,
+  makeDesktopItem,
+  clang,
+  copyDesktopItems,
+  patchelf,
+  pkg-config,
+  wrapQtAppsHook,
+  alsa-lib,
+  bash,
+  ffmpeg,
+  mdk-sdk,
+  ocl-icd,
+  opencv,
+  qtbase,
+  qtdeclarative,
+  qtsvg,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -33,16 +50,31 @@ rustPlatform.buildRustPackage rec {
       "spirv-std-0.9.0" = "sha256-uZn1p2pM5UYQKlY9u16aafPH7dfQcSG7PaFDd1sT4Qc=";
       "system_shutdown-4.0.1" = "sha256-YypNnZzTxkmUgIxaP4jOpFBje/fEzI5L1g+3pJgMd0w=";
       "telemetry-parser-0.3.0" = "sha256-U26cWC7pSw4NFiu43BZf+KlLy9NU61iRpFx3Btse1aY=";
-     };
+    };
   };
 
   lens-profiles = callPackage ./lens-profiles.nix { };
 
   nativeBuildInputs = [
-    clang copyDesktopItems patchelf pkg-config rustPlatform.bindgenHook wrapQtAppsHook
+    clang
+    copyDesktopItems
+    patchelf
+    pkg-config
+    rustPlatform.bindgenHook
+    wrapQtAppsHook
   ];
 
-  buildInputs = [ alsa-lib bash ffmpeg mdk-sdk ocl-icd opencv qtbase qtdeclarative qtsvg ];
+  buildInputs = [
+    alsa-lib
+    bash
+    ffmpeg
+    mdk-sdk
+    ocl-icd
+    opencv
+    qtbase
+    qtdeclarative
+    qtsvg
+  ];
 
   patches = [ ./no-static-zlib.patch ];
 
@@ -112,7 +144,12 @@ rustPlatform.buildRustPackage rec {
       exec = "gyroflow-open %u";
       terminal = false;
       mimeTypes = [ "application/x-gyroflow" ];
-      categories = [ "AudioVideo" "Video" "AudioVideoEditing" "Qt" ];
+      categories = [
+        "AudioVideo"
+        "Video"
+        "AudioVideoEditing"
+        "Qt"
+      ];
       startupNotify = true;
       startupWMClass = "gyroflow";
       prefersNonDefaultGPU = true;
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
index 33f953c4e2a6..5a24ceaa334a 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
@@ -1,10 +1,11 @@
-{ lib
-, fetchFromGitHub
-, rustPlatform
-, cmake
-, fontconfig
-, obs-studio
-, pkg-config
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  fontconfig,
+  obs-studio,
+  pkg-config,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -25,8 +26,14 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ fontconfig obs-studio ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    fontconfig
+    obs-studio
+  ];
 
   postInstall = ''
     mkdir $out/lib/obs-plugins/
@@ -36,7 +43,10 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "OBS Studio plugin for adding LiveSplit One as a source";
     homepage = "https://github.com/LiveSplit/obs-livesplit-one";
-    license = with licenses; [ asl20 mit ];
+    license = with licenses; [
+      asl20
+      mit
+    ];
     maintainers = [ maintainers.Bauke ];
     platforms = obs-studio.meta.platforms;
   };
diff --git a/pkgs/applications/video/youtube-tui/default.nix b/pkgs/applications/video/youtube-tui/default.nix
index 70458c7f6235..64b18ad5c43b 100644
--- a/pkgs/applications/video/youtube-tui/default.nix
+++ b/pkgs/applications/video/youtube-tui/default.nix
@@ -1,17 +1,18 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, openssl
-, xorg
-, stdenv
-, python3
-, makeBinaryWrapper
-, libsixel
-, mpv
-, CoreFoundation
-, Security
-, AppKit
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  xorg,
+  stdenv,
+  python3,
+  makeBinaryWrapper,
+  libsixel,
+  mpv,
+  CoreFoundation,
+  Security,
+  AppKit,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -38,21 +39,23 @@ rustPlatform.buildRustPackage rec {
     makeBinaryWrapper
   ];
 
-  buildInputs = [
-    openssl
-    xorg.libxcb
-    libsixel
-    mpv
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    CoreFoundation
-    Security
-    AppKit
-  ];
+  buildInputs =
+    [
+      openssl
+      xorg.libxcb
+      libsixel
+      mpv
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      CoreFoundation
+      Security
+      AppKit
+    ];
 
   # sixel-sys is dynamically linked to libsixel
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     wrapProgram $out/bin/youtube-tui \
-      --prefix DYLD_LIBRARY_PATH : "${lib.makeLibraryPath [libsixel]}"
+      --prefix DYLD_LIBRARY_PATH : "${lib.makeLibraryPath [ libsixel ]}"
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/window-managers/i3/workstyle.nix b/pkgs/applications/window-managers/i3/workstyle.nix
index b546a8af5e9d..1bc258a54d49 100644
--- a/pkgs/applications/window-managers/i3/workstyle.nix
+++ b/pkgs/applications/window-managers/i3/workstyle.nix
@@ -1,6 +1,7 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
 }:
 
 rustPlatform.buildRustPackage rec {
diff --git a/pkgs/development/tools/amazon-qldb-shell/default.nix b/pkgs/development/tools/amazon-qldb-shell/default.nix
index 308552b99e2b..6cd0c01ad20a 100644
--- a/pkgs/development/tools/amazon-qldb-shell/default.nix
+++ b/pkgs/development/tools/amazon-qldb-shell/default.nix
@@ -1,10 +1,11 @@
-{ stdenv
-, lib
-, cmake
-, fetchFromGitHub
-, rustPlatform
-, testers
-, Security
+{
+  stdenv,
+  lib,
+  cmake,
+  fetchFromGitHub,
+  rustPlatform,
+  testers,
+  Security,
 }:
 
 let
@@ -20,7 +21,10 @@ let
       sha256 = "sha256-aXScqJ1LijMSAy9YkS5QyXtTqxd19lLt3BbyVXlbw8o=";
     };
 
-    nativeBuildInputs = [ cmake rustPlatform.bindgenHook ];
+    nativeBuildInputs = [
+      cmake
+      rustPlatform.bindgenHook
+    ];
     buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
 
     cargoLock = {
diff --git a/pkgs/development/tools/cotton/default.nix b/pkgs/development/tools/cotton/default.nix
index bc54f3154949..a8271a144fee 100644
--- a/pkgs/development/tools/cotton/default.nix
+++ b/pkgs/development/tools/cotton/default.nix
@@ -1,8 +1,9 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, stdenv
-, CoreServices
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  CoreServices,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,6 +32,9 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "cotton";
     homepage = "https://github.com/danielhuang/cotton";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ dit7ya figsoda ];
+    maintainers = with maintainers; [
+      dit7ya
+      figsoda
+    ];
   };
 }
diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
index 777088bb7c64..02648aeed6bf 100644
--- a/pkgs/development/tools/database/prisma-engines/default.nix
+++ b/pkgs/development/tools/database/prisma-engines/default.nix
@@ -1,10 +1,11 @@
-{ fetchFromGitHub
-, lib
-, openssl
-, pkg-config
-, protobuf
-, rustPlatform
-, stdenv
+{
+  fetchFromGitHub,
+  lib,
+  openssl,
+  pkg-config,
+  protobuf,
+  rustPlatform,
+  stdenv,
 }:
 
 # Updating this package will force an update for prisma. The
@@ -57,10 +58,14 @@ rustPlatform.buildRustPackage rec {
   '';
 
   cargoBuildFlags = [
-    "-p" "query-engine"
-    "-p" "query-engine-node-api"
-    "-p" "schema-engine-cli"
-    "-p" "prisma-fmt"
+    "-p"
+    "query-engine"
+    "-p"
+    "query-engine-node-api"
+    "-p"
+    "schema-engine-cli"
+    "-p"
+    "prisma-fmt"
   ];
 
   postInstall = ''
@@ -76,7 +81,11 @@ rustPlatform.buildRustPackage rec {
     license = licenses.asl20;
     platforms = platforms.unix;
     mainProgram = "prisma";
-    maintainers = with maintainers; [ pimeys tomhoule aqrln ];
+    maintainers = with maintainers; [
+      pimeys
+      tomhoule
+      aqrln
+    ];
   };
 }
 
diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
index 2236d27be2b3..dbc6dd07f34b 100644
--- a/pkgs/development/tools/devpod/default.nix
+++ b/pkgs/development/tools/devpod/default.nix
@@ -1,24 +1,25 @@
-{ lib
-, buildGoModule
-, copyDesktopItems
-, darwin
-, desktopToDarwinBundle
-, fetchFromGitHub
-, fetchYarnDeps
-, gtk3
-, installShellFiles
-, jq
-, libayatana-appindicator
-, libsoup
-, makeDesktopItem
-, mkYarnPackage
-, openssl
-, pkg-config
-, rust
-, rustPlatform
-, stdenv
-, testers
-, webkitgtk_4_0
+{
+  lib,
+  buildGoModule,
+  copyDesktopItems,
+  darwin,
+  desktopToDarwinBundle,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  gtk3,
+  installShellFiles,
+  jq,
+  libayatana-appindicator,
+  libsoup,
+  makeDesktopItem,
+  mkYarnPackage,
+  openssl,
+  pkg-config,
+  rust,
+  rustPlatform,
+  stdenv,
+  testers,
+  webkitgtk_4_0,
 }:
 
 let
@@ -42,7 +43,12 @@ let
 in
 rec {
   devpod = buildGoModule {
-    inherit version src pname meta;
+    inherit
+      version
+      src
+      pname
+      meta
+      ;
 
     vendorHash = null;
 
@@ -117,41 +123,49 @@ rec {
       # Upstream is not interested in fixing that: https://github.com/loft-sh/devpod/pull/648
       patches = [ ./add-tauri-updater-feature.patch ];
 
-      postPatch = ''
-        ln -s ${devpod}/bin/devpod bin/devpod-cli-${rustTargetPlatformSpec}
-        cp -r ${frontend-build} frontend-build
+      postPatch =
+        ''
+          ln -s ${devpod}/bin/devpod bin/devpod-cli-${rustTargetPlatformSpec}
+          cp -r ${frontend-build} frontend-build
 
-        substituteInPlace tauri.conf.json --replace '"distDir": "../dist",' '"distDir": "frontend-build",'
-      '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-        substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
-          --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+          substituteInPlace tauri.conf.json --replace '"distDir": "../dist",' '"distDir": "frontend-build",'
+        ''
+        + lib.optionalString stdenv.hostPlatform.isLinux ''
+          substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
+            --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
 
-        # Since `cargo build` is used instead of `tauri build`, configs are merged manually.
-        jq --slurp '.[0] * .[1]' tauri.conf.json tauri-linux.conf.json >tauri.conf.json.merged
-        mv tauri.conf.json.merged tauri.conf.json
-      '';
-
-      nativeBuildInputs = [
-        copyDesktopItems
-        pkg-config
-      ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-        jq
-      ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        desktopToDarwinBundle
-      ];
+          # Since `cargo build` is used instead of `tauri build`, configs are merged manually.
+          jq --slurp '.[0] * .[1]' tauri.conf.json tauri-linux.conf.json >tauri.conf.json.merged
+          mv tauri.conf.json.merged tauri.conf.json
+        '';
 
-      buildInputs = [
-        libsoup
-        openssl
-      ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-        gtk3
-        libayatana-appindicator
-        webkitgtk_4_0
-      ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        darwin.apple_sdk.frameworks.Carbon
-        darwin.apple_sdk.frameworks.Cocoa
-        darwin.apple_sdk.frameworks.WebKit
-      ];
+      nativeBuildInputs =
+        [
+          copyDesktopItems
+          pkg-config
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [
+          jq
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          desktopToDarwinBundle
+        ];
+
+      buildInputs =
+        [
+          libsoup
+          openssl
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [
+          gtk3
+          libayatana-appindicator
+          webkitgtk_4_0
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          darwin.apple_sdk.frameworks.Carbon
+          darwin.apple_sdk.frameworks.Cocoa
+          darwin.apple_sdk.frameworks.WebKit
+        ];
 
       desktopItems = [
         (makeDesktopItem {
diff --git a/pkgs/development/tools/rust/humility/default.nix b/pkgs/development/tools/rust/humility/default.nix
index 5486d0785233..b44357517565 100644
--- a/pkgs/development/tools/rust/humility/default.nix
+++ b/pkgs/development/tools/rust/humility/default.nix
@@ -1,22 +1,31 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, libusb1
-, libftdi
-, cargo-readme
-, pkg-config
-, AppKit
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  libusb1,
+  libftdi,
+  cargo-readme,
+  pkg-config,
+  AppKit,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "humility";
   version = "unstable-2023-11-08";
 
-  nativeBuildInputs = [ pkg-config cargo-readme ];
-  buildInputs = [ libusb1 libftdi ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    AppKit
+  nativeBuildInputs = [
+    pkg-config
+    cargo-readme
   ];
+  buildInputs =
+    [
+      libusb1
+      libftdi
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      AppKit
+    ];
 
   src = fetchFromGitHub {
     owner = "oxidecomputer";
diff --git a/pkgs/development/tools/worker-build/default.nix b/pkgs/development/tools/worker-build/default.nix
index cc48ae31d39b..6e4a2d0320ac 100644
--- a/pkgs/development/tools/worker-build/default.nix
+++ b/pkgs/development/tools/worker-build/default.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, Security }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  Security,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "worker-build";
@@ -29,7 +35,10 @@ rustPlatform.buildRustPackage rec {
     description = "This is a tool to be used as a custom build command for a Cloudflare Workers `workers-rs` project";
     mainProgram = "worker-build";
     homepage = "https://github.com/cloudflare/workers-rs";
-    license = with licenses; [ asl20 /* or */ mit ];
+    license = with licenses; [
+      asl20 # or
+      mit
+    ];
     maintainers = with maintainers; [ happysalada ];
   };
 }
diff --git a/pkgs/servers/search/lnx/default.nix b/pkgs/servers/search/lnx/default.nix
index 7cda5d44c442..99ebed0a8237 100644
--- a/pkgs/servers/search/lnx/default.nix
+++ b/pkgs/servers/search/lnx/default.nix
@@ -1,14 +1,16 @@
-{ stdenv
-, lib
-, rustPlatform
-, fetchFromGitHub
-, DiskArbitration
-, Foundation
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  DiskArbitration,
+  Foundation,
 }:
 
 # unstable was chosen because of an added Cargo.lock
 # revert to stable for the version after 0.9.0
-let version = "unstable-2022-06-25";
+let
+  version = "unstable-2022-06-25";
 in
 rustPlatform.buildRustPackage {
   pname = "lnx";
@@ -25,7 +27,10 @@ rustPlatform.buildRustPackage {
       "compose-0.1.0" = "sha256-zcniGI3wa+gI3jFTDqHcesX+6hAtNEbW81ABPUcFTXk=";
     };
   };
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ DiskArbitration Foundation ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    DiskArbitration
+    Foundation
+  ];
   meta = with lib; {
     description = "Insanely fast, Feature-rich searching. lnx is the adaptable, typo tollerant deployment of the tantivy search engine. Standing on the shoulders of giants.";
     mainProgram = "lnx";
diff --git a/pkgs/servers/search/qdrant/default.nix b/pkgs/servers/search/qdrant/default.nix
index 744161f5cf73..fb434246323e 100644
--- a/pkgs/servers/search/qdrant/default.nix
+++ b/pkgs/servers/search/qdrant/default.nix
@@ -1,14 +1,15 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, protobuf
-, stdenv
-, pkg-config
-, openssl
-, rust-jemalloc-sys
-, nix-update-script
-, Security
-, SystemConfiguration
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  protobuf,
+  stdenv,
+  pkg-config,
+  openssl,
+  rust-jemalloc-sys,
+  nix-update-script,
+  Security,
+  SystemConfiguration,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -30,22 +31,30 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  buildInputs = [
-    openssl
-    rust-jemalloc-sys
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Security
-    SystemConfiguration
-  ];
+  buildInputs =
+    [
+      openssl
+      rust-jemalloc-sys
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Security
+      SystemConfiguration
+    ];
 
-  nativeBuildInputs = [ protobuf rustPlatform.bindgenHook pkg-config ];
+  nativeBuildInputs = [
+    protobuf
+    rustPlatform.bindgenHook
+    pkg-config
+  ];
 
-  env = {
-    # Needed to get openssl-sys to use pkg-config.
-    OPENSSL_NO_VENDOR = 1;
-  } // lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-faligned-allocation";
-  };
+  env =
+    {
+      # Needed to get openssl-sys to use pkg-config.
+      OPENSSL_NO_VENDOR = 1;
+    }
+    // lib.optionalAttrs stdenv.cc.isClang {
+      NIX_CFLAGS_COMPILE = "-faligned-allocation";
+    };
 
   passthru = {
     updateScript = nix-update-script { };
diff --git a/pkgs/servers/search/quickwit/default.nix b/pkgs/servers/search/quickwit/default.nix
index 8dbb25398bc1..f056a726d476 100644
--- a/pkgs/servers/search/quickwit/default.nix
+++ b/pkgs/servers/search/quickwit/default.nix
@@ -1,16 +1,17 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, rustPlatform
-, nixosTests
-, nix-update-script
-, protobuf
-, rust-jemalloc-sys
-, Security
-, nodejs
-, yarn
-, fetchYarnDeps
-, fixup-yarn-lock
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nixosTests,
+  nix-update-script,
+  protobuf,
+  rust-jemalloc-sys,
+  Security,
+  nodejs,
+  yarn,
+  fetchYarnDeps,
+  fixup-yarn-lock,
 }:
 
 let
diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
index 1738b4fb92d6..1f7b35927b3b 100644
--- a/pkgs/servers/sql/materialize/default.nix
+++ b/pkgs/servers/sql/materialize/default.nix
@@ -1,47 +1,88 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, fetchzip
-, rustPlatform
-, bootstrap_cmds
-, DiskArbitration
-, Foundation
-, cmake
-, libiconv
-, openssl
-, perl
-, pkg-config
-, protobuf
-, libclang
-, rdkafka
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchzip,
+  rustPlatform,
+  bootstrap_cmds,
+  DiskArbitration,
+  Foundation,
+  cmake,
+  libiconv,
+  openssl,
+  perl,
+  pkg-config,
+  protobuf,
+  libclang,
+  rdkafka,
 }:
 
 let
-  fetchNpmPackage = {name, version, hash, js_prod_file, js_dev_file, ...} @ args:
-  let
-    package = fetchzip {
-      url = "https://registry.npmjs.org/${name}/-/${baseNameOf name}-${version}.tgz";
-      inherit hash;
-    };
+  fetchNpmPackage =
+    {
+      name,
+      version,
+      hash,
+      js_prod_file,
+      js_dev_file,
+      ...
+    }@args:
+    let
+      package = fetchzip {
+        url = "https://registry.npmjs.org/${name}/-/${baseNameOf name}-${version}.tgz";
+        inherit hash;
+      };
 
-    files = with args; [
-      { src = js_prod_file; dst = "./src/environmentd/src/http/static/js/vendor/${name}.js"; }
-      { src = js_prod_file; dst = "./src/prof-http/src/http/static/js/vendor/${name}.js"; }
-      { src = js_dev_file;  dst = "./src/environmentd/src/http/static-dev/js/vendor/${name}.js"; }
-      { src = js_dev_file;  dst = "./src/prof-http/src/http/static-dev/js/vendor/${name}.js"; }
-    ] ++ lib.optionals (args ? css_file) [
-     { src = css_file; dst = "./src/environmentd/src/http/static/css/vendor/${name}.css"; }
-     { src = css_file; dst = "./src/prof-http/src/http/static/css/vendor/${name}.css"; }
-    ]
-      ++ lib.optionals (args ? extra_file) [
-      { src = extra_file.src; dst = "./src/environmentd/src/http/static/${extra_file.dst}";}
-      { src = extra_file.src; dst = "./src/prof-http/src/http/static/${extra_file.dst}";}
-    ];
-  in
-    lib.concatStringsSep "\n" (lib.forEach files ({src, dst}: ''
-      mkdir -p "${dirOf dst}"
-      cp "${package}/${src}" "${dst}"
-    ''));
+      files =
+        with args;
+        [
+          {
+            src = js_prod_file;
+            dst = "./src/environmentd/src/http/static/js/vendor/${name}.js";
+          }
+          {
+            src = js_prod_file;
+            dst = "./src/prof-http/src/http/static/js/vendor/${name}.js";
+          }
+          {
+            src = js_dev_file;
+            dst = "./src/environmentd/src/http/static-dev/js/vendor/${name}.js";
+          }
+          {
+            src = js_dev_file;
+            dst = "./src/prof-http/src/http/static-dev/js/vendor/${name}.js";
+          }
+        ]
+        ++ lib.optionals (args ? css_file) [
+          {
+            src = css_file;
+            dst = "./src/environmentd/src/http/static/css/vendor/${name}.css";
+          }
+          {
+            src = css_file;
+            dst = "./src/prof-http/src/http/static/css/vendor/${name}.css";
+          }
+        ]
+        ++ lib.optionals (args ? extra_file) [
+          {
+            src = extra_file.src;
+            dst = "./src/environmentd/src/http/static/${extra_file.dst}";
+          }
+          {
+            src = extra_file.src;
+            dst = "./src/prof-http/src/http/static/${extra_file.dst}";
+          }
+        ];
+    in
+    lib.concatStringsSep "\n" (
+      lib.forEach files (
+        { src, dst }:
+        ''
+          mkdir -p "${dirOf dst}"
+          cp "${package}/${src}" "${dst}"
+        ''
+      )
+    );
 
   npmPackages = import ./npm_deps.nix;
 in
@@ -71,7 +112,7 @@ rustPlatform.buildRustPackage rec {
   env.PROTOC = "${protobuf}/bin/protoc";
   env.PROTOC_INCLUDE = "${protobuf}/include";
   # needed to dynamically link rdkafka
-  env.CARGO_FEATURE_DYNAMIC_LINKING=1;
+  env.CARGO_FEATURE_DYNAMIC_LINKING = 1;
 
   cargoLock = {
     lockFile = ./Cargo.lock;
@@ -94,20 +135,30 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  nativeBuildInputs = [
-    cmake
-    perl
-    pkg-config
-    rustPlatform.bindgenHook
-  ]
+  nativeBuildInputs =
+    [
+      cmake
+      perl
+      pkg-config
+      rustPlatform.bindgenHook
+    ]
     # Provides the mig command used by the krb5-src build script
     ++ lib.optional stdenv.hostPlatform.isDarwin bootstrap_cmds;
 
   # Needed to get openssl-sys to use pkg-config.
   OPENSSL_NO_VENDOR = 1;
 
-  buildInputs = [ openssl rdkafka libclang ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv DiskArbitration Foundation ];
+  buildInputs =
+    [
+      openssl
+      rdkafka
+      libclang
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libiconv
+      DiskArbitration
+      Foundation
+    ];
 
   # the check phase requires linking with rocksdb which can be a problem since
   # the rust rocksdb crate is not updated very often.
@@ -132,10 +183,14 @@ rustPlatform.buildRustPackage rec {
   '';
 
   meta = with lib; {
-    homepage    = "https://materialize.com";
+    homepage = "https://materialize.com";
     description = "Streaming SQL materialized view engine for real-time applications";
-    license     = licenses.bsl11;
-    platforms   = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
+    license = licenses.bsl11;
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-linux"
+    ];
     maintainers = [ maintainers.petrosagg ];
   };
 }
