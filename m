From: "paparodeo" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xbill: fix clang build
Date: Sun, 26 May 2024 06:07:32 +0000
Message-ID: <314766.patch.6b5d1912781e@nixpkgs.nixlore.dev>
In-Reply-To: <314766@nixpkgs.nixlore.dev>
References: <314766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314766/commits/6b5d1912781ee42fafcc8b1bd4b008303e9f9d49
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ignore implicit-function-declaration errors and regenerate autotools
files so configure test programs compile with clang
---
 pkgs/games/xbill/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/xbill/default.nix b/pkgs/games/xbill/default.nix
index 05314e6911b9..80d22025626a 100644
--- a/pkgs/games/xbill/default.nix
+++ b/pkgs/games/xbill/default.nix
@@ -1,10 +1,10 @@
-{ stdenv, lib, makeDesktopItem, copyDesktopItems, fetchurl, libX11, libXpm, libXt, motif, ... }:
+{ stdenv, lib, autoreconfHook, makeDesktopItem, copyDesktopItems, fetchurl, libX11, libXpm, libXt, motif, ... }:
 
 stdenv.mkDerivation rec {
   pname = "xbill";
   version = "2.1";
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [ autoreconfHook copyDesktopItems ];
   buildInputs = [ libX11 libXpm libXt motif ];
 
   NIX_CFLAGS_LINK = "-lXpm";
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--with-x"
     "--enable-motif"
+  ] ++ lib.optionals stdenv.cc.isClang [
+    "CFLAGS=-Wno-error=implicit-function-declaration"
   ];
 
   src = fetchurl {
