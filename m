From: "Nathan Ringo" <nathan@remexre.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] still squashme; Cleaned up wrapper
Date: Wed, 03 Apr 2024 18:30:17 +0000
Message-ID: <301317.patch.8c10499581ab@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/8c10499581ab7c7b8abe966af6ee38df0abab357
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mplab-x/default.nix | 39 +--------
 pkgs/applications/editors/mplab-x/wrapper.nix | 79 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 86 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/applications/editors/mplab-x/wrapper.nix

diff --git a/pkgs/applications/editors/mplab-x/default.nix b/pkgs/applications/editors/mplab-x/default.nix
index 10f7f63bdfbd..ffe769d69a72 100644
--- a/pkgs/applications/editors/mplab-x/default.nix
+++ b/pkgs/applications/editors/mplab-x/default.nix
@@ -1,5 +1,4 @@
-{ lib, stdenvNoCC, bubblewrap, buildFHSEnv, execline, fakeroot, fetchurl, glibc
-, rsync, runtimeShell, writeText }:
+{ lib, stdenvNoCC, bubblewrap, buildFHSEnv, fakeroot, fetchurl, glibc, rsync }:
 
 let
   fhsEnv = buildFHSEnv {
@@ -7,34 +6,8 @@ let
     targetPkgs = pkgs: [ fakeroot glibc ];
   };
 
-  mplab-ide-script = writeText "mplab_ide" ''
-    #!${execline}/bin/execlineb -s0
-
-    importas -i XDG_RUNTIME_DIR XDG_RUNTIME_DIR
-    define rt ''${XDG_RUNTIME_DIR}/mplab-x
-    if { mkdir -p $rt }
-
-    unshare -mUr --
-    if { mount -t tmpfs mplab-x $rt }
-    if { mkdir ''${rt}/lower ''${rt}/mount }
-    if { ${rsync}/bin/rsync -rlp @out@/etc/ ''${rt}/lower/etc/ }
-    if { mount -t overlay etc -o lowerdir=/:''${rt}/lower ''${rt}/mount }
-
-    ${bubblewrap}/bin/bwrap
-      --bind    ''${rt}/mount  /
-      --ro-bind ${glibc}/lib   /lib
-      --ro-bind ${glibc}/lib64 /lib64
-      --dev /dev
-      --proc /proc
-      --tmpfs /tmp
-      --
-
-    if { echo @out@/opt/microchip/mplabx/v6.20/mplab_platform/bin/mplab_ide $@ }
-    busybox sh
-  '';
-
 in stdenvNoCC.mkDerivation rec {
-  pname = "mplab-x";
+  pname = "mplab-x-unwrapped";
   version = "6.20";
 
   src = fetchurl {
@@ -78,21 +51,18 @@ in stdenvNoCC.mkDerivation rec {
 
     runHook postBuild
   '';
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/etc $out/usr/share
+    mkdir -p $out/etc $out/usr/share
     cp -r chroot/etc/.mplab_ide $out/etc/
     cp -r chroot/etc/udev $out/etc/
     cp -r chroot/usr/share/applications chroot/usr/share/icons $out/usr/share/
     cp -r chroot/opt $out/
 
-    substituteAll ${mplab-ide-script} $out/bin/mplab_ide
-    chmod +x $out/bin/mplab_ide
-
     runHook postInstall
   '';
+  dontFixup = true;
 
   passthru = { inherit fhsEnv; };
 
@@ -104,6 +74,5 @@ in stdenvNoCC.mkDerivation rec {
     license = licenses.unfree;
     maintainers = with maintainers; [ remexre ];
     platforms = [ "x86_64-linux" ];
-    mainProgram = "mplab_ide";
   };
 }
diff --git a/pkgs/applications/editors/mplab-x/wrapper.nix b/pkgs/applications/editors/mplab-x/wrapper.nix
new file mode 100644
index 000000000000..b1e1f6627332
--- /dev/null
+++ b/pkgs/applications/editors/mplab-x/wrapper.nix
@@ -0,0 +1,79 @@
+{ lib, buildFHSEnv, execline, fuse-overlayfs, glibc, mplab-x-unwrapped, rsync
+, systemdLibs, xorg, writeShellApplication }:
+
+let
+  fhsEnv = buildFHSEnv {
+    name = "mplab-x-build-fhs-env";
+    targetPkgs = pkgs: [
+      glibc
+      systemdLibs
+      xorg.libX11
+      xorg.libXext
+      xorg.libXi
+      xorg.libXrender
+      xorg.libXtst
+    ];
+  };
+
+  stage2 = writeShellApplication {
+    name = "mplab_ide-wrapper";
+    runtimeInputs = [ execline fuse-overlayfs rsync ];
+    text = ''
+      # Make the rt directory, isolated from the host filesystem.
+      rt="$XDG_RUNTIME_DIR/mplab-x"
+      mkdir -p "$rt"
+      mount -t tmpfs mplab-x-wrapper "$rt"
+
+      # Make and populate the overlay subdirectory.
+      mkdir -p "$rt/overlay/opt"
+      rsync -rlp ${fhsEnv.fhsenv}/             "$rt/overlay/"
+      rsync -rlp ${mplab-x-unwrapped}/etc/     "$rt/overlay/etc/"
+      ln -s ${mplab-x-unwrapped}/opt/microchip "$rt/overlay/opt/microchip"
+
+      # Make and mount (with FUSE) the newroot subdirectory.
+      mkdir "$rt/newroot"
+      fuse-overlayfs -o lowerdir=/:"$rt/overlay" "$rt/newroot"
+      trap 'fusermount -zu "$rt/newroot"' EXIT
+
+      # Set up /dev in the new rootfs.
+      # mount -t tmpfs dev "$rt/newroot/dev"
+      # touch "$rt/newroot/dev"/{full,null,random,tty,urandom,zero}
+      # mkdir "$rt/newroot/dev/pts"
+      # ln -s /proc/self/fd   "$rt/newroot/dev/fd"
+      # ln -s pts/ptmx        "$rt/newroot/dev/ptmx"
+      # ln -s /proc/self/fd/0 "$rt/newroot/dev/stdin"
+      # ln -s /proc/self/fd/1 "$rt/newroot/dev/stdout"
+      # ln -s /proc/self/fd/2 "$rt/newroot/dev/stderr"
+      # mount -t devpts devpts     "$rt/newroot/dev/pts"
+      # mount --rbind /dev/full    "$rt/newroot/dev/full"
+      # mount --rbind /dev/null    "$rt/newroot/dev/null"
+      # mount --rbind /dev/random  "$rt/newroot/dev/random"
+      # mount --rbind /dev/tty     "$rt/newroot/dev/tty"
+      # mount --rbind /dev/urandom "$rt/newroot/dev/urandom"
+      # mount --rbind /dev/zero    "$rt/newroot/dev/zero"
+
+      # Bind mount some subtrees we want to make mutable.
+      mount --rbind /dev  "$rt/newroot/dev"
+      mount --rbind /home "$rt/newroot/home"
+      mount --rbind /proc "$rt/newroot/proc"
+      mount --rbind /run  "$rt/newroot/run"
+      mount --rbind /tmp  "$rt/newroot/tmp"
+      mount --rbind /var  "$rt/newroot/var"
+
+      # Chroot into the new rootfs and launch the IDE.
+      export LD_LIBRARY_PATH="/lib''${LD_LIBRARY_PATH:+:}''${LD_LIBRARY_PATH:-}"
+      chroot "$rt/newroot" execline-cd "$(pwd)" \
+        ${mplab-x-unwrapped}/opt/microchip/mplabx/v6.20/mplab_platform/bin/mplab_ide
+    '';
+
+    inherit (mplab-x-unwrapped) meta;
+  };
+
+in writeShellApplication {
+  name = "mplab_ide";
+  text = ''
+    unshare -mUr -- ${lib.getExe stage2} "$@"
+  '';
+
+  inherit (mplab-x-unwrapped) meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 007572522de0..50c32ce98ece 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33642,7 +33642,9 @@ with pkgs;
 
   mpc-qt = qt6Packages.callPackage ../applications/video/mpc-qt { };
 
-  mplab-x = callPackage ../applications/editors/mplab-x { };
+  mplab-x = callPackage ../applications/editors/mplab-x/wrapper.nix { };
+
+  mplab-x-unwrapped = callPackage ../applications/editors/mplab-x { };
 
   mplayer = callPackage ../applications/video/mplayer ({
     libdvdnav = libdvdnav_4_2_1;
