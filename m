From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nodejs: remove references to build dependencies"
Date: Wed, 28 Feb 2024 14:45:38 +0000
Message-ID: <292101.patch.e57cbfc8cb92@nixpkgs.nixlore.dev>
In-Reply-To: <292101@nixpkgs.nixlore.dev>
References: <292101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292101/commits/e57cbfc8cb92682414df98438c429e21f4afde38
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index ef17c68d3250..b1bd0ae912d9 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, nukeReferences, openssl, python, zlib, libuv, http-parser, bash
+{ lib, stdenv, fetchurl, openssl, python, zlib, libuv, util-linux, http-parser, bash
 , pkg-config, which, buildPackages
 # for `.pkgs` attribute
 , callPackage
@@ -6,7 +6,7 @@
 , writeScript, coreutils, gnugrep, jq, curl, common-updater-scripts, nix, runtimeShell
 , gnupg
 , darwin, xcbuild
-, icu
+, procps, icu
 }:
 
 { enableNpm ? true, version, sha256, patches ? [] } @args:
@@ -69,10 +69,10 @@ let
     buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
       ++ [ zlib libuv openssl http-parser icu bash ];
 
-    nativeBuildInputs = [ nukeReferences which pkg-config python ]
+    nativeBuildInputs = [ which pkg-config python ]
       ++ lib.optionals stdenv.isDarwin [ xcbuild ];
 
-    outputs = [ "out" "dev" "libv8" ];
+    outputs = [ "out" "libv8" ];
     setOutputFlags = false;
     moveToDev = false;
 
@@ -157,13 +157,8 @@ let
         done
       ''}
 
-      # remove references to build time dependencies
-      nuke-refs $out/bin/node
-
-      moveToOutput "include" "$dev"
-
       # install the missing headers for node-gyp
-      cp -r ${lib.concatStringsSep " " copyLibHeaders} $dev/include/node
+      cp -r ${lib.concatStringsSep " " copyLibHeaders} $out/include/node
 
       # assemble a static v8 library and put it in the 'libv8' output
       mkdir -p $libv8/lib
