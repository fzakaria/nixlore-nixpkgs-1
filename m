From: =?utf-8?q?=E8=97=8D+85CD?= <50108258+kwaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-utils: 0.32 -> 0.33
Date: Sat, 21 Sep 2024 05:07:45 +0000
Message-ID: <343424.patch.6b72d38b8a37@nixpkgs.nixlore.dev>
In-Reply-To: <343424@nixpkgs.nixlore.dev>
References: <343424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343424/commits/6b72d38b8a3733d52d1e0d90cb2e771128809b6f
X-GitHub-Login: kwaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cloud-utils/default.nix | 52 ++++++++++++++++++-------
 1 file changed, 38 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/misc/cloud-utils/default.nix b/pkgs/tools/misc/cloud-utils/default.nix
index 32ef248ca854..294746ae9a36 100644
--- a/pkgs/tools/misc/cloud-utils/default.nix
+++ b/pkgs/tools/misc/cloud-utils/default.nix
@@ -1,26 +1,46 @@
-{ lib, stdenv, fetchurl, makeWrapper
-, gawk, gnused, util-linux, file
-, wget, python3, qemu-utils
-, e2fsprogs, cdrkit
-, gptfdisk }:
-
+{ lib
+, stdenv
+, fetchFromGitHub
+, gitUpdater
+, makeWrapper
+, gawk
+, gnused
+, util-linux
+, file
+, wget
+, python3
+, qemu-utils
+, e2fsprogs
+, cdrkit
+, gptfdisk
+}:
 let
   # according to https://packages.debian.org/sid/cloud-image-utils + https://packages.debian.org/sid/admin/cloud-guest-utils
   guestDeps = [
-    e2fsprogs gptfdisk gawk gnused util-linux
+    e2fsprogs
+    gptfdisk
+    gawk
+    gnused
+    util-linux
   ];
   binDeps = guestDeps ++ [
-    wget file qemu-utils cdrkit
+    wget
+    file
+    qemu-utils
+    cdrkit
   ];
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   # NOTICE: if you bump this, make sure to run
   # $ nix-build nixos/release-combined.nix -A nixos.tests.ec2-nixops
   # growpart is needed in initrd in nixos/system/boot/grow-partition.nix
   pname = "cloud-utils";
-  version = "0.32";
-  src = fetchurl {
-    url = "https://launchpad.net/cloud-utils/trunk/${version}/+download/cloud-utils-${version}.tar.gz";
-    sha256 = "0xxdi55lzw7j91zfajw7jhd2ilsqj2dy04i9brlk8j3pvb5ma8hk";
+  version = "0.33";
+  src = fetchFromGitHub {
+    owner = "canonical";
+    repo = "cloud-utils";
+    rev = "refs/tags/${version}";
+    hash = "sha256-YqfkmYclPZu6Mc2bFYxtiuH7uvfa3V4YlD0aHuKn1hw=";
   };
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ python3 ];
@@ -29,7 +49,7 @@ in stdenv.mkDerivation rec {
   # $guest output contains all executables needed for cloud-init and $out the rest + $guest
   # This is similar to debian's package split into cloud-image-utils and cloud-guest-utils
   # The reason is to reduce the closure size
-  outputs = [ "out" "guest"];
+  outputs = [ "out" "guest" ];
 
   postFixup = ''
     moveToOutput bin/ec2metadata $guest
@@ -48,7 +68,11 @@ in stdenv.mkDerivation rec {
 
   dontBuild = true;
 
+  passthru.updateScript = gitUpdater { };
+
   meta = with lib; {
+    description = "Useful set of utilities for interacting with a cloud";
+    homepage = "https://github.com/canonical/cloud-utils";
     platforms = platforms.unix;
     license = licenses.gpl3;
   };
