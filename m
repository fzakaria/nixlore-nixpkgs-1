From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: fix node execution by not nuking literally every references but only dev/include
Date: Wed, 28 Feb 2024 14:15:13 +0000
Message-ID: <292098.patch.2539d44cf9c7@nixpkgs.nixlore.dev>
In-Reply-To: <292098@nixpkgs.nixlore.dev>
References: <292098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292098/commits/2539d44cf9c72f22090e8511d5630b639a75d5f4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index ef17c68d3250..6071ff7baee1 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, fetchurl, nukeReferences, openssl, python, zlib, libuv, http-parser, bash
-, pkg-config, which, buildPackages
+{ lib, stdenv, fetchurl, openssl, python, zlib, libuv, http-parser, bash
+, pkg-config, which, buildPackages, removeReferencesTo
 # for `.pkgs` attribute
 , callPackage
 # Updater dependencies
@@ -69,7 +69,7 @@ let
     buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
       ++ [ zlib libuv openssl http-parser icu bash ];
 
-    nativeBuildInputs = [ nukeReferences which pkg-config python ]
+    nativeBuildInputs = [ which pkg-config python removeReferencesTo ]
       ++ lib.optionals stdenv.isDarwin [ xcbuild ];
 
     outputs = [ "out" "dev" "libv8" ];
@@ -158,7 +158,7 @@ let
       ''}
 
       # remove references to build time dependencies
-      nuke-refs $out/bin/node
+      find "$out" -type f -exec remove-references-to -t ${lib.replaceStrings  [":"] [" -t "] (lib.makeSearchPathOutput "dev" "include" self.buildInputs)} '{}' +
 
       moveToOutput "include" "$dev"
 
