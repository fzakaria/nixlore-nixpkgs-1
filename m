From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] treewide: use new cargo fetcher nixfmt part
Date: Tue, 19 Nov 2024 13:16:22 +0000
Message-ID: <357264.patch.f01c42180547@nixpkgs.nixlore.dev>
In-Reply-To: <357264@nixpkgs.nixlore.dev>
References: <357264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357264/commits/f01c421805472d97edc18f7d4548e0913e8211ca
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/solana-validator/default.nix  | 139 +++++++++++-------
 .../manual-packages/tsc/package.nix           |  16 +-
 pkgs/applications/misc/anup/default.nix       |  24 ++-
 .../system/coolercontrol/coolercontrold.nix   |  18 ++-
 .../by-name/ag/age-plugin-yubikey/package.nix |  39 +++--
 pkgs/by-name/gd/gdrive3/package.nix           |  11 +-
 pkgs/by-name/gi/gir-rs/package.nix            |   6 +-
 pkgs/by-name/ju/jumpy/package.nix             |  74 ++++++----
 .../li/lightdm-mobile-greeter/package.nix     |  29 ++--
 .../zpool-auto-expand-partitions/package.nix  |  15 +-
 10 files changed, 220 insertions(+), 151 deletions(-)

diff --git a/pkgs/applications/blockchains/solana-validator/default.nix b/pkgs/applications/blockchains/solana-validator/default.nix
index 5b18f5fc4cc4..6bd845a59d99 100644
--- a/pkgs/applications/blockchains/solana-validator/default.nix
+++ b/pkgs/applications/blockchains/solana-validator/default.nix
@@ -1,45 +1,48 @@
 # largely inspired from https://github.com/saber-hq/saber-overlay/blob/master/packages/solana/solana.nix
 
-{ stdenv
-, fetchFromGitHub
-, lib
-, rustPlatform
-, pkg-config
-, darwin
-, udev
-, zlib
-, protobuf
-, openssl
-, libclang
-, libcxx
-, rocksdb_8_3
-, rustfmt
-, perl
-, hidapi
-, solanaPkgs ? [
-    "solana"
-    "solana-bench-tps"
-    "solana-faucet"
-    "solana-gossip"
-    "solana-install"
-    "solana-keygen"
-    "solana-ledger-tool"
-    "solana-log-analyzer"
-    "solana-net-shaper"
-    "solana-validator"
-    "cargo-build-bpf"
-    "cargo-test-bpf"
-    "solana-dos"
-    "solana-install-init"
-    "solana-stake-accounts"
-    "solana-test-validator"
-    "solana-tokens"
-    "solana-watchtower"
-  ] ++ [
-    # XXX: Ensure `solana-genesis` is built LAST!
-    # See https://github.com/solana-labs/solana/issues/5826
-    "solana-genesis"
-  ]
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+  pkg-config,
+  darwin,
+  udev,
+  zlib,
+  protobuf,
+  openssl,
+  libclang,
+  libcxx,
+  rocksdb_8_3,
+  rustfmt,
+  perl,
+  hidapi,
+  solanaPkgs ?
+    [
+      "solana"
+      "solana-bench-tps"
+      "solana-faucet"
+      "solana-gossip"
+      "solana-install"
+      "solana-keygen"
+      "solana-ledger-tool"
+      "solana-log-analyzer"
+      "solana-net-shaper"
+      "solana-validator"
+      "cargo-build-bpf"
+      "cargo-test-bpf"
+      "solana-dos"
+      "solana-install-init"
+      "solana-stake-accounts"
+      "solana-test-validator"
+      "solana-tokens"
+      "solana-watchtower"
+    ]
+    ++ [
+      # XXX: Ensure `solana-genesis` is built LAST!
+      # See https://github.com/solana-labs/solana/issues/5826
+      "solana-genesis"
+    ],
 }:
 let
   pinData = lib.importJSON ./pin.json;
@@ -47,7 +50,12 @@ let
   hash = pinData.hash;
   rocksdb = rocksdb_8_3;
   inherit (darwin.apple_sdk_11_0) Libsystem;
-  inherit (darwin.apple_sdk_11_0.frameworks) System IOKit AppKit Security;
+  inherit (darwin.apple_sdk_11_0.frameworks)
+    System
+    IOKit
+    AppKit
+    Security
+    ;
 in
 rustPlatform.buildRustPackage rec {
   pname = "solana-validator";
@@ -73,27 +81,46 @@ rustPlatform.buildRustPackage rec {
   # weird errors. see https://github.com/NixOS/nixpkgs/issues/52447#issuecomment-852079285
   # LLVM_CONFIG_PATH = "${llvm}/bin/llvm-config";
 
-  nativeBuildInputs = [ pkg-config protobuf rustfmt perl rustPlatform.bindgenHook ];
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+    rustfmt
+    perl
+    rustPlatform.bindgenHook
+  ];
   buildInputs =
-    [ openssl zlib libclang hidapi ] ++ (lib.optionals stdenv.hostPlatform.isLinux [ udev ])
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security System Libsystem libcxx ];
+    [
+      openssl
+      zlib
+      libclang
+      hidapi
+    ]
+    ++ (lib.optionals stdenv.hostPlatform.isLinux [ udev ])
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Security
+      System
+      Libsystem
+      libcxx
+    ];
   strictDeps = true;
 
   doCheck = false;
 
-  env = {
-    # Used by build.rs in the rocksdb-sys crate. If we don't set these, it would
-    # try to build RocksDB from source.
-    ROCKSDB_LIB_DIR = "${lib.getLib rocksdb}/lib";
+  env =
+    {
+      # Used by build.rs in the rocksdb-sys crate. If we don't set these, it would
+      # try to build RocksDB from source.
+      ROCKSDB_LIB_DIR = "${lib.getLib rocksdb}/lib";
 
-    # If set, always finds OpenSSL in the system, even if the vendored feature is enabled.
-    OPENSSL_NO_VENDOR = "1";
-  } // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    # Require this on darwin otherwise the compiler starts rambling about missing
-    # cmath functions
-    CPPFLAGS = "-isystem ${lib.getDev libcxx}/include/c++/v1";
-    LDFLAGS = "-L${lib.getLib libcxx}/lib";
-  };
+      # If set, always finds OpenSSL in the system, even if the vendored feature is enabled.
+      OPENSSL_NO_VENDOR = "1";
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+      # Require this on darwin otherwise the compiler starts rambling about missing
+      # cmath functions
+      CPPFLAGS = "-isystem ${lib.getDev libcxx}/include/c++/v1";
+      LDFLAGS = "-L${lib.getLib libcxx}/lib";
+    };
 
   meta = with lib; {
     description = "Web-Scale Blockchain for fast, secure, scalable, decentralized apps and marketplaces.";
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix
index bf23d0caf9df..c3fafdf27a13 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix
@@ -1,9 +1,10 @@
-{ lib
-, melpaBuild
-, fetchFromGitHub
-, rustPlatform
-, stdenv
-, nix-update-script
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenv,
+  nix-update-script,
 }:
 
 let
@@ -36,7 +37,8 @@ let
       popd
     '';
   };
-in melpaBuild {
+in
+melpaBuild {
   pname = "tsc";
   inherit (tsc-dyn) version src;
 
diff --git a/pkgs/applications/misc/anup/default.nix b/pkgs/applications/misc/anup/default.nix
index a72ba17eb6b4..ef343f346146 100644
--- a/pkgs/applications/misc/anup/default.nix
+++ b/pkgs/applications/misc/anup/default.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, Security, sqlite, xdg-utils}:
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  Security,
+  sqlite,
+  xdg-utils,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "anup";
@@ -11,12 +19,14 @@ rustPlatform.buildRustPackage rec {
     sha256 = "sha256-4pXF4p4K8+YihVB9NdgT6bOidmQEgWXUbcbvgXJ0IDA=";
   };
 
-  buildInputs = [
-    sqlite
-    xdg-utils
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Security
-  ];
+  buildInputs =
+    [
+      sqlite
+      xdg-utils
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Security
+    ];
 
   cargoLock = {
     lockFile = ./Cargo.lock;
diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
index 16e55a8c21f2..f768180a4c87 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrold.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrold.nix
@@ -1,13 +1,15 @@
-{ rustPlatform
-, testers
-, libdrm
-, coolercontrol
-, runtimeShell
+{
+  rustPlatform,
+  testers,
+  libdrm,
+  coolercontrol,
+  runtimeShell,
 }:
 
-{ version
-, src
-, meta
+{
+  version,
+  src,
+  meta,
 }:
 
 rustPlatform.buildRustPackage {
diff --git a/pkgs/by-name/ag/age-plugin-yubikey/package.nix b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
index 590dd6d495a9..4c0446e586fd 100644
--- a/pkgs/by-name/ag/age-plugin-yubikey/package.nix
+++ b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, openssl
-, pcsclite
-, apple-sdk_11
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  pcsclite,
+  apple-sdk_11,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -30,18 +31,26 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs = [
-    openssl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
+  buildInputs =
+    [
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
 
   meta = with lib; {
     description = "YubiKey plugin for age";
     mainProgram = "age-plugin-yubikey";
     homepage = "https://github.com/str4d/age-plugin-yubikey";
     changelog = "https://github.com/str4d/age-plugin-yubikey/blob/${src.rev}/CHANGELOG.md";
-    license = with licenses; [ mit asl20 ];
-    maintainers = with maintainers; [ kranzes vtuan10 adamcstephens ];
+    license = with licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with maintainers; [
+      kranzes
+      vtuan10
+      adamcstephens
+    ];
   };
 }
diff --git a/pkgs/by-name/gd/gdrive3/package.nix b/pkgs/by-name/gd/gdrive3/package.nix
index 3fc7af9b1417..c646cc574e37 100644
--- a/pkgs/by-name/gd/gdrive3/package.nix
+++ b/pkgs/by-name/gd/gdrive3/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, stdenv
-, darwin
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
 }:
 
 rustPlatform.buildRustPackage rec {
diff --git a/pkgs/by-name/gi/gir-rs/package.nix b/pkgs/by-name/gi/gir-rs/package.nix
index afdfbda2c54e..d0dde8910416 100644
--- a/pkgs/by-name/gi/gir-rs/package.nix
+++ b/pkgs/by-name/gi/gir-rs/package.nix
@@ -1,4 +1,8 @@
-{ lib, fetchFromGitHub, rustPlatform }:
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
 
 let
   version = "0.17.1";
diff --git a/pkgs/by-name/ju/jumpy/package.nix b/pkgs/by-name/ju/jumpy/package.nix
index 7040aa4e3401..cabd27fddbca 100644
--- a/pkgs/by-name/ju/jumpy/package.nix
+++ b/pkgs/by-name/ju/jumpy/package.nix
@@ -1,17 +1,18 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, makeWrapper
-, pkg-config
-, zstd
-, stdenv
-, alsa-lib
-, libxkbcommon
-, udev
-, vulkan-loader
-, wayland
-, xorg
-, darwin
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  pkg-config,
+  zstd,
+  stdenv,
+  alsa-lib,
+  libxkbcommon,
+  udev,
+  vulkan-loader,
+  wayland,
+  xorg,
+  darwin,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -39,24 +40,30 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs = [
-    zstd
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    libxkbcommon
-    udev
-    vulkan-loader
-    wayland
-    xorg.libX11
-    xorg.libXcursor
-    xorg.libXi
-    xorg.libXrandr
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk_11_0.frameworks.Cocoa
-    rustPlatform.bindgenHook
-  ];
+  buildInputs =
+    [
+      zstd
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      libxkbcommon
+      udev
+      vulkan-loader
+      wayland
+      xorg.libX11
+      xorg.libXcursor
+      xorg.libXi
+      xorg.libXrandr
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk_11_0.frameworks.Cocoa
+      rustPlatform.bindgenHook
+    ];
 
-  cargoBuildFlags = [ "--bin" "jumpy" ];
+  cargoBuildFlags = [
+    "--bin"
+    "jumpy"
+  ];
 
   env = {
     ZSTD_SYS_USE_PKG_CONFIG = true;
@@ -80,7 +87,10 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "jumpy";
     homepage = "https://fishfight.org/";
     changelog = "https://github.com/fishfolk/jumpy/releases/tag/v${version}";
-    license = with licenses; [ mit /* or */ asl20 ];
+    license = with licenses; [
+      mit # or
+      asl20
+    ];
     maintainers = with maintainers; [ figsoda ];
   };
 }
diff --git a/pkgs/by-name/li/lightdm-mobile-greeter/package.nix b/pkgs/by-name/li/lightdm-mobile-greeter/package.nix
index a18397262fde..fbac4f88c269 100644
--- a/pkgs/by-name/li/lightdm-mobile-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-mobile-greeter/package.nix
@@ -1,12 +1,13 @@
-{ lib
-, fetchFromGitea
-, gtk3
-, libhandy_0
-, lightdm
-, lightdm-mobile-greeter
-, linkFarm
-, pkg-config
-, rustPlatform
+{
+  lib,
+  fetchFromGitea,
+  gtk3,
+  libhandy_0,
+  lightdm,
+  lightdm-mobile-greeter,
+  linkFarm,
+  pkg-config,
+  rustPlatform,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -43,10 +44,12 @@ rustPlatform.buildRustPackage rec {
       --replace lightdm-mobile-greeter $out/bin/lightdm-mobile-greeter
   '';
 
-  passthru.xgreeters = linkFarm "lightdm-mobile-greeter-xgreeters" [{
-    path = "${lightdm-mobile-greeter}/share/xgreeters/lightdm-mobile-greeter.desktop";
-    name = "lightdm-mobile-greeter.desktop";
-  }];
+  passthru.xgreeters = linkFarm "lightdm-mobile-greeter-xgreeters" [
+    {
+      path = "${lightdm-mobile-greeter}/share/xgreeters/lightdm-mobile-greeter.desktop";
+      name = "lightdm-mobile-greeter.desktop";
+    }
+  ];
 
   meta = with lib; {
     description = "Simple log in screen for use on touch screens";
diff --git a/pkgs/by-name/zp/zpool-auto-expand-partitions/package.nix b/pkgs/by-name/zp/zpool-auto-expand-partitions/package.nix
index d2cf39e2a5df..3edc4b7b2594 100644
--- a/pkgs/by-name/zp/zpool-auto-expand-partitions/package.nix
+++ b/pkgs/by-name/zp/zpool-auto-expand-partitions/package.nix
@@ -1,10 +1,11 @@
-{ lib
-, rustPlatform
-, cloud-utils
-, fetchFromGitHub
-, pkg-config
-, util-linux
-, zfs
+{
+  lib,
+  rustPlatform,
+  cloud-utils,
+  fetchFromGitHub,
+  pkg-config,
+  util-linux,
+  zfs,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "zpool-auto-expand-partitions";
