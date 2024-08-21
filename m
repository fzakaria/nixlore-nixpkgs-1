From: "Benjamin LeBrun" <17264415+bglebrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixfmt
Date: Wed, 21 Aug 2024 04:14:17 +0000
Message-ID: <336246.patch.88eb48e6b325@nixpkgs.nixlore.dev>
In-Reply-To: <336246@nixpkgs.nixlore.dev>
References: <336246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336246/commits/88eb48e6b325de29641c7c31715ac04890fedbcc
X-GitHub-Login: bglebrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/mu/multiviewer-for-f1/package.nix | 44 ++++---------------
 1 file changed, 8 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index 8b21242b4966..a2dc453c1d77 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -1,46 +1,18 @@
-{
-  stdenvNoCC,
-  fetchurl,
-  lib,
-  makeWrapper,
-  autoPatchelfHook,
-  dpkg,
-  alsa-lib,
-  at-spi2-atk,
-  cairo,
-  cups,
-  dbus,
-  expat,
-  ffmpeg,
-  glib,
-  gtk3,
-  libdrm,
-  libudev0-shim,
-  libxkbcommon,
-  mesa,
-  nspr,
-  nss,
-  pango,
-  xorg,
-  writeScript
-}:
-let
-  id = "203624820";
-in
-stdenvNoCC.mkDerivation rec {
+{ stdenvNoCC, fetchurl, lib, makeWrapper, autoPatchelfHook, dpkg, alsa-lib
+, at-spi2-atk, cairo, cups, dbus, expat, ffmpeg, glib, gtk3, libdrm
+, libudev0-shim, libxkbcommon, mesa, nspr, nss, pango, xorg, writeScript }:
+let id = "203624820";
+in stdenvNoCC.mkDerivation rec {
   pname = "multiviewer-for-f1";
   version = "1.36.2";
 
   src = fetchurl {
-    url = "https://releases.multiviewer.dev/download/${id}/multiviewer-for-f1_${version}_amd64.deb";
+    url =
+      "https://releases.multiviewer.dev/download/${id}/multiviewer-for-f1_${version}_amd64.deb";
     sha256 = "sha256-b9Sx5Zcn+zQ9yFwrosHp1bTENByhBUU3VJfZA2HPoPU=";
   };
 
-  nativeBuildInputs = [
-    dpkg
-    makeWrapper
-    autoPatchelfHook
-  ];
+  nativeBuildInputs = [ dpkg makeWrapper autoPatchelfHook ];
 
   buildInputs = [
     alsa-lib
