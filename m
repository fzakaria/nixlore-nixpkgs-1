From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzip: 1.10.1 -> 1.11.1
Date: Fri, 20 Sep 2024 20:55:44 +0000
Message-ID: <343352.patch.0769507dfd16@nixpkgs.nixlore.dev>
In-Reply-To: <343352@nixpkgs.nixlore.dev>
References: <343352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343352/commits/0769507dfd160d94f9af3e115d43ff03e4c12e82
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/nih-at/libzip/releases/tag/v1.11.1
---
 pkgs/development/libraries/libzip/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/libzip/default.nix b/pkgs/development/libraries/libzip/default.nix
index 453722ccf49b..759edc288e47 100644
--- a/pkgs/development/libraries/libzip/default.nix
+++ b/pkgs/development/libraries/libzip/default.nix
@@ -1,6 +1,5 @@
 { lib, stdenv
 , cmake
-, fetchpatch2
 , fetchurl
 , perl
 , zlib
@@ -18,22 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libzip";
-  version = "1.10.1";
+  version = "1.11.1";
 
   src = fetchurl {
     url = "https://libzip.org/download/libzip-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-lmmuXf46xbOJdTbchGaodMjPLA47H90I11snOIQpk2M=";
+    hash = "sha256-wOb6UqYroR79MCYikNxpcJR67zLgzClO5Q6QBc6sCSo=";
   };
 
-  patches = [
-    # https://github.com/nih-at/libzip/issues/404
-    (fetchpatch2 {
-      name = "Check-for-zstd_TARGET-before-using-it-in-a-regex.patch";
-      url = "https://github.com/nih-at/libzip/commit/c719428916b4d19e838f873b1a177b126a080d61.patch";
-      hash = "sha256-4ksbXEM8kNvs3wtbIaXLEQNSKaxl0es/sIg0EINaTHE=";
-    })
-  ];
-
   outputs = [ "out" "dev" "man" ];
 
   nativeBuildInputs = [ cmake perl groff ];
