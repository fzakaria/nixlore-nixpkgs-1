From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] klipper: use crossStdenv instead of pkgsCross
Date: Fri, 23 May 2025 06:53:05 +0000
Message-ID: <410056.patch.11e50306c9c5@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056/commits/11e50306c9c539a98f6f513933d85c799012278b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/klipper-firmware.nix | 4 ++--
 pkgs/servers/klipper/klipper-flash.nix    | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
index b314379be190..f8a726a21abd 100644
--- a/pkgs/servers/klipper/klipper-firmware.nix
+++ b/pkgs/servers/klipper/klipper-firmware.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   pkg-config,
-  pkgsCross,
+  crossStdenv,
   bintools-unwrapped,
   libffi,
   libusb1,
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     python3
-    pkgsCross.avr.stdenv.cc
+    crossStdenv.configs.avr.cc
     gcc-arm-embedded
     bintools-unwrapped
     libffi
diff --git a/pkgs/servers/klipper/klipper-flash.nix b/pkgs/servers/klipper/klipper-flash.nix
index 866e39842167..5bc796180526 100644
--- a/pkgs/servers/klipper/klipper-flash.nix
+++ b/pkgs/servers/klipper/klipper-flash.nix
@@ -2,7 +2,7 @@
   lib,
   writeShellApplication,
   gnumake,
-  pkgsCross,
+  crossStdenv,
   klipper,
   klipper-firmware,
   python3,
@@ -28,7 +28,7 @@ writeShellApplication {
   runtimeInputs =
     [
       python3
-      pkgsCross.avr.stdenv.cc
+      crossStdenv.configs.avr.cc
       gnumake
     ]
     ++ lib.optionals (boardArch == "avr") [ avrdude ]
