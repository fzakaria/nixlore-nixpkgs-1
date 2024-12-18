From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nodejs_22: use shared SQLite"
Date: Wed, 18 Dec 2024 22:51:45 +0000
Message-ID: <366362.patch.6b3081ffbd95@nixpkgs.nixlore.dev>
In-Reply-To: <366362@nixpkgs.nixlore.dev>
References: <366362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366362/commits/6b3081ffbd952c7685120872a71180a7b74097b5
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5ec3e7b30e2c2a60f3571b85392c2fc3dcda74a1.
---
 pkgs/development/web/nodejs/nodejs.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 2c4f996aa2a6..b2c007e339e7 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, openssl, python, zlib, libuv, sqlite, http-parser, icu, bash
+{ lib, stdenv, fetchurl, openssl, python, zlib, libuv, http-parser, icu, bash
 , ninja, pkgconf, unixtools, runCommand, buildPackages
 , testers
 # for `.pkgs` attribute
@@ -97,15 +97,8 @@ let
   # TODO: also handle MIPS flags (mips_arch, mips_fpu, mips_float_abi).
 
   useSharedHttpParser = !stdenv.hostPlatform.isDarwin && lib.versionOlder "${majorVersion}.${minorVersion}" "11.4";
-  useSharedSQLite = lib.versionAtLeast version "22.5";
-
-  sharedLibDeps = {
-    inherit openssl zlib libuv;
-  } // (lib.optionalAttrs useSharedHttpParser {
-    inherit http-parser;
-  }) // (lib.optionalAttrs useSharedSQLite {
-    inherit sqlite;
-  });
+
+  sharedLibDeps = { inherit openssl zlib libuv; } // (lib.optionalAttrs useSharedHttpParser { inherit http-parser; });
 
   copyLibHeaders =
     map
@@ -158,8 +151,7 @@ let
     # wrappers over the corresponding JS scripts. There are some packages though
     # that use bash wrappers, e.g. polaris-web.
     buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices ApplicationServices ]
-      ++ [ zlib libuv openssl http-parser icu bash ]
-      ++ lib.optionals useSharedSQLite [ sqlite ];
+      ++ [ zlib libuv openssl http-parser icu bash ];
 
     nativeBuildInputs =
       [
