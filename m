From: "nyadiia" <nyadiia@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] mplab-x: runs once again, everything is properly put into pkgs/by-name
Date: Wed, 03 Apr 2024 18:30:34 +0000
Message-ID: <301317.patch.4adf37c636f5@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/4adf37c636f531b688198da12c11a840c65d2e38
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mplab-x-unwrapped/package.nix |  83 ++++++++
 pkgs/by-name/mp/mplab-x/package.nix           | 191 +++++++++++-------
 pkgs/by-name/mp/mplab-x/wrapper.nix           | 129 ------------
 pkgs/top-level/all-packages.nix               |  12 --
 4 files changed, 202 insertions(+), 213 deletions(-)
 create mode 100644 pkgs/by-name/mp/mplab-x-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/mp/mplab-x/wrapper.nix

diff --git a/pkgs/by-name/mp/mplab-x-unwrapped/package.nix b/pkgs/by-name/mp/mplab-x-unwrapped/package.nix
new file mode 100644
index 000000000000..cdbaf799db0d
--- /dev/null
+++ b/pkgs/by-name/mp/mplab-x-unwrapped/package.nix
@@ -0,0 +1,83 @@
+{ lib, stdenvNoCC, bubblewrap, buildFHSEnv, fakeroot, fetchurl, glibc, rsync }:
+
+let
+  fhsEnv = buildFHSEnv {
+    name = "mplab-x-build-fhs-env";
+    targetPkgs = pkgs: [ fakeroot glibc ];
+  };
+
+in
+stdenvNoCC.mkDerivation rec {
+  pname = "mplab-x-unwrapped";
+  version = "6.15";
+
+  src = fetchurl {
+    url =
+      "https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/MPLABX-v${version}-linux-installer.tar";
+    hash = "sha256-ZiiijuCC4cOfJ5MdMDZ+LyUAzqIJDLTN93nKoZtpTGE=";
+    # The Microchip server requires this Referer to allow the download.
+    curlOptsList = [
+      "--referer"
+      "https://www.microchip.com/en-us/tools-resources/develop/mplab-x-ide"
+    ];
+  };
+
+  outputs = [ "out" ];
+
+  nativeBuildInputs = [ bubblewrap rsync ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    tar xf $src MPLABX-v${version}-linux-installer.sh
+    sh MPLABX-v${version}-linux-installer.sh \
+      --tar xf ./MPLABX-v${version}-linux-installer.run
+
+    runHook postUnpack
+  '';
+  buildPhase = ''
+    runHook preBuild
+
+    rsync -a ${fhsEnv.fhsenv}/ chroot/
+    find chroot -type d -exec chmod 755 {} \;
+    echo "root:x:0:0:root:/root:/bin/bash" > chroot/etc/passwd
+    echo "root:x:0:root" > chroot/etc/group
+    mkdir -p chroot/tmp/home
+
+    bwrap \
+      --bind chroot / \
+      --ro-bind /nix /nix \
+      --ro-bind MPLABX-v${version}-linux-installer.run /installer \
+      --setenv HOME /tmp/home \
+      -- /bin/fakeroot /installer --mode unattended
+
+    # rm -r chroot/opt/microchip/mplabx/v${version}/sys
+
+    runHook postBuild
+  '';
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/etc $out/usr/share
+    cp -r chroot/etc/.mplab_ide $out/etc/
+    cp -r chroot/etc/udev $out/etc/
+    cp -r chroot/usr/share/applications chroot/usr/share/icons $out/usr/share/
+    cp -r chroot/opt $out/
+    # cp -r chroot/usr/lib/udev
+
+    runHook postInstall
+  '';
+  dontFixup = true;
+
+  passthru = { inherit fhsEnv; };
+
+  meta = with lib; {
+    homepage =
+      "https://www.microchip.com/en-us/tools-resources/develop/mplab-x-ide";
+    description =
+      "An expandable, highly configurable software program that incorporates powerful tools to help you discover, configure, develop, debug and qualify embedded designs for most of Microchip's microcontrollers and digital signal controllers.";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ remexre nyadiia ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/mp/mplab-x/package.nix b/pkgs/by-name/mp/mplab-x/package.nix
index c1dbc494b4cb..d57bb33c24a7 100644
--- a/pkgs/by-name/mp/mplab-x/package.nix
+++ b/pkgs/by-name/mp/mplab-x/package.nix
@@ -1,82 +1,129 @@
-{ lib, stdenvNoCC, bubblewrap, buildFHSEnv, fakeroot, fetchurl, glibc, rsync }:
+{ lib
+, alsa-lib
+, at-spi2-atk
+, buildFHSEnv
+, cairo
+, corefonts
+, cups
+, dbus
+, execline
+, fuse-overlayfs
+, expat
+, glib
+, glibc
+, gtk2
+, gtk3
+, libdrm
+, libxkbcommon
+, libusb1
+, libxslt
+, mesa
+, mplab-x-unwrapped
+, nspr
+, nss
+, pango
+, rsync
+, systemdLibs
+, writeShellApplication
+, xorg
+# , microchip-xc8
+, microchip-xc16
+# , microchip-xc32
+# , microchip-xc-dsc
+}:
 
 let
   fhsEnv = buildFHSEnv {
-    name = "mplab-x-build-fhs-env";
-    targetPkgs = pkgs: [ fakeroot glibc ];
-  };
-
-in
-stdenvNoCC.mkDerivation rec {
-  pname = "mplab-x-unwrapped";
-  version = "6.15";
-
-  src = fetchurl {
-    url =
-      "https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/MPLABX-v${version}-linux-installer.tar";
-    hash = "sha256-ZiiijuCC4cOfJ5MdMDZ+LyUAzqIJDLTN93nKoZtpTGE=";
-    # The Microchip server requires this Referer to allow the download.
-    curlOptsList = [
-      "--referer"
-      "https://www.microchip.com/en-us/tools-resources/develop/mplab-x-ide"
+    name = "mplab-x-fhs-env";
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
     ];
   };
 
-  outputs = [ "out" "dev" ];
-
-  nativeBuildInputs = [ bubblewrap rsync ];
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    tar xf $src MPLABX-v${version}-linux-installer.sh
-    sh MPLABX-v${version}-linux-installer.sh \
-      --tar xf ./MPLABX-v${version}-linux-installer.run
-
-    runHook postUnpack
-  '';
-  buildPhase = ''
-    runHook preBuild
-
-    rsync -a ${fhsEnv.fhsenv}/ chroot/
-    find chroot -type d -exec chmod 755 {} \;
-    echo "root:x:0:0:root:/root:/bin/bash" > chroot/etc/passwd
-    echo "root:x:0:root" > chroot/etc/group
-    mkdir -p chroot/tmp/home
-
-    bwrap \
-      --bind chroot / \
-      --ro-bind /nix /nix \
-      --ro-bind MPLABX-v${version}-linux-installer.run /installer \
-      --setenv HOME /tmp/home \
-      -- /bin/fakeroot /installer --mode unattended
-
-    # rm -r chroot/opt/microchip/mplabx/v${version}/sys
-
-    runHook postBuild
-  '';
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/etc $out/usr/share
-    cp -r chroot/etc/.mplab_ide $out/etc/
-    cp -r chroot/etc/udev $out/etc/
-    cp -r chroot/usr/share/applications chroot/usr/share/icons $out/usr/share/
-    cp -r chroot/opt $out/
+  stage2 = writeShellApplication {
+    name = "mplab_ide-wrapper";
+    runtimeInputs = [ execline fuse-overlayfs rsync ];
+    # mkdir "$rt/overlay/opt/microchip/xc8"
+    # ln -s ${microchip-xc8} "$rt/overlay/opt/microchip/xc8/v${microchip-xc8.version}"
+    # mkdir "$rt/overlay/opt/microchip/xc32"
+    # ln -s ${microchip-xc32} "$rt/overlay/opt/microchip/xc32/v${microchip-xc32.version}"
+    # mkdir "$rt/overlay/opt/microchip/xc-dsc"
+    # ln -s ${microchip-xc-dsc} "$rt/overlay/opt/microchip/xc-dsc/v${microchip-xc-dsc.version}"
+    text = ''
+      # Make the rt directory, isolated from the host filesystem.
+      rt="$XDG_RUNTIME_DIR/mplab-x"
+      mkdir -p "$rt"
+      mount -t tmpfs mplab-x-wrapper "$rt"
+
+      # Make and populate the overlay subdirectory.
+      mkdir -p "$rt/overlay/opt/microchip"
+      rsync -rlp ${fhsEnv.fhsenv}/             "$rt/overlay/"
+      rsync -rlp ${mplab-x-unwrapped}/etc/     "$rt/overlay/etc/"
+      ln -s "$HOME"                            "$rt/overlay/root"
+      for f in ${mplab-x-unwrapped}/opt/microchip/*; do
+        ln -s "$f" "$rt/overlay/opt/microchip/"
+      done
+
+      mkdir "$rt/overlay/opt/microchip/xc16"
+      ln -s ${microchip-xc16} "$rt/overlay/opt/microchip/xc16/v${microchip-xc16.version}"
+
+      # Make and mount (with FUSE) the newroot subdirectory.
+      mkdir "$rt/newroot"
+      fuse-overlayfs -o lowerdir="$rt/overlay":/ "$rt/newroot"
+      trap 'fusermount -zu "$rt/newroot"' EXIT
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
+        ${mplab-x-unwrapped}/opt/microchip/mplabx/v${mplab-x-unwrapped.version}/mplab_platform/bin/mplab_ide
+    '';
+
+    inherit (mplab-x-unwrapped) meta;
+  };
 
-    runHook postInstall
+in
+writeShellApplication {
+  name = "mplab_ide";
+  text = ''
+    unshare -mUr -- ${lib.getExe stage2} "$@"
   '';
-  dontFixup = true;
 
-  passthru = { inherit fhsEnv; };
-
-  meta = with lib; {
-    homepage =
-      "https://www.microchip.com/en-us/tools-resources/develop/mplab-x-ide";
-    description =
-      "An expandable, highly configurable software program that incorporates powerful tools to help you discover, configure, develop, debug and qualify embedded designs for most of Microchip's microcontrollers and digital signal controllers.";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ remexre nyadiia ];
-    platforms = [ "x86_64-linux" ];
-  };
+  inherit (mplab-x-unwrapped) meta;
 }
diff --git a/pkgs/by-name/mp/mplab-x/wrapper.nix b/pkgs/by-name/mp/mplab-x/wrapper.nix
deleted file mode 100644
index b8bd165a175a..000000000000
--- a/pkgs/by-name/mp/mplab-x/wrapper.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{ lib
-, alsa-lib
-, at-spi2-atk
-, buildFHSEnv
-, cairo
-, corefonts
-, cups
-, dbus
-, execline
-, fuse-overlayfs
-, expat
-, glib
-, glibc
-, gtk2
-, gtk3
-, libdrm
-, libxkbcommon
-, libusb1
-, libxslt
-, mesa
-, mplab-x-unwrapped
-, nspr
-, nss
-, pango
-, rsync
-, systemdLibs
-, writeShellApplication
-, xorg
-# , microchip-xc8
-, microchip-xc16
-# , microchip-xc32
-# , microchip-xc-dsc
-}:
-
-let
-  fhsEnv = buildFHSEnv {
-    name = "mplab-x-fhs-env";
-    targetPkgs = pkgs: [
-      alsa-lib
-      at-spi2-atk
-      cairo
-      corefonts
-      cups
-      dbus
-      expat
-      glib
-      glibc
-      gtk2
-      gtk3
-      libdrm
-      libxkbcommon
-      libxslt
-      libusb1
-      mesa
-      nspr
-      nss
-      pango
-      systemdLibs
-      xorg.libX11
-      xorg.libXcomposite
-      xorg.libXdamage
-      xorg.libXext
-      xorg.libXfixes
-      xorg.libXi
-      xorg.libXrandr
-      xorg.libXrender
-      xorg.libXtst
-      xorg.libxcb
-    ];
-  };
-
-  stage2 = writeShellApplication {
-    name = "mplab_ide-wrapper";
-    runtimeInputs = [ execline fuse-overlayfs rsync ];
-    # mkdir "$rt/overlay/opt/microchip/xc32"
-    # ln -s ${microchip-xc32} "$rt/overlay/opt/microchip/xc32/v${microchip-xc32.version}"
-    # mkdir "$rt/overlay/opt/microchip/xc-dsc"
-    # ln -s ${microchip-xc-dsc} "$rt/overlay/opt/microchip/xc-dsc/v${microchip-xc-dsc.version}"
-    text = ''
-      # Make the rt directory, isolated from the host filesystem.
-      rt="$XDG_RUNTIME_DIR/mplab-x"
-      mkdir -p "$rt"
-      mount -t tmpfs mplab-x-wrapper "$rt"
-
-      # Make and populate the overlay subdirectory.
-      mkdir -p "$rt/overlay/opt/microchip"
-      rsync -rlp ${fhsEnv.fhsenv}/             "$rt/overlay/"
-      rsync -rlp ${mplab-x-unwrapped}/etc/     "$rt/overlay/etc/"
-      ln -s "$HOME"                            "$rt/overlay/root"
-      for f in ${mplab-x-unwrapped}/opt/microchip/*; do
-        ln -s "$f" "$rt/overlay/opt/microchip/"
-      done
-
-      # mkdir "$rt/overlay/opt/microchip/xc8"
-      # ln -s ${microchip-xc8} "$rt/overlay/opt/microchip/xc8/v${microchip-xc8.version}"
-      mkdir "$rt/overlay/opt/microchip/xc16"
-      ln -s ${microchip-xc16} "$rt/overlay/opt/microchip/xc16/v${microchip-xc16.version}"
-
-      # Make and mount (with FUSE) the newroot subdirectory.
-      mkdir "$rt/newroot"
-      fuse-overlayfs -o lowerdir="$rt/overlay":/ "$rt/newroot"
-      trap 'fusermount -zu "$rt/newroot"' EXIT
-
-      # Bind mount some subtrees we want to make mutable.
-      mount --rbind /dev  "$rt/newroot/dev"
-      mount --rbind /home "$rt/newroot/home"
-      mount --rbind /proc "$rt/newroot/proc"
-      mount --rbind /run  "$rt/newroot/run"
-      mount --rbind /tmp  "$rt/newroot/tmp"
-      mount --rbind /var  "$rt/newroot/var"
-
-      # Chroot into the new rootfs and launch the IDE.
-      export LD_LIBRARY_PATH="/lib''${LD_LIBRARY_PATH:+:}''${LD_LIBRARY_PATH:-}"
-      chroot "$rt/newroot" execline-cd "$(pwd)" \
-        ${mplab-x-unwrapped}/opt/microchip/mplabx/v${mplab-x-unwrapped.version}/mplab_platform/bin/mplab_ide
-    '';
-
-    inherit (mplab-x-unwrapped) meta;
-  };
-
-in
-writeShellApplication {
-  name = "mplab_ide";
-  text = ''
-    unshare -mUr -- ${lib.getExe stage2} "$@"
-  '';
-
-  inherit (mplab-x-unwrapped) meta;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9687dab9c003..e8a5bb73d67b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33636,24 +33636,12 @@ with pkgs;
 
   memento = libsForQt5.callPackage ../applications/video/memento { };
 
-  microchip-xc8 = callPackage ../by-name/mi/microchip-xc8/package.nix;
-
-  microchip-xc16 = callPackage ../by-name/mi/microchip-xc16/package.nix;
-
-  microchip-xc32 = callPackage ../by-name/mi/microchip-xc32/package.nix;
-
-  microchip-xc-dsc = callPackage ../by-name/mi/microchip-xc-dsc/package.nix;
-
   mm = callPackage ../applications/networking/instant-messengers/mm { };
 
   mm-common = callPackage ../development/libraries/mm-common { };
 
   mpc-qt = qt6Packages.callPackage ../applications/video/mpc-qt { };
 
-  mplab-x = callPackage ../by-name/mp/mplab-x/wrapper.nix;
-
-  mplab-x-unwrapped = callPackage ../by-name/mp/mplab-x/package.nix;
-
   mplayer = callPackage ../applications/video/mplayer ({
     libdvdnav = libdvdnav_4_2_1;
   } // (config.mplayer or {}));
