From: "Nathan Ringo" <nathan@remexre.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] Adds the Microchip XC16 compiler.
Date: Wed, 03 Apr 2024 18:30:22 +0000
Message-ID: <301317.patch.87b642321275@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/87b642321275a1adf9358638a1d42f2d345d6d90
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mplab-x/wrapper.nix | 34 ++++-------
 .../compilers/microchip/xc16/default.nix      | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 75 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/compilers/microchip/xc16/default.nix

diff --git a/pkgs/applications/editors/mplab-x/wrapper.nix b/pkgs/applications/editors/mplab-x/wrapper.nix
index 54e9cf02cb69..f3e411dd2644 100644
--- a/pkgs/applications/editors/mplab-x/wrapper.nix
+++ b/pkgs/applications/editors/mplab-x/wrapper.nix
@@ -1,5 +1,7 @@
-{ lib, buildFHSEnv, execline, fuse-overlayfs, glibc, jdk8, mplab-x-unwrapped
-, rsync, systemdLibs, writeShellApplication }:
+{ lib, buildFHSEnv, execline, fuse-overlayfs, glibc, mplab-x-unwrapped, rsync
+, systemdLibs, writeShellApplication,
+
+microchip-xc16 }:
 
 let
   fhsEnv = buildFHSEnv {
@@ -9,7 +11,13 @@ let
 
   stage2 = writeShellApplication {
     name = "mplab_ide-wrapper";
-    runtimeInputs = [ execline fuse-overlayfs rsync ];
+    runtimeInputs = [
+      execline
+      fuse-overlayfs
+      rsync
+
+      microchip-xc16
+    ];
     text = ''
       # Make the rt directory, isolated from the host filesystem.
       rt="$XDG_RUNTIME_DIR/mplab-x"
@@ -28,23 +36,6 @@ let
       fuse-overlayfs -o lowerdir="$rt/overlay":/ "$rt/newroot"
       trap 'fusermount -zu "$rt/newroot"' EXIT
 
-      # Set up /dev in the new rootfs.
-      # mount -t tmpfs dev "$rt/newroot/dev"
-      # touch "$rt/newroot/dev"/{full,null,random,tty,urandom,zero}
-      # mkdir "$rt/newroot/dev/pts"
-      # ln -s /proc/self/fd   "$rt/newroot/dev/fd"
-      # ln -s pts/ptmx        "$rt/newroot/dev/ptmx"
-      # ln -s /proc/self/fd/0 "$rt/newroot/dev/stdin"
-      # ln -s /proc/self/fd/1 "$rt/newroot/dev/stdout"
-      # ln -s /proc/self/fd/2 "$rt/newroot/dev/stderr"
-      # mount -t devpts devpts     "$rt/newroot/dev/pts"
-      # mount --rbind /dev/full    "$rt/newroot/dev/full"
-      # mount --rbind /dev/null    "$rt/newroot/dev/null"
-      # mount --rbind /dev/random  "$rt/newroot/dev/random"
-      # mount --rbind /dev/tty     "$rt/newroot/dev/tty"
-      # mount --rbind /dev/urandom "$rt/newroot/dev/urandom"
-      # mount --rbind /dev/zero    "$rt/newroot/dev/zero"
-
       # Bind mount some subtrees we want to make mutable.
       mount --rbind /dev  "$rt/newroot/dev"
       mount --rbind /home "$rt/newroot/home"
@@ -56,8 +47,7 @@ let
       # Chroot into the new rootfs and launch the IDE.
       export LD_LIBRARY_PATH="/lib''${LD_LIBRARY_PATH:+:}''${LD_LIBRARY_PATH:-}"
       chroot "$rt/newroot" execline-cd "$(pwd)" \
-        ${mplab-x-unwrapped}/opt/microchip/mplabx/v${mplab-x-unwrapped.version}/mplab_platform/bin/mplab_ide \
-        # --jdkhome ${jdk8}
+        ${mplab-x-unwrapped}/opt/microchip/mplabx/v${mplab-x-unwrapped.version}/mplab_platform/bin/mplab_ide
     '';
 
     inherit (mplab-x-unwrapped) meta;
diff --git a/pkgs/development/compilers/microchip/xc16/default.nix b/pkgs/development/compilers/microchip/xc16/default.nix
new file mode 100644
index 000000000000..422ad46b32c3
--- /dev/null
+++ b/pkgs/development/compilers/microchip/xc16/default.nix
@@ -0,0 +1,61 @@
+{ lib, stdenvNoCC, bubblewrap, buildFHSEnv, fakeroot, fetchurl, glibc, rsync }:
+
+let
+  fhsEnv = buildFHSEnv {
+    name = "mplab-x-build-fhs-env";
+    targetPkgs = pkgs: [ fakeroot glibc ];
+  };
+
+in stdenvNoCC.mkDerivation rec {
+  pname = "microchip-xc16-unwrapped";
+  version = "2.10";
+
+  src = fetchurl {
+    url =
+      "https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/xc16-v${version}-full-install-linux64-installer.run";
+    hash = "sha256-1k1ec5Hshi1N0Wk2G2aAtyX4lgQ1EhcJtF6xpK/hXcg=";
+  };
+
+  nativeBuildInputs = [ bubblewrap rsync ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    install $src installer.run
+
+    runHook postUnpack
+  '';
+  installPhase = ''
+    runHook preInstall
+
+    rsync -a ${fhsEnv.fhsenv}/ chroot/
+    find chroot -type d -exec chmod 755 {} \;
+    echo "root:x:0:0:root:/root:/bin/bash" > chroot/etc/passwd
+    echo "root:x:0:root" > chroot/etc/group
+    mkdir -p chroot/tmp/home
+
+    bwrap \
+      --bind chroot / \
+      --bind /nix /nix \
+      --ro-bind installer.run /installer \
+      --setenv HOME /tmp/home \
+      -- /bin/fakeroot /installer \
+      --LicenseType FreeMode \
+      --mode unattended \
+      --netservername localhost \
+      --prefix $out
+
+    runHook postInstall
+  '';
+  dontFixup = true;
+
+  meta = with lib; {
+    homepage =
+      "https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers";
+    description =
+      "Microchip's MPLAB XC16 C compiler toolchain for their dsPIC and PIC24 microcontroller families";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ remexre ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50c32ce98ece..46058ce5c284 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33636,6 +33636,8 @@ with pkgs;
 
   memento = libsForQt5.callPackage ../applications/video/memento { };
 
+  microchip-xc16 = callPackage ../development/compilers/microchip/xc16 { };
+
   mm = callPackage ../applications/networking/instant-messengers/mm { };
 
   mm-common = callPackage ../development/libraries/mm-common { };
