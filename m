From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] treewide: use new cargo fetcher nixfmt part
Date: Tue, 19 Nov 2024 13:45:52 +0000
Message-ID: <357272.patch.ac8f0962efa1@nixpkgs.nixlore.dev>
In-Reply-To: <357272@nixpkgs.nixlore.dev>
References: <357272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357272/commits/ac8f0962efa124ed06a7a375de389ed92ea88e67
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ante/package.nix           |  21 +++--
 pkgs/by-name/di/difftastic/package.nix     |  19 ++--
 pkgs/by-name/ev/evebox/package.nix         |   9 +-
 pkgs/by-name/fr/framework-tool/package.nix |  17 +++-
 pkgs/by-name/ge/genemichaels/package.nix   |   6 +-
 pkgs/by-name/so/solana-cli/package.nix     | 102 ++++++++++++---------
 pkgs/by-name/ty/typstfmt/package.nix       |  12 ++-
 7 files changed, 117 insertions(+), 69 deletions(-)

diff --git a/pkgs/by-name/an/ante/package.nix b/pkgs/by-name/an/ante/package.nix
index e3b4738b7b21..74397c804427 100644
--- a/pkgs/by-name/an/ante/package.nix
+++ b/pkgs/by-name/an/ante/package.nix
@@ -1,10 +1,11 @@
-{ fetchFromGitHub
-, lib
-, libffi
-, libxml2
-, llvmPackages_16
-, ncurses
-, rustPlatform
+{
+  fetchFromGitHub,
+  lib,
+  libffi,
+  libxml2,
+  llvmPackages_16,
+  ncurses,
+  rustPlatform,
 }:
 
 rustPlatform.buildRustPackage {
@@ -29,7 +30,11 @@ rustPlatform.buildRustPackage {
      that is not the same as the one included by default with rustPlatform.
   */
   nativeBuildInputs = [ llvmPackages_16.llvm ];
-  buildInputs = [ libffi libxml2 ncurses ];
+  buildInputs = [
+    libffi
+    libxml2
+    ncurses
+  ];
 
   postPatch = ''
     substituteInPlace tests/golden_tests.rs --replace \
diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
index d34b83c46c0f..e3cb661863b3 100644
--- a/pkgs/by-name/di/difftastic/package.nix
+++ b/pkgs/by-name/di/difftastic/package.nix
@@ -1,9 +1,10 @@
-{ lib
-, fetchpatch
-, rustPlatform
-, fetchFromGitHub
-, testers
-, difftastic
+{
+  lib,
+  fetchpatch,
+  rustPlatform,
+  fetchFromGitHub,
+  testers,
+  difftastic,
 }:
 
 let
@@ -47,7 +48,11 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/Wilfred/difftastic";
     changelog = "https://github.com/Wilfred/difftastic/blob/${version}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ ethancedwards8 figsoda matthiasbeyer ];
+    maintainers = with maintainers; [
+      ethancedwards8
+      figsoda
+      matthiasbeyer
+    ];
     mainProgram = "difft";
   };
 }
diff --git a/pkgs/by-name/ev/evebox/package.nix b/pkgs/by-name/ev/evebox/package.nix
index 4b09fba8675b..399db1accb29 100644
--- a/pkgs/by-name/ev/evebox/package.nix
+++ b/pkgs/by-name/ev/evebox/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
 }:
 
 rustPlatform.buildRustPackage rec {
diff --git a/pkgs/by-name/fr/framework-tool/package.nix b/pkgs/by-name/fr/framework-tool/package.nix
index b3797ff56293..743b0ad84ae5 100644
--- a/pkgs/by-name/fr/framework-tool/package.nix
+++ b/pkgs/by-name/fr/framework-tool/package.nix
@@ -1,4 +1,10 @@
-{ lib, rustPlatform, fetchFromGitHub, pkg-config, udev }:
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  udev,
+}:
 
 rustPlatform.buildRustPackage {
   pname = "framework-tool";
@@ -17,8 +23,7 @@ rustPlatform.buildRustPackage {
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
-      "smbios-lib-0.9.1" =
-        "sha256-3L8JaA75j9Aaqg1z9lVs61m6CvXDeQprEFRq+UDCHQo=";
+      "smbios-lib-0.9.1" = "sha256-3L8JaA75j9Aaqg1z9lVs61m6CvXDeQprEFRq+UDCHQo=";
       "uefi-0.20.0" = "sha256-/3WNHuc27N89M7s+WT64SHyFOp7YRyzz6B+neh1vejY=";
     };
   };
@@ -31,7 +36,11 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/FrameworkComputer/framework-system";
     license = licenses.bsd3;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ nickcao leona kloenk ];
+    maintainers = with maintainers; [
+      nickcao
+      leona
+      kloenk
+    ];
     mainProgram = "framework_tool";
   };
 }
diff --git a/pkgs/by-name/ge/genemichaels/package.nix b/pkgs/by-name/ge/genemichaels/package.nix
index 5fa08d08d546..d0dbc2b5621c 100644
--- a/pkgs/by-name/ge/genemichaels/package.nix
+++ b/pkgs/by-name/ge/genemichaels/package.nix
@@ -1,4 +1,8 @@
-{ lib, fetchFromGitHub, rustPlatform }:
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "genemichaels";
diff --git a/pkgs/by-name/so/solana-cli/package.nix b/pkgs/by-name/so/solana-cli/package.nix
index 710d6ec7c43a..f9b41352a791 100644
--- a/pkgs/by-name/so/solana-cli/package.nix
+++ b/pkgs/by-name/so/solana-cli/package.nix
@@ -1,34 +1,37 @@
-{ stdenv
-, fetchFromGitHub
-, lib
-, rustPlatform
-, darwin
-, udev
-, protobuf
-, libcxx
-, rocksdb_8_3
-, installShellFiles
-, pkg-config
-, openssl
-, nix-update-script
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+  darwin,
+  udev,
+  protobuf,
+  libcxx,
+  rocksdb_8_3,
+  installShellFiles,
+  pkg-config,
+  openssl,
+  nix-update-script,
   # Taken from https://github.com/solana-labs/solana/blob/master/scripts/cargo-install-all.sh#L84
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
-    "solana-test-validator"
-  ] ++ [
-    # XXX: Ensure `solana-genesis` is built LAST!
-    # See https://github.com/solana-labs/solana/issues/5826
-    "solana-genesis"
-  ]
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
+      "solana-test-validator"
+    ]
+    ++ [
+      # XXX: Ensure `solana-genesis` is built LAST!
+      # See https://github.com/solana-labs/solana/issues/5826
+      "solana-genesis"
+    ],
 }:
 let
   version = "1.18.26";
@@ -36,7 +39,12 @@ let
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
   pname = "solana-cli";
@@ -70,17 +78,25 @@ rustPlatform.buildRustPackage rec {
   # I'm not in the mood ((ΦωΦ))
   doCheck = false;
 
-  nativeBuildInputs = [ installShellFiles protobuf pkg-config ];
-  buildInputs = [ openssl rustPlatform.bindgenHook ]
+  nativeBuildInputs = [
+    installShellFiles
+    protobuf
+    pkg-config
+  ];
+  buildInputs =
+    [
+      openssl
+      rustPlatform.bindgenHook
+    ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libcxx
-    IOKit
-    Security
-    AppKit
-    System
-    Libsystem
-  ];
+      libcxx
+      IOKit
+      Security
+      AppKit
+      System
+      Libsystem
+    ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd solana \
@@ -107,7 +123,11 @@ rustPlatform.buildRustPackage rec {
     description = "Web-Scale Blockchain for fast, secure, scalable, decentralized apps and marketplaces";
     homepage = "https://solana.com";
     license = licenses.asl20;
-    maintainers = with maintainers; [ netfox happysalada aikooo7 ];
+    maintainers = with maintainers; [
+      netfox
+      happysalada
+      aikooo7
+    ];
     platforms = platforms.unix;
   };
 
diff --git a/pkgs/by-name/ty/typstfmt/package.nix b/pkgs/by-name/ty/typstfmt/package.nix
index f3cd8fc62e88..cb91bdc5bfe3 100644
--- a/pkgs/by-name/ty/typstfmt/package.nix
+++ b/pkgs/by-name/ty/typstfmt/package.nix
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
@@ -27,6 +28,9 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/astrale-sharp/typstfmt";
     license = lib.licenses.mit;
     mainProgram = "typstfmt";
-    maintainers = with lib.maintainers; [ figsoda geri1701 ];
+    maintainers = with lib.maintainers; [
+      figsoda
+      geri1701
+    ];
   };
 }
