From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] treewide: use new cargo fetcher nixfmt part
Date: Tue, 19 Nov 2024 13:14:29 +0000
Message-ID: <357263.patch.c4cdd71e047b@nixpkgs.nixlore.dev>
In-Reply-To: <357263@nixpkgs.nixlore.dev>
References: <357263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357263/commits/c4cdd71e047bdbf77ac73eb2b4dbdfa68323aa20
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/gurk-rs/default.nix    | 32 +++++----
 .../networking/mullvad/mullvad.nix            | 69 ++++++++++---------
 pkgs/by-name/as/asusctl/package.nix           | 34 +++++----
 pkgs/by-name/de/desktop-postflop/package.nix  | 21 +++---
 pkgs/by-name/io/ion/package.nix               |  7 +-
 pkgs/by-name/mo/moonfire-nvr/package.nix      | 43 +++++++-----
 pkgs/by-name/ne/neothesia/package.nix         | 37 ++++++----
 pkgs/by-name/rt/rtz/package.nix               | 39 ++++++-----
 8 files changed, 160 insertions(+), 122 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
index 6f4d824e173c..7bd8085d8915 100644
--- a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
@@ -1,12 +1,13 @@
-{ stdenv
-, lib
-, protobuf
-, rustPlatform
-, fetchFromGitHub
-, Cocoa
-, pkgsBuildHost
-, openssl
-, pkg-config
+{
+  stdenv,
+  lib,
+  protobuf,
+  rustPlatform,
+  fetchFromGitHub,
+  Cocoa,
+  pkgsBuildHost,
+  openssl,
+  pkg-config,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -28,12 +29,17 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-jTZ2wJPXj3nU7GVTfne64eSra+JuKhNryCtRZMKOE44=";
 
-  nativeBuildInputs = [ protobuf pkg-config ];
+  nativeBuildInputs = [
+    protobuf
+    pkg-config
+  ];
 
-  buildInputs = [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Cocoa ];
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Cocoa ];
 
-  NIX_LDFLAGS = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [ "-framework" "AppKit" ];
+  NIX_LDFLAGS = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+    "-framework"
+    "AppKit"
+  ];
 
   PROTOC = "${pkgsBuildHost.protobuf}/bin/protoc";
 
diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
index e70fa91f8f6a..a371f53fc682 100644
--- a/pkgs/applications/networking/mullvad/mullvad.nix
+++ b/pkgs/applications/networking/mullvad/mullvad.nix
@@ -1,20 +1,21 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, protobuf
-, makeWrapper
-, git
-, dbus
-, libnftnl
-, libmnl
-, libwg
-, enableOpenvpn ? true
-, openvpn-mullvad
-, shadowsocks-rust
-, installShellFiles
-, writeShellScriptBin
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  makeWrapper,
+  git,
+  dbus,
+  libnftnl,
+  libmnl,
+  libwg,
+  enableOpenvpn ? true,
+  openvpn-mullvad,
+  shadowsocks-rust,
+  installShellFiles,
+  writeShellScriptBin,
 }:
 let
   # NOTE(cole-h): This is necessary because wireguard-go-rs executes go in its build.rs (whose goal
@@ -75,23 +76,25 @@ rustPlatform.buildRustPackage rec {
       for bin in relay_list translations-converter tunnel-obfuscation; do
         mv "$out/bin/$bin" "$out/bin/mullvad-$bin"
       done
-    '' +
-    # Files necessary for OpenVPN tunnels to work.
-    lib.optionalString enableOpenvpn ''
-      mkdir -p $out/share/mullvad
-      cp dist-assets/ca.crt $out/share/mullvad
-      ln -s ${openvpn-mullvad}/bin/openvpn $out/share/mullvad
-      ln -s ${shadowsocks-rust}/bin/sslocal $out/share/mullvad
-      ln -s $out/lib/libtalpid_openvpn_plugin.so $out/share/mullvad
-    '' +
-    # Set the directory where Mullvad will look for its resources by default to
-    # `$out/share`, so that we can avoid putting the files in `$out/bin` --
-    # Mullvad defaults to looking inside the directory its binary is located in
-    # for its resources.
     ''
-      wrapProgram $out/bin/mullvad-daemon \
-        --set-default MULLVAD_RESOURCE_DIR "$out/share/mullvad"
-    '';
+    +
+      # Files necessary for OpenVPN tunnels to work.
+      lib.optionalString enableOpenvpn ''
+        mkdir -p $out/share/mullvad
+        cp dist-assets/ca.crt $out/share/mullvad
+        ln -s ${openvpn-mullvad}/bin/openvpn $out/share/mullvad
+        ln -s ${shadowsocks-rust}/bin/sslocal $out/share/mullvad
+        ln -s $out/lib/libtalpid_openvpn_plugin.so $out/share/mullvad
+      ''
+    +
+      # Set the directory where Mullvad will look for its resources by default to
+      # `$out/share`, so that we can avoid putting the files in `$out/bin` --
+      # Mullvad defaults to looking inside the directory its binary is located in
+      # for its resources.
+      ''
+        wrapProgram $out/bin/mullvad-daemon \
+          --set-default MULLVAD_RESOURCE_DIR "$out/share/mullvad"
+      '';
 
   passthru = {
     inherit libwg;
diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
index ab160092f156..0ea6dad0640e 100644
--- a/pkgs/by-name/as/asusctl/package.nix
+++ b/pkgs/by-name/as/asusctl/package.nix
@@ -1,17 +1,18 @@
-{ lib
-, rustPlatform
-, fetchFromGitLab
-, systemd
-, coreutils
-, gnugrep
-, pkg-config
-, fontconfig
-, libGL
-, libinput
-, libxkbcommon
-, mesa
-, seatd
-, wayland
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  systemd,
+  coreutils,
+  gnugrep,
+  pkg-config,
+  fontconfig,
+  libGL,
+  libinput,
+  libxkbcommon,
+  mesa,
+  seatd,
+  wayland,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -93,6 +94,9 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://gitlab.com/asus-linux/asusctl";
     license = licenses.mpl20;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ k900 aacebedo ];
+    maintainers = with maintainers; [
+      k900
+      aacebedo
+    ];
   };
 }
diff --git a/pkgs/by-name/de/desktop-postflop/package.nix b/pkgs/by-name/de/desktop-postflop/package.nix
index 0eb643a44b04..22ffb7d2b219 100644
--- a/pkgs/by-name/de/desktop-postflop/package.nix
+++ b/pkgs/by-name/de/desktop-postflop/package.nix
@@ -1,13 +1,14 @@
-{ lib
-, rustPlatform
-, buildNpmPackage
-, fetchFromGitHub
-, copyDesktopItems
-, makeDesktopItem
-, pkg-config
-, gtk3
-, libsoup
-, webkitgtk_4_0
+{
+  lib,
+  rustPlatform,
+  buildNpmPackage,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeDesktopItem,
+  pkg-config,
+  gtk3,
+  libsoup,
+  webkitgtk_4_0,
 }:
 
 rustPlatform.buildRustPackage rec {
diff --git a/pkgs/by-name/io/ion/package.nix b/pkgs/by-name/io/ion/package.nix
index 22fef6ee4f74..57af77aa3a60 100644
--- a/pkgs/by-name/io/ion/package.nix
+++ b/pkgs/by-name/io/ion/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitLab
+  fetchFromGitLab,
 }:
 
 rustPlatform.buildRustPackage {
@@ -40,7 +40,10 @@ rustPlatform.buildRustPackage {
     description = "Modern system shell with simple (and powerful) syntax";
     homepage = "https://gitlab.redox-os.org/redox-os/ion";
     license = licenses.mit;
-    maintainers = with maintainers; [dywedir arthsmn];
+    maintainers = with maintainers; [
+      dywedir
+      arthsmn
+    ];
     mainProgram = "ion";
     platforms = platforms.unix;
   };
diff --git a/pkgs/by-name/mo/moonfire-nvr/package.nix b/pkgs/by-name/mo/moonfire-nvr/package.nix
index 67e5f129927c..1b8179245d67 100644
--- a/pkgs/by-name/mo/moonfire-nvr/package.nix
+++ b/pkgs/by-name/mo/moonfire-nvr/package.nix
@@ -1,14 +1,15 @@
-{ lib
-, stdenv
-, rustPlatform
-, buildNpmPackage
-, fetchFromGitHub
-, pkg-config
-, ncurses
-, sqlite
-, testers
-, moonfire-nvr
-, darwin
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  buildNpmPackage,
+  fetchFromGitHub,
+  pkg-config,
+  ncurses,
+  sqlite,
+  testers,
+  moonfire-nvr,
+  darwin,
 }:
 
 let
@@ -33,7 +34,8 @@ let
       runHook postInstall
     '';
   };
-in rustPlatform.buildRustPackage {
+in
+rustPlatform.buildRustPackage {
   inherit pname version src;
 
   sourceRoot = "${src.name}/server";
@@ -51,12 +53,17 @@ in rustPlatform.buildRustPackage {
     pkg-config
   ];
 
-  buildInputs = [
-    ncurses
-    sqlite
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
-    Security
-  ]);
+  buildInputs =
+    [
+      ncurses
+      sqlite
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        Security
+      ]
+    );
 
   postInstall = ''
     mkdir -p $out/lib/ui
diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index f474a82d2bf1..fee2e7c1bafa 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -1,15 +1,16 @@
-{ rustPlatform
-, fetchFromGitHub
-, lib
-, ffmpeg
-, pkg-config
-, alsa-lib
-, wayland
-, makeWrapper
-, llvmPackages
-, libxkbcommon
-, vulkan-loader
-, xorg
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+  ffmpeg,
+  pkg-config,
+  alsa-lib,
+  wayland,
+  makeWrapper,
+  llvmPackages,
+  libxkbcommon,
+  vulkan-loader,
+  xorg,
 }:
 let
   version = "0.2.1";
@@ -49,7 +50,17 @@ rustPlatform.buildRustPackage {
   ];
 
   postInstall = ''
-    wrapProgram $out/bin/neothesia --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland libxkbcommon vulkan-loader xorg.libX11 xorg.libXcursor xorg.libXi xorg.libXrender ]}"
+    wrapProgram $out/bin/neothesia --prefix LD_LIBRARY_PATH : "${
+      lib.makeLibraryPath [
+        wayland
+        libxkbcommon
+        vulkan-loader
+        xorg.libX11
+        xorg.libXcursor
+        xorg.libXi
+        xorg.libXrender
+      ]
+    }"
     install -Dm 644 flatpak/com.github.polymeilex.neothesia.desktop $out/share/applications/com.github.polymeilex.neothesia.desktop
     install -Dm 644 flatpak/com.github.polymeilex.neothesia.png $out/share/icons/hicolor/256x256/apps/com.github.polymeilex.neothesia.png
   '';
diff --git a/pkgs/by-name/rt/rtz/package.nix b/pkgs/by-name/rt/rtz/package.nix
index a5f55342a13a..d48fa2dadd62 100644
--- a/pkgs/by-name/rt/rtz/package.nix
+++ b/pkgs/by-name/rt/rtz/package.nix
@@ -1,13 +1,14 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, fetchurl
-, pkg-config
-, bzip2
-, openssl
-, zstd
-, stdenv
-, darwin
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchurl,
+  pkg-config,
+  bzip2,
+  openssl,
+  zstd,
+  stdenv,
+  darwin,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -32,14 +33,16 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs = [
-    bzip2
-    openssl
-    zstd
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Security
-    darwin.apple_sdk.frameworks.SystemConfiguration
-  ];
+  buildInputs =
+    [
+      bzip2
+      openssl
+      zstd
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.SystemConfiguration
+    ];
 
   buildFeatures = [ "web" ];
 
