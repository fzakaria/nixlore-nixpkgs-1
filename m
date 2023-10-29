From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] libusbsio: use systemdLibs instead of systemdMinimal
Date: Sun, 29 Oct 2023 12:15:25 +0000
Message-ID: <264163.patch.728d22011f24@nixpkgs.nixlore.dev>
In-Reply-To: <264163@nixpkgs.nixlore.dev>
References: <264163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264163/commits/728d22011f24a97f48bf2c5f5ee672184c7e600f
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libusbsio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libusbsio/default.nix b/pkgs/development/libraries/libusbsio/default.nix
index 1982311919ba..514fe8ecdac2 100644
--- a/pkgs/development/libraries/libusbsio/default.nix
+++ b/pkgs/development/libraries/libusbsio/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchzip, pkg-config, libusb1, systemdMinimal }:
+{ lib, stdenv, fetchzip, pkg-config, libusb1, udev }:
 let
   binDirPrefix = if stdenv.isDarwin then "osx_" else "linux_";
 in
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libusb1
-    systemdMinimal # libudev
+    udev
   ];
 
   installPhase = ''
