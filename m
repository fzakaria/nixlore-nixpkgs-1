From: =?utf-8?q?Martin_Erts=C3=A5s?= <martiert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbig2dec: Add host platform to the autogen.sh call if necessary
Date: Thu, 04 Jan 2024 12:20:49 +0000
Message-ID: <278689.patch.f1f0b74910d1@nixpkgs.nixlore.dev>
In-Reply-To: <278689@nixpkgs.nixlore.dev>
References: <278689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278689/commits/f1f0b74910d1525bf72e1ac38a9ae9dadabaa305
X-GitHub-Login: martiert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for cross compilation, as this autogen.sh automatically
calls configure
---
 pkgs/development/libraries/jbig2dec/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/jbig2dec/default.nix b/pkgs/development/libraries/jbig2dec/default.nix
index f89152820698..337ba059d8d4 100644
--- a/pkgs/development/libraries/jbig2dec/default.nix
+++ b/pkgs/development/libraries/jbig2dec/default.nix
@@ -1,6 +1,8 @@
 { lib, stdenv, fetchurl, python3, autoconf, automake, libtool }:
 
-stdenv.mkDerivation rec {
+let
+  autogenArgs = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) "--host ${stdenv.hostPlatform.system}";
+in stdenv.mkDerivation rec {
   pname = "jbig2dec";
   version = "0.20";
 
@@ -14,7 +16,7 @@ stdenv.mkDerivation rec {
   '';
 
   preConfigure = ''
-    ./autogen.sh
+    ./autogen.sh ${autogenArgs}
   '';
 
   nativeBuildInputs = [ autoconf automake libtool ];
