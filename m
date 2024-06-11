From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] duckdb: remove jdbc, use cmakeBool, darwin deployment target
Date: Tue, 11 Jun 2024 09:40:31 +0000
Message-ID: <319030.patch.8c1d4f82e059@nixpkgs.nixlore.dev>
In-Reply-To: <319030@nixpkgs.nixlore.dev>
References: <319030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319030/commits/8c1d4f82e059ce6a71b4b3f1b7a9d1b999702216
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- JDBC was dropped in 0.10.3. remove the assiciated build flags.
- switch some build flags to use cmakeBool
- set darwin deployment target. it defaults to 11 and x64 darwin uses 10.2
---
 pkgs/by-name/du/duckdb/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index a406e4047ac3..b98e35f355b9 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -5,16 +5,11 @@
 , cmake
 , ninja
 , openssl
-, openjdk11
 , python3
 , unixODBC
-, withJdbc ? false
 , withOdbc ? false
 }:
 
-let
-  enableFeature = yes: if yes then "ON" else "OFF";
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "duckdb";
   version = "1.0.0";
@@ -40,16 +35,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ninja python3 ];
   buildInputs = [ openssl ]
-    ++ lib.optionals withJdbc [ openjdk11 ]
     ++ lib.optionals withOdbc [ unixODBC ];
 
   cmakeFlags = [
-    "-DDUCKDB_EXTENSION_CONFIGS=${finalAttrs.src}/.github/config/in_tree_extensions.cmake"
-    "-DBUILD_ODBC_DRIVER=${enableFeature withOdbc}"
-    "-DJDBC_DRIVER=${enableFeature withJdbc}"
-  ] ++ lib.optionals finalAttrs.doInstallCheck [
-    # development settings
-    "-DBUILD_UNITTESTS=ON"
+    "-DDUCKDB_EXTENSION_CONFIGS=.github/config/in_tree_extensions.cmake"
+    (lib.cmakeBool "BUILD_ODBC_DRIVER" withOdbc)
+    (lib.cmakeBool "BUILD_UNITTESTS" finalAttrs.doInstallCheck)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
   ];
 
   preConfigure = ''
