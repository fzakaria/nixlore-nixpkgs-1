From: "nyadiia" <nyadiia@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] started xc8, xc32, and xc-dsc compilers. currently not working
Date: Wed, 03 Apr 2024 18:30:28 +0000
Message-ID: <301317.patch.e9fb4460ef83@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/e9fb4460ef83926abd563d03d74367ef1033455b
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mplab-x/wrapper.nix | 12 +++-
 .../compilers/microchip/xc-dsc/default.nix    | 61 +++++++++++++++++++
 .../compilers/microchip/xc16/default.nix      |  4 +-
 .../compilers/microchip/xc32/default.nix      | 61 +++++++++++++++++++
 .../compilers/microchip/xc8/default.nix       | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +
 6 files changed, 199 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/compilers/microchip/xc-dsc/default.nix
 create mode 100644 pkgs/development/compilers/microchip/xc32/default.nix
 create mode 100644 pkgs/development/compilers/microchip/xc8/default.nix

diff --git a/pkgs/applications/editors/mplab-x/wrapper.nix b/pkgs/applications/editors/mplab-x/wrapper.nix
index ca4fd65456ec..85136e4cda92 100644
--- a/pkgs/applications/editors/mplab-x/wrapper.nix
+++ b/pkgs/applications/editors/mplab-x/wrapper.nix
@@ -3,7 +3,11 @@
 , libusb1, libxslt, mesa, mplab-x-unwrapped, nspr, nss, pango, rsync
 , systemdLibs, writeShellApplication, xorg,
 
-microchip-xc16 }:
+# microchip-xc8,
+microchip-xc16,
+# microchip-xc32,
+# microchip-xc-dsc
+}:
 
 let
   fhsEnv = buildFHSEnv {
@@ -45,6 +49,12 @@ let
   stage2 = writeShellApplication {
     name = "mplab_ide-wrapper";
     runtimeInputs = [ execline fuse-overlayfs rsync ];
+      # mkdir "$rt/overlay/opt/microchip/xc8"
+      # ln -s ${microchip-xc8} "$rt/overlay/opt/microchip/xc8/v${microchip-xc8.version}"
+      # mkdir "$rt/overlay/opt/microchip/xc32"
+      # ln -s ${microchip-xc32} "$rt/overlay/opt/microchip/xc32/v${microchip-xc32.version}"
+      # mkdir "$rt/overlay/opt/microchip/xc-dsc"
+      # ln -s ${microchip-xc-dsc} "$rt/overlay/opt/microchip/xc-dsc/v${microchip-xc-dsc.version}"
     text = ''
       # Make the rt directory, isolated from the host filesystem.
       rt="$XDG_RUNTIME_DIR/mplab-x"
diff --git a/pkgs/development/compilers/microchip/xc-dsc/default.nix b/pkgs/development/compilers/microchip/xc-dsc/default.nix
new file mode 100644
index 000000000000..9c99f54af87a
--- /dev/null
+++ b/pkgs/development/compilers/microchip/xc-dsc/default.nix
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
+  pname = "microchip-xc-dsc-unwrapped";
+  version = "3.00";
+
+  src = fetchurl {
+    url =
+      "https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/xc-dsc-v${version}-full-install-linux64-installer.run";
+    hash = "sha256-129EUXfFQP2p3bdoRLIlZQqg+Dy5ZJLBjHcLbxsw4bw=";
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
+      "Microchip's MPLAB XC16 C compiler toolchain for all dsPIC DSCs";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ remexre nyadiia ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/development/compilers/microchip/xc16/default.nix b/pkgs/development/compilers/microchip/xc16/default.nix
index 422ad46b32c3..ba9bdd936d8e 100644
--- a/pkgs/development/compilers/microchip/xc16/default.nix
+++ b/pkgs/development/compilers/microchip/xc16/default.nix
@@ -53,9 +53,9 @@ in stdenvNoCC.mkDerivation rec {
     homepage =
       "https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers";
     description =
-      "Microchip's MPLAB XC16 C compiler toolchain for their dsPIC and PIC24 microcontroller families";
+      "Microchip's MPLAB XC16 C compiler toolchain for all 16-bit PIC microcontrollers (MCUs)";
     license = licenses.unfree;
-    maintainers = with maintainers; [ remexre ];
+    maintainers = with maintainers; [ remexre nyadiia ];
     platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/development/compilers/microchip/xc32/default.nix b/pkgs/development/compilers/microchip/xc32/default.nix
new file mode 100644
index 000000000000..4458ac65cdb4
--- /dev/null
+++ b/pkgs/development/compilers/microchip/xc32/default.nix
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
+  pname = "microchip-xc32-unwrapped";
+  version = "4.35";
+
+  src = fetchurl {
+    url =
+      "https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/xc32-v${version}-full-install-linux-x64-installer.run";
+    hash = "sha256-TYRPGJZMn9LEoLgvITGB++xBKHzf+2s/GLSNZu/+f9Y=";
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
+      "Microchip's MPLAB XC16 C compiler toolchain for all 32-bit PIC and SAM MCUs and MPUs featuring Arm® and MIPS® cores";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ remexre nyadiia ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/development/compilers/microchip/xc8/default.nix b/pkgs/development/compilers/microchip/xc8/default.nix
new file mode 100644
index 000000000000..43a7adf3b288
--- /dev/null
+++ b/pkgs/development/compilers/microchip/xc8/default.nix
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
+  pname = "microchip-xc8-unwrapped";
+  version = "2.46";
+
+  src = fetchurl {
+    url =
+      "https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/xc8-v${version}-full-install-linux-x64-installer.run";
+    hash = "sha256-FlWPjPEKpq+Nla3ucC4+VwWIEM+0Tsdf1LveAYV2CSs=";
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
+      "Microchip's MPLAB XC8 C compiler toolchain for all 8-bit PIC® and AVR® microcontrollers (MCUs).";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ remexre nyadiia ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46058ce5c284..fd861aa07ac4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33636,7 +33636,10 @@ with pkgs;
 
   memento = libsForQt5.callPackage ../applications/video/memento { };
 
+  microchip-xc8 = callPackage ../development/compilers/microchip/xc8 { };
   microchip-xc16 = callPackage ../development/compilers/microchip/xc16 { };
+  microchip-xc32 = callPackage ../development/compilers/microchip/xc32 { };
+  microchip-xc-dsc = callPackage ../development/compilers/microchip/xc-dsc { };
 
   mm = callPackage ../applications/networking/instant-messengers/mm { };
 
