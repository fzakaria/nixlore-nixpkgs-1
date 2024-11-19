From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] treewide: use new cargo fetcher nixfmt part
Date: Tue, 19 Nov 2024 13:49:14 +0000
Message-ID: <357274.patch.a4fdb809f4c8@nixpkgs.nixlore.dev>
In-Reply-To: <357274@nixpkgs.nixlore.dev>
References: <357274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357274/commits/a4fdb809f4c8a9010a92cd18c04223b896d37eca
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bite/package.nix              |  7 +-
 pkgs/by-name/bp/bpf-linker/package.nix        | 28 ++++--
 pkgs/by-name/ci/cicero-tui/package.nix        | 17 ++--
 pkgs/by-name/ci/ciel/package.nix              | 48 ++++++----
 pkgs/by-name/co/cosmic-applibrary/package.nix | 19 ++--
 pkgs/by-name/eg/egglog/package.nix            |  7 +-
 pkgs/by-name/ha/halloy/package.nix            | 31 ++++---
 pkgs/by-name/kc/kclvm/package.nix             | 41 +++++----
 pkgs/by-name/la/lazymc/package.nix            | 17 ++--
 pkgs/by-name/sn/snx-rs/package.nix            | 22 ++++-
 pkgs/by-name/wa/watchmate/package.nix         | 91 ++++++++++---------
 11 files changed, 196 insertions(+), 132 deletions(-)

diff --git a/pkgs/by-name/bi/bite/package.nix b/pkgs/by-name/bi/bite/package.nix
index 4dd9e4384142..c921f5b939f9 100644
--- a/pkgs/by-name/bi/bite/package.nix
+++ b/pkgs/by-name/bi/bite/package.nix
@@ -95,7 +95,10 @@ rustPlatform.buildRustPackage rec {
       icon = "bite";
       desktopName = "BiTE";
       comment = meta.description;
-      categories = ["Development" "Utility"];
+      categories = [
+        "Development"
+        "Utility"
+      ];
     })
   ];
 
@@ -103,7 +106,7 @@ rustPlatform.buildRustPackage rec {
     description = "Disassembler focused on comprehensive rust support";
     homepage = "https://github.com/WINSDK/bite";
     license = licenses.mit;
-    maintainers = with maintainers; [vinnymeller];
+    maintainers = with maintainers; [ vinnymeller ];
     mainProgram = "bite";
     broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
   };
diff --git a/pkgs/by-name/bp/bpf-linker/package.nix b/pkgs/by-name/bp/bpf-linker/package.nix
index 8c044c58622c..721c910d7833 100644
--- a/pkgs/by-name/bp/bpf-linker/package.nix
+++ b/pkgs/by-name/bp/bpf-linker/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, llvmPackages_19
-, zlib
-, ncurses
-, libxml2
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  llvmPackages_19,
+  zlib,
+  ncurses,
+  libxml2,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -29,7 +30,11 @@ rustPlatform.buildRustPackage rec {
   buildNoDefaultFeatures = true;
 
   nativeBuildInputs = [ llvmPackages_19.llvm ];
-  buildInputs = [ zlib ncurses libxml2 ];
+  buildInputs = [
+    zlib
+    ncurses
+    libxml2
+  ];
 
   # fails with: couldn't find crate `core` with expected target triple bpfel-unknown-none
   # rust-src and `-Z build-std=core` are required to properly run the tests
@@ -39,7 +44,10 @@ rustPlatform.buildRustPackage rec {
     description = "Simple BPF static linker";
     mainProgram = "bpf-linker";
     homepage = "https://github.com/aya-rs/bpf-linker";
-    license = with licenses; [ asl20 mit ];
+    license = with licenses; [
+      asl20
+      mit
+    ];
     maintainers = with maintainers; [ nickcao ];
     # llvm-sys crate locates llvm by calling llvm-config
     # which is not available when cross compiling
diff --git a/pkgs/by-name/ci/cicero-tui/package.nix b/pkgs/by-name/ci/cicero-tui/package.nix
index 0ab33112a6e3..fef7e630400d 100644
--- a/pkgs/by-name/ci/cicero-tui/package.nix
+++ b/pkgs/by-name/ci/cicero-tui/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, cmake
-, pkg-config
-, expat
-, fontconfig
-, freetype
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  expat,
+  fontconfig,
+  freetype,
 }:
 
 rustPlatform.buildRustPackage rec {
diff --git a/pkgs/by-name/ci/ciel/package.nix b/pkgs/by-name/ci/ciel/package.nix
index cb1384869557..fa603f3d9f26 100644
--- a/pkgs/by-name/ci/ciel/package.nix
+++ b/pkgs/by-name/ci/ciel/package.nix
@@ -1,16 +1,17 @@
-{ lib
-, bash
-, dbus
-, fetchFromGitHub
-, installShellFiles
-, libgit2
-, libssh2
-, openssl
-, pkg-config
-, rustPlatform
-, systemd
-, xz
-, zlib
+{
+  lib,
+  bash,
+  dbus,
+  fetchFromGitHub,
+  installShellFiles,
+  libgit2,
+  libssh2,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  systemd,
+  xz,
+  zlib,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,11 +32,23 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  nativeBuildInputs = [ pkg-config installShellFiles ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
 
   # ciel has plugins which is actually bash scripts.
   # Therefore, bash is required for plugins to work.
-  buildInputs = [ bash systemd dbus openssl libssh2 libgit2 xz zlib ];
+  buildInputs = [
+    bash
+    systemd
+    dbus
+    openssl
+    libssh2
+    libgit2
+    xz
+    zlib
+  ];
 
   postInstall = ''
     mv -v "$out/bin/ciel-rs" "$out/bin/ciel"
@@ -55,7 +68,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/AOSC-Dev/ciel-rs";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ A1ca7raz yisuidenghua ];
+    maintainers = with maintainers; [
+      A1ca7raz
+      yisuidenghua
+    ];
     mainProgram = "ciel";
   };
 }
diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
index 792026af21dd..0dd7624df4ed 100644
--- a/pkgs/by-name/co/cosmic-applibrary/package.nix
+++ b/pkgs/by-name/co/cosmic-applibrary/package.nix
@@ -1,12 +1,13 @@
-{ lib
-, fetchFromGitHub
-, stdenv
-, rustPlatform
-, just
-, pkg-config
-, makeBinaryWrapper
-, libxkbcommon
-, wayland
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  rustPlatform,
+  just,
+  pkg-config,
+  makeBinaryWrapper,
+  libxkbcommon,
+  wayland,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "cosmic-applibrary";
diff --git a/pkgs/by-name/eg/egglog/package.nix b/pkgs/by-name/eg/egglog/package.nix
index f730d0ec55ea..1e947e1cfcb3 100644
--- a/pkgs/by-name/eg/egglog/package.nix
+++ b/pkgs/by-name/eg/egglog/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
 }:
 
 rustPlatform.buildRustPackage {
diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 678525c614dd..80580179a7c3 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -102,28 +102,33 @@ rustPlatform.buildRustPackage rec {
     ''
   );
 
-  postInstall = ''
-    install -Dm644 assets/linux/icons/hicolor/128x128/apps/org.squidowl.halloy.png \
-      $out/share/icons/hicolor/128x128/apps/org.squidowl.halloy.png
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    APP_DIR="$out/Applications/Halloy.app/Contents"
+  postInstall =
+    ''
+      install -Dm644 assets/linux/icons/hicolor/128x128/apps/org.squidowl.halloy.png \
+        $out/share/icons/hicolor/128x128/apps/org.squidowl.halloy.png
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      APP_DIR="$out/Applications/Halloy.app/Contents"
 
-    mkdir -p "$APP_DIR/MacOS"
-    cp -r ${src}/assets/macos/Halloy.app/Contents/* "$APP_DIR"
+      mkdir -p "$APP_DIR/MacOS"
+      cp -r ${src}/assets/macos/Halloy.app/Contents/* "$APP_DIR"
 
-    substituteInPlace "$APP_DIR/Info.plist" \
-      --replace-fail "{{ VERSION }}" "${version}" \
-      --replace-fail "{{ BUILD }}" "${version}-nixpkgs"
+      substituteInPlace "$APP_DIR/Info.plist" \
+        --replace-fail "{{ VERSION }}" "${version}" \
+        --replace-fail "{{ BUILD }}" "${version}-nixpkgs"
 
-    makeWrapper "$out/bin/halloy" "$APP_DIR/MacOS/halloy"
-  '';
+      makeWrapper "$out/bin/halloy" "$APP_DIR/MacOS/halloy"
+    '';
 
   meta = with lib; {
     description = "IRC application";
     homepage = "https://github.com/squidowl/halloy";
     changelog = "https://github.com/squidowl/halloy/blob/${version}/CHANGELOG.md";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ fab iivusly ];
+    maintainers = with maintainers; [
+      fab
+      iivusly
+    ];
     mainProgram = "halloy";
   };
 }
diff --git a/pkgs/by-name/kc/kclvm/package.nix b/pkgs/by-name/kc/kclvm/package.nix
index 76774e510cad..00ed9e182150 100644
--- a/pkgs/by-name/kc/kclvm/package.nix
+++ b/pkgs/by-name/kc/kclvm/package.nix
@@ -1,12 +1,12 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, protobuf
-, pkg-config
-, darwin
-, rustc
-,
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  protobuf,
+  pkg-config,
+  darwin,
+  rustc,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "kclvm";
@@ -28,18 +28,22 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  buildInputs = [ rustc ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Security
-    darwin.apple_sdk.frameworks.CoreServices
-    darwin.apple_sdk.frameworks.SystemConfiguration
-  ];
-
+  buildInputs =
+    [ rustc ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.CoreServices
+      darwin.apple_sdk.frameworks.SystemConfiguration
+    ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     install_name_tool -id $out/lib/libkclvm_cli_cdylib.dylib $out/lib/libkclvm_cli_cdylib.dylib
   '';
 
-  nativeBuildInputs = [ pkg-config protobuf ];
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
 
   patches = [ ./enable_protoc_env.patch ];
 
@@ -51,6 +55,9 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/kcl-lang/kcl";
     license = licenses.asl20;
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ selfuryon peefy ];
+    maintainers = with maintainers; [
+      selfuryon
+      peefy
+    ];
   };
 }
diff --git a/pkgs/by-name/la/lazymc/package.nix b/pkgs/by-name/la/lazymc/package.nix
index 8df8352d8a51..75a6c1536c7f 100644
--- a/pkgs/by-name/la/lazymc/package.nix
+++ b/pkgs/by-name/la/lazymc/package.nix
@@ -1,10 +1,10 @@
 {
-  lib
-, rustPlatform
-, fetchFromGitHub
-, stdenv
-, darwin
-, nix-update-script
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -35,7 +35,10 @@ rustPlatform.buildRustPackage rec {
     description = "Remote wake-up daemon for minecraft servers";
     homepage = "https://github.com/timvisee/lazymc";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ h7x4 dandellion ];
+    maintainers = with maintainers; [
+      h7x4
+      dandellion
+    ];
     platforms = platforms.unix;
     mainProgram = "lazymc";
   };
diff --git a/pkgs/by-name/sn/snx-rs/package.nix b/pkgs/by-name/sn/snx-rs/package.nix
index 29468c2f669f..47b9d282f66c 100644
--- a/pkgs/by-name/sn/snx-rs/package.nix
+++ b/pkgs/by-name/sn/snx-rs/package.nix
@@ -1,4 +1,15 @@
-{ fetchFromGitHub, rustPlatform, lib, pkg-config, openssl, glib, atk, gtk3, libsoup, webkitgtk_4_1 }:
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+  pkg-config,
+  openssl,
+  glib,
+  atk,
+  gtk3,
+  libsoup,
+  webkitgtk_4_1,
+}:
 rustPlatform.buildRustPackage {
   pname = "snx-rs";
   version = "2.2.3";
@@ -11,7 +22,14 @@ rustPlatform.buildRustPackage {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl glib atk gtk3 libsoup webkitgtk_4_1 ];
+  buildInputs = [
+    openssl
+    glib
+    atk
+    gtk3
+    libsoup
+    webkitgtk_4_1
+  ];
 
   checkFlags = [
     "--skip=platform::linux::net::tests::test_default_ip"
diff --git a/pkgs/by-name/wa/watchmate/package.nix b/pkgs/by-name/wa/watchmate/package.nix
index eebcc3cce011..f7be89bed47e 100644
--- a/pkgs/by-name/wa/watchmate/package.nix
+++ b/pkgs/by-name/wa/watchmate/package.nix
@@ -10,57 +10,58 @@
   openssl,
   wrapGAppsHook4,
   glib,
-}: let
+}:
+let
   releaseVersion = "0.5.2";
 in
-  rustPlatform.buildRustPackage rec {
-    pname = "watchmate";
-    version = "${releaseVersion}-unstable-2024-08-13";
+rustPlatform.buildRustPackage rec {
+  pname = "watchmate";
+  version = "${releaseVersion}-unstable-2024-08-13";
 
-    src = fetchFromGitHub {
-      owner = "azymohliad";
-      repo = "watchmate";
-      rev = "e05edfae94a1973110c6f40f25133d5979f485ab";
-      hash = "sha256-fHWxn7hFx/9cnLlCHIC6hIJaLd1U3Ii9mJgTJ+Hw63M=";
-    };
+  src = fetchFromGitHub {
+    owner = "azymohliad";
+    repo = "watchmate";
+    rev = "e05edfae94a1973110c6f40f25133d5979f485ab";
+    hash = "sha256-fHWxn7hFx/9cnLlCHIC6hIJaLd1U3Ii9mJgTJ+Hw63M=";
+  };
 
-    cargoLock = {
-      lockFile = ./Cargo.lock;
-      outputHashes = {
-        "mpris2-zbus-0.1.0" = "sha256-a/cvbB0M9cUd8RP5XxgHRbJ/i/UKAEK4DTwwUU69IuY=";
-      };
+  cargoLock = {
+    lockFile = ./Cargo.lock;
+    outputHashes = {
+      "mpris2-zbus-0.1.0" = "sha256-a/cvbB0M9cUd8RP5XxgHRbJ/i/UKAEK4DTwwUU69IuY=";
     };
+  };
 
-    nativeBuildInputs = [
-      pkg-config
-      wrapGAppsHook4
-      glib
-    ];
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+    glib
+  ];
 
-    buildInputs = [
-      gtk4
-      libadwaita
-      bluez
-      dbus
-      openssl
-    ];
+  buildInputs = [
+    gtk4
+    libadwaita
+    bluez
+    dbus
+    openssl
+  ];
 
-    postInstall = ''
-      install -Dm444 assets/io.gitlab.azymohliad.WatchMate.desktop -t $out/share/applications/
-      install -Dm444 assets/io.gitlab.azymohliad.WatchMate.metainfo.xml -t $out/share/metainfo/
-      install -Dm444 assets/io.gitlab.azymohliad.WatchMate.gschema.xml -t $out/share/glib-2.0/schemas/
-      glib-compile-schemas $out/share/glib-2.0/schemas/
-      install -Dm444 assets/icons/io.gitlab.azymohliad.WatchMate.svg -t $out/share/icons/hicolor/scalable/apps/
-      install -Dm444 assets/icons/io.gitlab.azymohliad.WatchMate-symbolic.svg -t $out/share/icons/hicolor/scalable/apps/
-    '';
+  postInstall = ''
+    install -Dm444 assets/io.gitlab.azymohliad.WatchMate.desktop -t $out/share/applications/
+    install -Dm444 assets/io.gitlab.azymohliad.WatchMate.metainfo.xml -t $out/share/metainfo/
+    install -Dm444 assets/io.gitlab.azymohliad.WatchMate.gschema.xml -t $out/share/glib-2.0/schemas/
+    glib-compile-schemas $out/share/glib-2.0/schemas/
+    install -Dm444 assets/icons/io.gitlab.azymohliad.WatchMate.svg -t $out/share/icons/hicolor/scalable/apps/
+    install -Dm444 assets/icons/io.gitlab.azymohliad.WatchMate-symbolic.svg -t $out/share/icons/hicolor/scalable/apps/
+  '';
 
-    meta = with lib; {
-      description = "PineTime smart watch companion app for Linux phone and desktop";
-      mainProgram = "watchmate";
-      homepage = "https://github.com/azymohliad/watchmate";
-      changelog = "https://github.com/azymohliad/watchmate/raw/v${releaseVersion}/CHANGELOG.md";
-      license = licenses.gpl3Plus;
-      maintainers = with maintainers; [chuangzhu];
-      platforms = platforms.linux;
-    };
-  }
+  meta = with lib; {
+    description = "PineTime smart watch companion app for Linux phone and desktop";
+    mainProgram = "watchmate";
+    homepage = "https://github.com/azymohliad/watchmate";
+    changelog = "https://github.com/azymohliad/watchmate/raw/v${releaseVersion}/CHANGELOG.md";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ chuangzhu ];
+    platforms = platforms.linux;
+  };
+}
