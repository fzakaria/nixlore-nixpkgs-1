From: "Hyphastorm" <luke@hyphastorm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Format Nix files with alejandra
Date: Tue, 01 Apr 2025 13:09:11 +0000
Message-ID: <395173.patch.33ab5bd46e01@nixpkgs.nixlore.dev>
In-Reply-To: <395173@nixpkgs.nixlore.dev>
References: <395173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395173/commits/33ab5bd46e0142d2ec900d0904230fa88fd1e971
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/wfs-tools/default.nix | 23 ++++++++++++--------
 pkgs/tools/filesystems/wfs-tools/test.nix    |  7 ++++--
 2 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/filesystems/wfs-tools/default.nix b/pkgs/tools/filesystems/wfs-tools/default.nix
index 1b428114d14f..55907ddf27c8 100644
--- a/pkgs/tools/filesystems/wfs-tools/default.nix
+++ b/pkgs/tools/filesystems/wfs-tools/default.nix
@@ -1,18 +1,23 @@
-{ lib, stdenv, fetchurl, makeWrapper, fuse, unzip }:
-
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  fuse,
+  unzip,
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
 
-  nativeBuildInputs = [ makeWrapper unzip ];
+  nativeBuildInputs = [makeWrapper unzip];
 
-  buildInputs = [ fuse ];
+  buildInputs = [fuse];
 
   unpackPhase = ''
     mkdir -p $out/bin
@@ -25,8 +30,8 @@ stdenv.mkDerivation rec {
     for binary in $out/bin/wfs-*; do
       mv "$binary" "$binary.unwrapped"
       makeWrapper "$binary.unwrapped" "$binary" \
-        --set LD_LIBRARY_PATH "${lib.makeLibraryPath [ fuse ]}" \
-        --suffix PATH : "${lib.makeBinPath [ fuse ]}"
+        --set LD_LIBRARY_PATH "${lib.makeLibraryPath [fuse]}" \
+        --suffix PATH : "${lib.makeBinPath [fuse]}"
     done
   '';
 
@@ -34,7 +39,7 @@ stdenv.mkDerivation rec {
     description = "Tools for working with Wii U WFS filesystem";
     homepage = "https://github.com/koolkdev/wfs-tools";
     license = licenses.mit;
-    maintainers = with maintainers; [ Hyphastorm ];
+    maintainers = with maintainers; [Hyphastorm];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/tools/filesystems/wfs-tools/test.nix b/pkgs/tools/filesystems/wfs-tools/test.nix
index c0bc0e5d81b4..50b8869a5db1 100644
--- a/pkgs/tools/filesystems/wfs-tools/test.nix
+++ b/pkgs/tools/filesystems/wfs-tools/test.nix
@@ -1,5 +1,8 @@
-{ lib, stdenv, wfs-tools }:
-
+{
+  lib,
+  stdenv,
+  wfs-tools,
+}:
 stdenv.mkDerivation {
   name = "wfs-tools-test";
 
