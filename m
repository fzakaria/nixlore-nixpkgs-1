From: "Hyphastorm" <luke@hyphastorm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] wfs-tools: fix nixfmt formatting issues
Date: Tue, 01 Apr 2025 13:09:15 +0000
Message-ID: <395173.patch.4793b86eeb18@nixpkgs.nixlore.dev>
In-Reply-To: <395173@nixpkgs.nixlore.dev>
References: <395173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395173/commits/4793b86eeb18072ee228cb6da9b81867914183fd
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/wfs-tools/default.nix | 21 +++-----------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/filesystems/wfs-tools/default.nix b/pkgs/tools/filesystems/wfs-tools/default.nix
index d90918f12d28..58644cfa2bee 100644
--- a/pkgs/tools/filesystems/wfs-tools/default.nix
+++ b/pkgs/tools/filesystems/wfs-tools/default.nix
@@ -1,12 +1,4 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  fuse,
-  unzip,
-  autoPatchelfHook,
-}:
+{ lib, stdenv, fetchurl, makeWrapper, fuse, unzip, autoPatchelfHook }:
 stdenv.mkDerivation rec {
   pname = "wfs-tools";
   version = "1.2.3";
@@ -16,16 +8,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-lISRaVl39tr7ZD2yLyFaQ/2iyr1WJsWiXsqfOSe1lBU=";
   };
 
-  nativeBuildInputs = [
-    makeWrapper
-    unzip
-    autoPatchelfHook
-  ];
+  nativeBuildInputs = [ makeWrapper unzip autoPatchelfHook ];
 
-  buildInputs = [ 
-    fuse 
-    stdenv.cc.cc.lib  # Add the C runtime library
-  ];
+  buildInputs = [ fuse stdenv.cc.cc.lib ]; # Add the C runtime library
 
   unpackPhase = ''
     mkdir -p $out/bin
