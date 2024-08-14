From: "Brian McGee" <brian@bmcgee.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hwinfo: fix runtime dependencies
Date: Wed, 14 Aug 2024 14:11:00 +0000
Message-ID: <334633.patch.c53178613a94@nixpkgs.nixlore.dev>
In-Reply-To: <334633@nixpkgs.nixlore.dev>
References: <334633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334633/commits/c53178613a94bc833e7006435d388603a022d42b
X-GitHub-Login: brianmcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches some fully qualified program paths with nix store paths.

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
Co-authored-by: Bob van der Linden <bobvanderlinden@gmail.com>
---
 pkgs/tools/system/hwinfo/default.nix | 39 ++++++++++++++++++----------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/system/hwinfo/default.nix b/pkgs/tools/system/hwinfo/default.nix
index 610a8ab77606..7798a5903e97 100644
--- a/pkgs/tools/system/hwinfo/default.nix
+++ b/pkgs/tools/system/hwinfo/default.nix
@@ -1,10 +1,13 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, flex
-, libuuid
-, libx86emu
-, perl
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  flex,
+  libuuid,
+  libx86emu,
+  perl,
+  kmod,
+  systemdMinimal,
 }:
 
 stdenv.mkDerivation rec {
@@ -37,15 +40,25 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile --replace "/sbin" "/bin" --replace "/usr/" "/"
     substituteInPlace src/isdn/cdb/Makefile --replace "lex isdn_cdb.lex" "flex isdn_cdb.lex"
     substituteInPlace hwinfo.pc.in --replace "prefix=/usr" "prefix=$out"
+
+    # replace absolute paths with relative, we will prefix PATH later
+    substituteInPlace src/hd/hd_int.h \
+      --replace-fail "/sbin/modprobe" "${kmod}/bin/modprobe" \
+      --replace-fail "/sbin/rmmod" "${kmod}/bin/rmmod" \
+      --replace-fail "/usr/bin/udevinfo" "${systemdMinimal}/bin/udevinfo" \
+      --replace-fail "/usr/bin/udevadm" "${systemdMinimal}/bin/udevadm"
+
+    # check for leftover references to FHS binaries.
+    if grep /sbin /usr/bin src/hd/hd_int.h
+    then
+      echo "Santity check failed. The above lines should be replaced in src/hd/hd_int.h"
+      exit 1
+    fi
   '';
 
-  makeFlags = [
-    "LIBDIR=/lib"
-  ];
+  makeFlags = [ "LIBDIR=/lib" ];
 
-  installFlags = [
-    "DESTDIR=$(out)"
-  ];
+  installFlags = [ "DESTDIR=$(out)" ];
 
   meta = with lib; {
     description = "Hardware detection tool from openSUSE";
