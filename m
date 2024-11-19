From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] treewide: use new cargo fetcher nixfmt part
Date: Tue, 19 Nov 2024 13:52:10 +0000
Message-ID: <357275.patch.fb320bd1d7a5@nixpkgs.nixlore.dev>
In-Reply-To: <357275@nixpkgs.nixlore.dev>
References: <357275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357275/commits/fb320bd1d7a55a2bc7b5b0501e572c9ae0d3c679
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/attic-client/package.nix      |  45 +++--
 pkgs/by-name/bw/bws/package.nix               |  50 +++---
 pkgs/by-name/co/cosmic-bg/package.nix         |  32 ++--
 .../by-name/co/cosmic-design-demo/package.nix |  46 +++--
 pkgs/by-name/co/cosmic-osd/package.nix        |  24 ++-
 pkgs/by-name/co/cosmic-randr/package.nix      |  20 ++-
 .../co/cosmic-workspaces-epoch/package.nix    |  30 ++--
 pkgs/by-name/es/espanso/package.nix           | 161 ++++++++++--------
 pkgs/by-name/mi/millet/package.nix            |  21 ++-
 pkgs/by-name/po/polarity/package.nix          |  16 +-
 10 files changed, 271 insertions(+), 174 deletions(-)

diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index 3433db9802ec..ef310913208d 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -1,14 +1,15 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, nix
-, nixosTests
-, boost
-, pkg-config
-, stdenv
-, installShellFiles
-, darwin
-, crates ? [ "attic-client" ]
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix,
+  nixosTests,
+  boost,
+  pkg-config,
+  stdenv,
+  installShellFiles,
+  darwin,
+  crates ? [ "attic-client" ],
 }:
 rustPlatform.buildRustPackage {
   pname = "attic";
@@ -26,12 +27,17 @@ rustPlatform.buildRustPackage {
     installShellFiles
   ];
 
-  buildInputs = [
-    nix
-    boost
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
-    SystemConfiguration
-  ]);
+  buildInputs =
+    [
+      nix
+      boost
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        SystemConfiguration
+      ]
+    );
 
   cargoLock = {
     lockFile = ./Cargo.lock;
@@ -66,7 +72,10 @@ rustPlatform.buildRustPackage {
     description = "Multi-tenant Nix Binary Cache";
     homepage = "https://github.com/zhaofengli/attic";
     license = licenses.asl20;
-    maintainers = with maintainers; [ zhaofengli aciceri ];
+    maintainers = with maintainers; [
+      zhaofengli
+      aciceri
+    ];
     platforms = platforms.linux ++ platforms.darwin;
     mainProgram = "attic";
   };
diff --git a/pkgs/by-name/bw/bws/package.nix b/pkgs/by-name/bw/bws/package.nix
index b1a0a0b1eac5..2ac9c5a0a26c 100644
--- a/pkgs/by-name/bw/bws/package.nix
+++ b/pkgs/by-name/bw/bws/package.nix
@@ -1,14 +1,15 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, installShellFiles
-, pkg-config
-, oniguruma
-, openssl
-, stdenv
-, darwin
-, python3
-, perl
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  oniguruma,
+  openssl,
+  stdenv,
+  darwin,
+  python3,
+  perl,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -29,17 +30,20 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  nativeBuildInputs = [
-    installShellFiles
-    pkg-config
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    perl
-  ];
+  nativeBuildInputs =
+    [
+      installShellFiles
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      perl
+    ];
 
   buildInputs =
     [
       oniguruma
-    ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
       openssl
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -51,9 +55,15 @@ rustPlatform.buildRustPackage rec {
     RUSTONIG_SYSTEM_LIBONIG = true;
   };
 
-  cargoBuildFlags = [ "--package" "bws" ];
+  cargoBuildFlags = [
+    "--package"
+    "bws"
+  ];
 
-  cargoTestFlags = [ "--package" "bws" ];
+  cargoTestFlags = [
+    "--package"
+    "bws"
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd bws \
diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
index e3d162d471ba..627247a66e8b 100644
--- a/pkgs/by-name/co/cosmic-bg/package.nix
+++ b/pkgs/by-name/co/cosmic-bg/package.nix
@@ -1,12 +1,13 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, just
-, pkg-config
-, makeBinaryWrapper
-, libxkbcommon
-, wayland
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  just,
+  pkg-config,
+  makeBinaryWrapper,
+  libxkbcommon,
+  wayland,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,8 +28,15 @@ rustPlatform.buildRustPackage rec {
     substituteInPlace justfile --replace-fail '#!/usr/bin/env' "#!$(command -v env)"
   '';
 
-  nativeBuildInputs = [ just pkg-config makeBinaryWrapper ];
-  buildInputs = [ libxkbcommon wayland ];
+  nativeBuildInputs = [
+    just
+    pkg-config
+    makeBinaryWrapper
+  ];
+  buildInputs = [
+    libxkbcommon
+    wayland
+  ];
 
   dontUseJustBuild = true;
 
@@ -43,7 +51,7 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     wrapProgram $out/bin/cosmic-bg \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [wayland]}"
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
   '';
 
   meta = with lib; {
diff --git a/pkgs/by-name/co/cosmic-design-demo/package.nix b/pkgs/by-name/co/cosmic-design-demo/package.nix
index 241f8c7b310f..2f003b482f2f 100644
--- a/pkgs/by-name/co/cosmic-design-demo/package.nix
+++ b/pkgs/by-name/co/cosmic-design-demo/package.nix
@@ -1,17 +1,18 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, cmake
-, just
-, pkg-config
-, expat
-, libxkbcommon
-, fontconfig
-, freetype
-, wayland
-, makeBinaryWrapper
-, cosmic-icons
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  just,
+  pkg-config,
+  expat,
+  libxkbcommon,
+  fontconfig,
+  freetype,
+  wayland,
+  makeBinaryWrapper,
+  cosmic-icons,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -28,8 +29,19 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-czfDtiSEmzmcLfpqv0/8sP8zDAEKh+pkQkGXdd5NskM=";
 
-  nativeBuildInputs = [ cmake just pkg-config makeBinaryWrapper ];
-  buildInputs = [ libxkbcommon expat fontconfig freetype wayland ];
+  nativeBuildInputs = [
+    cmake
+    just
+    pkg-config
+    makeBinaryWrapper
+  ];
+  buildInputs = [
+    libxkbcommon
+    expat
+    fontconfig
+    freetype
+    wayland
+  ];
 
   dontUseJustBuild = true;
 
@@ -45,7 +57,7 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     wrapProgram "$out/bin/cosmic-design-demo" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [wayland]}" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}" \
       --suffix XDG_DATA_DIRS : "${cosmic-icons}/share"
   '';
 
diff --git a/pkgs/by-name/co/cosmic-osd/package.nix b/pkgs/by-name/co/cosmic-osd/package.nix
index a3cf2b700d3f..005826ba40b6 100644
--- a/pkgs/by-name/co/cosmic-osd/package.nix
+++ b/pkgs/by-name/co/cosmic-osd/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, fetchFromGitHub
-, rustPlatform
-, pkg-config
-, libxkbcommon
-, pulseaudio
-, udev
-, wayland
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  libxkbcommon,
+  pulseaudio,
+  udev,
+  wayland,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -23,7 +24,12 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-Db1a1FusUdO7rQb0jfznaFNaJjdS9XSDGCMuzV1D79A=";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libxkbcommon pulseaudio wayland udev ];
+  buildInputs = [
+    libxkbcommon
+    pulseaudio
+    wayland
+    udev
+  ];
 
   env.POLKIT_AGENT_HELPER_1 = "/run/wrappers/bin/polkit-agent-helper-1";
 
diff --git a/pkgs/by-name/co/cosmic-randr/package.nix b/pkgs/by-name/co/cosmic-randr/package.nix
index db4fe5df9524..d898ae8733fd 100644
--- a/pkgs/by-name/co/cosmic-randr/package.nix
+++ b/pkgs/by-name/co/cosmic-randr/package.nix
@@ -1,10 +1,11 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, just
-, pkg-config
-, wayland
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  just,
+  pkg-config,
+  wayland,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -21,7 +22,10 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-S5zvh/pJA3JMwQ3K5RPPHuHKLQA9g1Ae7NLWgy9b5FA=";
 
-  nativeBuildInputs = [ just pkg-config ];
+  nativeBuildInputs = [
+    just
+    pkg-config
+  ];
   buildInputs = [ wayland ];
 
   dontUseJustBuild = true;
diff --git a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
index 7e7e53306a41..c8566601240e 100644
--- a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
+++ b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
@@ -1,13 +1,14 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, libxkbcommon
-, libinput
-, libglvnd
-, mesa
-, udev
-, wayland
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libxkbcommon,
+  libinput,
+  libglvnd,
+  mesa,
+  udev,
+  wayland,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,7 +28,14 @@ rustPlatform.buildRustPackage rec {
   separateDebugInfo = true;
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libxkbcommon libinput libglvnd mesa udev wayland ];
+  buildInputs = [
+    libxkbcommon
+    libinput
+    libglvnd
+    mesa
+    udev
+    wayland
+  ];
 
   postInstall = ''
     mkdir -p $out/share/{applications,icons/hicolor/scalable/apps}
diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index 4e4e27f749fc..636bec07ee1e 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -1,29 +1,30 @@
-{ lib
-, coreutils
-, fetchFromGitHub
-, rustPlatform
-, pkg-config
-, extra-cmake-modules
-, dbus
-, libX11
-, libXi
-, libXtst
-, libnotify
-, libxkbcommon
-, openssl
-, xclip
-, xdotool
-, setxkbmap
-, wl-clipboard
-, wxGTK32
-, makeWrapper
-, stdenv
-, apple-sdk_11
-, darwinMinVersionHook
-, waylandSupport ? false
-, x11Support ? stdenv.hostPlatform.isLinux
-, testers
-, espanso
+{
+  lib,
+  coreutils,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  extra-cmake-modules,
+  dbus,
+  libX11,
+  libXi,
+  libXtst,
+  libnotify,
+  libxkbcommon,
+  openssl,
+  xclip,
+  xdotool,
+  setxkbmap,
+  wl-clipboard,
+  wxGTK32,
+  makeWrapper,
+  stdenv,
+  apple-sdk_11,
+  darwinMinVersionHook,
+  waylandSupport ? false,
+  x11Support ? stdenv.hostPlatform.isLinux,
+  testers,
+  espanso,
 }:
 # espanso does not support building with both X11 and Wayland support at the same time
 assert stdenv.hostPlatform.isLinux -> x11Support != waylandSupport;
@@ -56,35 +57,44 @@ rustPlatform.buildRustPackage rec {
 
   # Ref: https://github.com/espanso/espanso/blob/78df1b704fe2cc5ea26f88fdc443b6ae1df8a989/scripts/build_binary.rs#LL49C3-L62C4
   buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "modulo"
-  ] ++ lib.optionals waylandSupport [
-    "wayland"
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "vendored-tls"
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "native-tls"
-  ];
+  buildFeatures =
+    [
+      "modulo"
+    ]
+    ++ lib.optionals waylandSupport [
+      "wayland"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      "vendored-tls"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "native-tls"
+    ];
 
-  buildInputs = [
-    wxGTK32
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    openssl
-    dbus
-    libnotify
-    libxkbcommon
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_11
-    (darwinMinVersionHook "10.13")
-  ] ++ lib.optionals waylandSupport [
-    wl-clipboard
-  ] ++ lib.optionals x11Support [
-    libXi
-    libXtst
-    libX11
-    xclip
-    xdotool
-  ];
+  buildInputs =
+    [
+      wxGTK32
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      openssl
+      dbus
+      libnotify
+      libxkbcommon
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+      (darwinMinVersionHook "10.13")
+    ]
+    ++ lib.optionals waylandSupport [
+      wl-clipboard
+    ]
+    ++ lib.optionals x11Support [
+      libXi
+      libXtst
+      libX11
+      xclip
+      xdotool
+    ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace scripts/create_bundle.sh \
@@ -101,21 +111,28 @@ rustPlatform.buildRustPackage rec {
   doCheck = false;
 
   postInstall =
-    if stdenv.hostPlatform.isDarwin then ''
-      EXEC_PATH=$out/bin/espanso BUILD_ARCH=current ${stdenv.shell} ./scripts/create_bundle.sh
-    '' else ''
-      wrapProgram $out/bin/espanso \
-        --prefix PATH : ${lib.makeBinPath (
-          lib.optionals stdenv.hostPlatform.isLinux [
-            libnotify
-            setxkbmap
-          ] ++ lib.optionals waylandSupport [
-            wl-clipboard
-          ] ++ lib.optionals x11Support [
-            xclip
-          ]
-        )}
-    '';
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        EXEC_PATH=$out/bin/espanso BUILD_ARCH=current ${stdenv.shell} ./scripts/create_bundle.sh
+      ''
+    else
+      ''
+        wrapProgram $out/bin/espanso \
+          --prefix PATH : ${
+            lib.makeBinPath (
+              lib.optionals stdenv.hostPlatform.isLinux [
+                libnotify
+                setxkbmap
+              ]
+              ++ lib.optionals waylandSupport [
+                wl-clipboard
+              ]
+              ++ lib.optionals x11Support [
+                xclip
+              ]
+            )
+          }
+      '';
 
   passthru.tests.version = testers.testVersion {
     package = espanso;
@@ -128,7 +145,11 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "espanso";
     homepage = "https://espanso.org";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ kimat pyrox0 n8henrie ];
+    maintainers = with maintainers; [
+      kimat
+      pyrox0
+      n8henrie
+    ];
     platforms = platforms.unix;
 
     longDescription = ''
diff --git a/pkgs/by-name/mi/millet/package.nix b/pkgs/by-name/mi/millet/package.nix
index 36e78863deb6..5b6ea76957fd 100644
--- a/pkgs/by-name/mi/millet/package.nix
+++ b/pkgs/by-name/mi/millet/package.nix
@@ -1,4 +1,8 @@
-{ lib, rustPlatform, fetchFromGitHub }:
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "millet";
@@ -23,15 +27,24 @@ rustPlatform.buildRustPackage rec {
     rm .cargo/config.toml
   '';
 
-  cargoBuildFlags = [ "--package" "millet-ls" ];
+  cargoBuildFlags = [
+    "--package"
+    "millet-ls"
+  ];
 
-  cargoTestFlags = [ "--package" "millet-ls" ];
+  cargoTestFlags = [
+    "--package"
+    "millet-ls"
+  ];
 
   meta = with lib; {
     description = "Language server for Standard ML";
     homepage = "https://github.com/azdavis/millet";
     changelog = "https://github.com/azdavis/millet/blob/v${version}/docs/CHANGELOG.md";
-    license = [ licenses.mit /* or */ licenses.asl20 ];
+    license = [
+      licenses.mit # or
+      licenses.asl20
+    ];
     maintainers = [ ];
     mainProgram = "millet-ls";
   };
diff --git a/pkgs/by-name/po/polarity/package.nix b/pkgs/by-name/po/polarity/package.nix
index 7ae41d90317d..5d2400f2e739 100644
--- a/pkgs/by-name/po/polarity/package.nix
+++ b/pkgs/by-name/po/polarity/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, fetchFromGitHub
-, rustPlatform
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -16,14 +17,19 @@ rustPlatform.buildRustPackage rec {
 
   cargoLock = {
     lockFile = ./Cargo.lock;
-    outputHashes = { "codespan-0.11.1" = "sha256-Wq99v77bqSGIOK/iyv+x/EG1563XSeaTDW5K2X3kSXU="; };
+    outputHashes = {
+      "codespan-0.11.1" = "sha256-Wq99v77bqSGIOK/iyv+x/EG1563XSeaTDW5K2X3kSXU=";
+    };
   };
 
   meta = {
     description = "A Language with Dependent Data and Codata Types";
     homepage = "https://polarity-lang.github.io/";
     changelog = "https://github.com/polarity-lang/polarity/blob/${src.rev}/CHANGELOG.md";
-    license = with lib.licenses; [ mit asl20 ];
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
     maintainers = [ lib.maintainers.mangoiv ];
     mainProgram = "pol";
     platforms = lib.platforms.all;
