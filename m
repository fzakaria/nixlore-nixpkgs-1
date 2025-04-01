From: "Hyphastorm" <luke@hyphastorm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] wfs-tools: fix nixfmt formatting (multi-line style)
Date: Tue, 01 Apr 2025 13:09:17 +0000
Message-ID: <395173.patch.419d59d341b9@nixpkgs.nixlore.dev>
In-Reply-To: <395173@nixpkgs.nixlore.dev>
References: <395173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395173/commits/419d59d341b98c54a2d79c64bd7425c862a929c6
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/wfs-tools/default.nix | 29 ++++++++++++++++----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/filesystems/wfs-tools/default.nix b/pkgs/tools/filesystems/wfs-tools/default.nix
index 814c070ebe1a..1241cc9e912d 100644
--- a/pkgs/tools/filesystems/wfs-tools/default.nix
+++ b/pkgs/tools/filesystems/wfs-tools/default.nix
@@ -1,17 +1,31 @@
-{ lib, stdenv, fetchurl, makeWrapper, fuse, unzip, autoPatchelfHook }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  fuse,
+  unzip,
+  autoPatchelfHook,
+}:
 stdenv.mkDerivation rec {
   pname = "wfs-tools";
   version = "1.2.3";
 
   src = fetchurl {
-    url =
-      "https://github.com/koolkdev/wfs-tools/releases/download/v${version}/wfs-tools-v${version}-linux-x86-64.zip";
+    url = "https://github.com/koolkdev/wfs-tools/releases/download/v${version}/wfs-tools-v${version}-linux-x86-64.zip";
     hash = "sha256-lISRaVl39tr7ZD2yLyFaQ/2iyr1WJsWiXsqfOSe1lBU=";
   };
 
-  nativeBuildInputs = [ makeWrapper unzip autoPatchelfHook ];
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+    autoPatchelfHook
+  ];
 
-  buildInputs = [ fuse stdenv.cc.cc.lib ]; # Add the C runtime library
+  buildInputs = [
+    fuse
+    stdenv.cc.cc.lib
+  ]; # Add the C runtime library
 
   unpackPhase = ''
     mkdir -p $out/bin
@@ -25,7 +39,10 @@ stdenv.mkDerivation rec {
       mv "$binary" "$binary.unwrapped"
       makeWrapper "$binary.unwrapped" "$binary" \
         --prefix LD_LIBRARY_PATH : "${
-          lib.makeLibraryPath [ fuse stdenv.cc.cc.lib ]
+          lib.makeLibraryPath [
+            fuse
+            stdenv.cc.cc.lib
+          ]
         }"
     done
   '';
