From: "Nathan Ringo" <nathan@remexre.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] squashme
Date: Wed, 03 Apr 2024 18:30:18 +0000
Message-ID: <301317.patch.3f527c501a0d@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/3f527c501a0d83f46b437be91f99e204ddabe7a4
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mplab-x/wrapper.nix | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/editors/mplab-x/wrapper.nix b/pkgs/applications/editors/mplab-x/wrapper.nix
index b1e1f6627332..338877882f09 100644
--- a/pkgs/applications/editors/mplab-x/wrapper.nix
+++ b/pkgs/applications/editors/mplab-x/wrapper.nix
@@ -1,18 +1,10 @@
-{ lib, buildFHSEnv, execline, fuse-overlayfs, glibc, mplab-x-unwrapped, rsync
-, systemdLibs, xorg, writeShellApplication }:
+{ lib, buildFHSEnv, execline, fuse-overlayfs, glibc, jdk8, mplab-x-unwrapped
+, rsync, systemdLibs, writeShellApplication }:
 
 let
   fhsEnv = buildFHSEnv {
-    name = "mplab-x-build-fhs-env";
-    targetPkgs = pkgs: [
-      glibc
-      systemdLibs
-      xorg.libX11
-      xorg.libXext
-      xorg.libXi
-      xorg.libXrender
-      xorg.libXtst
-    ];
+    name = "mplab-x-fhs-env";
+    targetPkgs = pkgs: [ glibc systemdLibs ];
   };
 
   stage2 = writeShellApplication {
@@ -29,10 +21,11 @@ let
       rsync -rlp ${fhsEnv.fhsenv}/             "$rt/overlay/"
       rsync -rlp ${mplab-x-unwrapped}/etc/     "$rt/overlay/etc/"
       ln -s ${mplab-x-unwrapped}/opt/microchip "$rt/overlay/opt/microchip"
+      ln -s "$HOME"                            "$rt/overlay/root"
 
       # Make and mount (with FUSE) the newroot subdirectory.
       mkdir "$rt/newroot"
-      fuse-overlayfs -o lowerdir=/:"$rt/overlay" "$rt/newroot"
+      fuse-overlayfs -o lowerdir="$rt/overlay":/ "$rt/newroot"
       trap 'fusermount -zu "$rt/newroot"' EXIT
 
       # Set up /dev in the new rootfs.
@@ -63,7 +56,8 @@ let
       # Chroot into the new rootfs and launch the IDE.
       export LD_LIBRARY_PATH="/lib''${LD_LIBRARY_PATH:+:}''${LD_LIBRARY_PATH:-}"
       chroot "$rt/newroot" execline-cd "$(pwd)" \
-        ${mplab-x-unwrapped}/opt/microchip/mplabx/v6.20/mplab_platform/bin/mplab_ide
+        ${mplab-x-unwrapped}/opt/microchip/mplabx/v6.20/mplab_platform/bin/mplab_ide \
+        --jdkhome ${jdk8}
     '';
 
     inherit (mplab-x-unwrapped) meta;
