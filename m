From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] diesel-cli: format with nixfmt
Date: Wed, 12 Jun 2024 09:30:06 +0000
Message-ID: <319288.patch.78a212761a9c@nixpkgs.nixlore.dev>
In-Reply-To: <319288@nixpkgs.nixlore.dev>
References: <319288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319288/commits/78a212761a9c76b8305408d58c4a759f6b1ed8dc
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diesel-cli/package.nix | 86 ++++++++++++++++----------
 1 file changed, 52 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/di/diesel-cli/package.nix b/pkgs/by-name/di/diesel-cli/package.nix
index 5851076b132d..62fb3eb447aa 100644
--- a/pkgs/by-name/di/diesel-cli/package.nix
+++ b/pkgs/by-name/di/diesel-cli/package.nix
@@ -1,23 +1,25 @@
-{ lib
-, sqliteSupport ? true
-, postgresqlSupport ? true
-, mysqlSupport ? true
-, rustPlatform
-, fetchCrate
-, installShellFiles
-, darwin
-, pkg-config
-, openssl
-, stdenv
-, libiconv
-, sqlite
-, postgresql
-, libmysqlclient
-, zlib
+{
+  lib,
+  sqliteSupport ? true,
+  postgresqlSupport ? true,
+  mysqlSupport ? true,
+  rustPlatform,
+  fetchCrate,
+  installShellFiles,
+  darwin,
+  pkg-config,
+  openssl,
+  stdenv,
+  libiconv,
+  sqlite,
+  postgresql,
+  libmysqlclient,
+  zlib,
 }:
 
-assert lib.assertMsg (sqliteSupport == true || postgresqlSupport == true || mysqlSupport == true)
-  "support for at least one database must be enabled";
+assert lib.assertMsg (
+  sqliteSupport == true || postgresqlSupport == true || mysqlSupport == true
+) "support for at least one database must be enabled";
 
 let
   inherit (lib) optional optionals optionalString;
@@ -35,31 +37,44 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-nPmUCww8sOJwnG7+uIflLPgT87xPX0s7g0AcuDKhY2I=";
 
-  nativeBuildInputs = [ installShellFiles pkg-config ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
 
-  buildInputs = [ openssl ]
+  buildInputs =
+    [ openssl ]
     ++ optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security
     ++ optional (stdenv.isDarwin && mysqlSupport) libiconv
     ++ optional sqliteSupport sqlite
     ++ optional postgresqlSupport postgresql
-    ++ optionals mysqlSupport [ libmysqlclient zlib ];
+    ++ optionals mysqlSupport [
+      libmysqlclient
+      zlib
+    ];
 
   buildNoDefaultFeatures = true;
-  buildFeatures = optional sqliteSupport "sqlite"
+  buildFeatures =
+    optional sqliteSupport "sqlite"
     ++ optional postgresqlSupport "postgres"
     ++ optional mysqlSupport "mysql";
 
-  checkPhase = ''
-    runHook preCheck
-  '' + optionalString sqliteSupport ''
-    cargo check --features sqlite
-  '' + optionalString postgresqlSupport ''
-    cargo check --features postgres
-  '' + optionalString mysqlSupport ''
-    cargo check --features mysql
-  '' + ''
-    runHook postCheck
-  '';
+  checkPhase =
+    ''
+      runHook preCheck
+    ''
+    + optionalString sqliteSupport ''
+      cargo check --features sqlite
+    ''
+    + optionalString postgresqlSupport ''
+      cargo check --features postgres
+    ''
+    + optionalString mysqlSupport ''
+      cargo check --features mysql
+    ''
+    + ''
+      runHook postCheck
+    '';
 
   postInstall = ''
     installShellCompletion --cmd diesel \
@@ -75,7 +90,10 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Database tool for working with Rust projects that use Diesel";
     homepage = "https://github.com/diesel-rs/diesel/tree/master/diesel_cli";
-    license = with licenses; [ mit asl20 ];
+    license = with licenses; [
+      mit
+      asl20
+    ];
     maintainers = with maintainers; [ ];
     mainProgram = "diesel";
   };
