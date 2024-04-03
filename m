From: "Nathan Ringo" <nathan@remexre.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] squashme, adds a currently-broken start script
Date: Wed, 03 Apr 2024 18:30:16 +0000
Message-ID: <301317.patch.0d778e4b7fed@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/0d778e4b7fedaee9570b0854074db5d9145ca1dd
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mplab-x/default.nix | 38 +++++++++++++++++--
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/mplab-x/default.nix b/pkgs/applications/editors/mplab-x/default.nix
index 608ff05dfa76..10f7f63bdfbd 100644
--- a/pkgs/applications/editors/mplab-x/default.nix
+++ b/pkgs/applications/editors/mplab-x/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenvNoCC, bubblewrap, buildFHSEnv, fakeroot, fetchurl, glibc, rsync }:
+{ lib, stdenvNoCC, bubblewrap, buildFHSEnv, execline, fakeroot, fetchurl, glibc
+, rsync, runtimeShell, writeText }:
 
 let
   fhsEnv = buildFHSEnv {
@@ -6,6 +7,32 @@ let
     targetPkgs = pkgs: [ fakeroot glibc ];
   };
 
+  mplab-ide-script = writeText "mplab_ide" ''
+    #!${execline}/bin/execlineb -s0
+
+    importas -i XDG_RUNTIME_DIR XDG_RUNTIME_DIR
+    define rt ''${XDG_RUNTIME_DIR}/mplab-x
+    if { mkdir -p $rt }
+
+    unshare -mUr --
+    if { mount -t tmpfs mplab-x $rt }
+    if { mkdir ''${rt}/lower ''${rt}/mount }
+    if { ${rsync}/bin/rsync -rlp @out@/etc/ ''${rt}/lower/etc/ }
+    if { mount -t overlay etc -o lowerdir=/:''${rt}/lower ''${rt}/mount }
+
+    ${bubblewrap}/bin/bwrap
+      --bind    ''${rt}/mount  /
+      --ro-bind ${glibc}/lib   /lib
+      --ro-bind ${glibc}/lib64 /lib64
+      --dev /dev
+      --proc /proc
+      --tmpfs /tmp
+      --
+
+    if { echo @out@/opt/microchip/mplabx/v6.20/mplab_platform/bin/mplab_ide $@ }
+    busybox sh
+  '';
+
 in stdenvNoCC.mkDerivation rec {
   pname = "mplab-x";
   version = "6.20";
@@ -55,12 +82,15 @@ in stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/etc $out/usr/share
+    mkdir -p $out/bin $out/etc $out/usr/share
     cp -r chroot/etc/.mplab_ide $out/etc/
     cp -r chroot/etc/udev $out/etc/
     cp -r chroot/usr/share/applications chroot/usr/share/icons $out/usr/share/
     cp -r chroot/opt $out/
 
+    substituteAll ${mplab-ide-script} $out/bin/mplab_ide
+    chmod +x $out/bin/mplab_ide
+
     runHook postInstall
   '';
 
@@ -73,7 +103,7 @@ in stdenvNoCC.mkDerivation rec {
       "An expandable, highly configurable software program that incorporates powerful tools to help you discover, configure, develop, debug and qualify embedded designs for most of Microchip's microcontrollers and digital signal controllers.";
     license = licenses.unfree;
     maintainers = with maintainers; [ remexre ];
-    platforms = platforms.all;
-    # mainProgram = "nano";
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "mplab_ide";
   };
 }
