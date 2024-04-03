From: "Nathan Ringo" <nathan@remexre.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] Adds the packages needed for Java.
Date: Wed, 03 Apr 2024 18:30:26 +0000
Message-ID: <301317.patch.06c3c627a287@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/06c3c627a28741d5e1133e667f7b18ce8bf91276
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mplab-x/wrapper.nix | 39 +++++++++++++++++--
 1 file changed, 36 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/mplab-x/wrapper.nix b/pkgs/applications/editors/mplab-x/wrapper.nix
index 5cbbf95fc373..ca4fd65456ec 100644
--- a/pkgs/applications/editors/mplab-x/wrapper.nix
+++ b/pkgs/applications/editors/mplab-x/wrapper.nix
@@ -1,12 +1,45 @@
-{ lib, buildFHSEnv, execline, fuse-overlayfs, glibc, mplab-x-unwrapped, rsync
-, systemdLibs, writeShellApplication,
+{ lib, alsa-lib, at-spi2-atk, buildFHSEnv, cairo, corefonts, cups, dbus
+, execline, fuse-overlayfs, expat, glib, glibc, gtk2, gtk3, libdrm, libxkbcommon
+, libusb1, libxslt, mesa, mplab-x-unwrapped, nspr, nss, pango, rsync
+, systemdLibs, writeShellApplication, xorg,
 
 microchip-xc16 }:
 
 let
   fhsEnv = buildFHSEnv {
     name = "mplab-x-fhs-env";
-    targetPkgs = pkgs: [ glibc systemdLibs ];
+    targetPkgs = pkgs: [
+      alsa-lib
+      at-spi2-atk
+      cairo
+      corefonts
+      cups
+      dbus
+      expat
+      glib
+      glibc
+      gtk2
+      gtk3
+      libdrm
+      libxkbcommon
+      libxslt
+      libusb1
+      mesa
+      nspr
+      nss
+      pango
+      systemdLibs
+      xorg.libX11
+      xorg.libXcomposite
+      xorg.libXdamage
+      xorg.libXext
+      xorg.libXfixes
+      xorg.libXi
+      xorg.libXrandr
+      xorg.libXrender
+      xorg.libXtst
+      xorg.libxcb
+    ];
   };
 
   stage2 = writeShellApplication {
