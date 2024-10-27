From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] fix: nixfmt-rfc-style
Date: Sun, 27 Oct 2024 15:56:50 +0000
Message-ID: <351691.patch.bb27faf50605@nixpkgs.nixlore.dev>
In-Reply-To: <351691@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691/commits/bb27faf5060566ebac187f63308b3e5b6aac8da6
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Rabbito <hello@anthonyrabbito.com>
---
 pkgs/by-name/yu/yuki-iptv/package.nix | 28 ++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
index 59675081ab94..a6a94a86cdd3 100644
--- a/pkgs/by-name/yu/yuki-iptv/package.nix
+++ b/pkgs/by-name/yu/yuki-iptv/package.nix
@@ -1,5 +1,15 @@
-{ bash, fetchurl, ffmpeg, gettext, glib, gobject-introspection, lib
-, mpv-unwrapped, python3, stdenv }:
+{
+  bash,
+  fetchurl,
+  ffmpeg,
+  gettext,
+  glib,
+  gobject-introspection,
+  lib,
+  mpv-unwrapped,
+  python3,
+  stdenv,
+}:
 
 stdenv.mkDerivation rec {
   pname = "yuki-iptv";
@@ -10,9 +20,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-8u8KoabExVqyj8ohGUl28SqIJYGfNLNl/tyHM9gwX88=";
   };
 
-  buildInputs = [ ffmpeg mpv-unwrapped ];
+  buildInputs = [
+    ffmpeg
+    mpv-unwrapped
+  ];
 
-  nativeBuildInputs = [ gettext python3.pkgs.wrapPython ];
+  nativeBuildInputs = [
+    gettext
+    python3.pkgs.wrapPython
+  ];
 
   pythonPath = with python3.pkgs; [
     chardet
@@ -42,9 +58,7 @@ stdenv.mkDerivation rec {
       --replace "python3" "${python3}/bin/python3"
 
     substituteInPlace usr/lib/yuki-iptv/thirdparty/mpv.py \
-      --replace "ctypes.util.find_library('mpv')" "'${
-        lib.makeLibraryPath [ mpv-unwrapped ]
-      }/libmpv.so'"
+      --replace "ctypes.util.find_library('mpv')" "'${lib.makeLibraryPath [ mpv-unwrapped ]}/libmpv.so'"
   '';
 
   installPhase = ''
