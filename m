From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] megacmd: format; better coding style (avoid rec; avoid with lib)
Date: Fri, 06 Dec 2024 05:04:00 +0000
Message-ID: <362308.patch.3b413092b5b6@nixpkgs.nixlore.dev>
In-Reply-To: <362308@nixpkgs.nixlore.dev>
References: <362308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362308/commits/3b413092b5b6d6f842e679f55384bd5770205487
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megacmd/package.nix | 63 +++++++++++++++++------------
 1 file changed, 38 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/me/megacmd/package.nix b/pkgs/by-name/me/megacmd/package.nix
index 3e2625e9a7a8..c773fe5ccf1f 100644
--- a/pkgs/by-name/me/megacmd/package.nix
+++ b/pkgs/by-name/me/megacmd/package.nix
@@ -1,29 +1,33 @@
-{ lib
-, stdenv
-, autoreconfHook
-, c-ares
-, cryptopp
-, curl
-, fetchFromGitHub
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  c-ares,
+  cryptopp,
+  curl,
+  fetchFromGitHub,
   # build fails with latest ffmpeg, see https://github.com/meganz/MEGAcmd/issues/523.
   # to be re-enabled when patch available
-  # , ffmpeg
-, gcc-unwrapped
-, icu
-, libmediainfo
-, libraw
-, libsodium
-, libuv
-, libzen
-, pcre-cpp
-, pkg-config
-, readline
-, sqlite
+  # ffmpeg,
+  gcc-unwrapped,
+  icu,
+  libmediainfo,
+  libraw,
+  libsodium,
+  libuv,
+  libzen,
+  pcre-cpp,
+  pkg-config,
+  readline,
+  sqlite,
 }:
 
-stdenv.mkDerivation rec {
+let
   pname = "megacmd";
   version = "1.7.0";
+in
+stdenv.mkDerivation {
+  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "meganz";
@@ -34,7 +38,10 @@ stdenv.mkDerivation rec {
   };
 
   enableParallelBuilding = true;
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
 
   buildInputs = [
     c-ares
@@ -71,11 +78,17 @@ stdenv.mkDerivation rec {
     "--with-termcap"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "MEGA Command Line Interactive and Scriptable Application";
     homepage = "https://mega.io/cmd";
-    license = with licenses; [ bsd2 gpl3Only ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
-    maintainers = with maintainers; [ lunik1 ];
+    license = with lib.licenses; [
+      bsd2
+      gpl3Only
+    ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    maintainers = with lib.maintainers; [ lunik1 ];
   };
 }
