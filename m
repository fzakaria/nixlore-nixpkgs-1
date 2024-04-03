From: "nyadiia" <nyadiia@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] mplabx: properly put into pkgs/by-name
Date: Wed, 03 Apr 2024 18:30:31 +0000
Message-ID: <301317.patch.f4b28d0f268b@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/f4b28d0f268b32af60462a19e613da8c508d27d4
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microchip-xc-dsc/package.nix | 61 +++++++++++++++
 pkgs/by-name/mi/microchip-xc16/package.nix   | 61 +++++++++++++++
 pkgs/by-name/mi/microchip-xc32/package.nix   | 61 +++++++++++++++
 pkgs/by-name/mi/microchip-xc8/package.nix    | 63 +++++++++++++++
 pkgs/by-name/mi/microchip/xc-dsc/default.nix | 61 ---------------
 pkgs/by-name/mi/microchip/xc16/default.nix   | 61 ---------------
 pkgs/by-name/mi/microchip/xc32/default.nix   | 61 ---------------
 pkgs/by-name/mi/microchip/xc8/default.nix    | 63 ---------------
 pkgs/by-name/mp/mplabx/default.nix           | 80 --------------------
 pkgs/by-name/mp/mplabx/package.nix           | 80 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              | 12 +--
 11 files changed, 332 insertions(+), 332 deletions(-)
 create mode 100644 pkgs/by-name/mi/microchip-xc-dsc/package.nix
 create mode 100644 pkgs/by-name/mi/microchip-xc16/package.nix
 create mode 100644 pkgs/by-name/mi/microchip-xc32/package.nix
 create mode 100644 pkgs/by-name/mi/microchip-xc8/package.nix
 delete mode 100644 pkgs/by-name/mi/microchip/xc-dsc/default.nix
 delete mode 100644 pkgs/by-name/mi/microchip/xc16/default.nix
 delete mode 100644 pkgs/by-name/mi/microchip/xc32/default.nix
 delete mode 100644 pkgs/by-name/mi/microchip/xc8/default.nix
 delete mode 100644 pkgs/by-name/mp/mplabx/default.nix
 create mode 100644 pkgs/by-name/mp/mplabx/package.nix

diff --git a/pkgs/by-name/mi/microchip-xc-dsc/package.nix b/pkgs/by-name/mi/microchip-xc-dsc/package.nix
new file mode 100644
index 000000000000..9c99f54af87a
--- /dev/null
+++ b/pkgs/by-name/mi/microchip-xc-dsc/package.nix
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
diff --git a/pkgs/by-name/mi/microchip-xc16/package.nix b/pkgs/by-name/mi/microchip-xc16/package.nix
new file mode 100644
index 000000000000..ba9bdd936d8e
--- /dev/null
+++ b/pkgs/by-name/mi/microchip-xc16/package.nix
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
+      "Microchip's MPLAB XC16 C compiler toolchain for all 16-bit PIC microcontrollers (MCUs)";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ remexre nyadiia ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/mi/microchip-xc32/package.nix b/pkgs/by-name/mi/microchip-xc32/package.nix
new file mode 100644
index 000000000000..4458ac65cdb4
--- /dev/null
+++ b/pkgs/by-name/mi/microchip-xc32/package.nix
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
diff --git a/pkgs/by-name/mi/microchip-xc8/package.nix b/pkgs/by-name/mi/microchip-xc8/package.nix
new file mode 100644
index 000000000000..22caf0982e8b
--- /dev/null
+++ b/pkgs/by-name/mi/microchip-xc8/package.nix
@@ -0,0 +1,63 @@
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
+      --debuglevel 4 \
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
diff --git a/pkgs/by-name/mi/microchip/xc-dsc/default.nix b/pkgs/by-name/mi/microchip/xc-dsc/default.nix
deleted file mode 100644
index 9c99f54af87a..000000000000
--- a/pkgs/by-name/mi/microchip/xc-dsc/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib, stdenvNoCC, bubblewrap, buildFHSEnv, fakeroot, fetchurl, glibc, rsync }:
-
-let
-  fhsEnv = buildFHSEnv {
-    name = "mplab-x-build-fhs-env";
-    targetPkgs = pkgs: [ fakeroot glibc ];
-  };
-
-in stdenvNoCC.mkDerivation rec {
-  pname = "microchip-xc-dsc-unwrapped";
-  version = "3.00";
-
-  src = fetchurl {
-    url =
-      "https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/xc-dsc-v${version}-full-install-linux64-installer.run";
-    hash = "sha256-129EUXfFQP2p3bdoRLIlZQqg+Dy5ZJLBjHcLbxsw4bw=";
-  };
-
-  nativeBuildInputs = [ bubblewrap rsync ];
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    install $src installer.run
-
-    runHook postUnpack
-  '';
-  installPhase = ''
-    runHook preInstall
-
-    rsync -a ${fhsEnv.fhsenv}/ chroot/
-    find chroot -type d -exec chmod 755 {} \;
-    echo "root:x:0:0:root:/root:/bin/bash" > chroot/etc/passwd
-    echo "root:x:0:root" > chroot/etc/group
-    mkdir -p chroot/tmp/home
-
-    bwrap \
-      --bind chroot / \
-      --bind /nix /nix \
-      --ro-bind installer.run /installer \
-      --setenv HOME /tmp/home \
-      -- /bin/fakeroot /installer \
-      --LicenseType FreeMode \
-      --mode unattended \
-      --netservername localhost \
-      --prefix $out
-
-    runHook postInstall
-  '';
-  dontFixup = true;
-
-  meta = with lib; {
-    homepage =
-      "https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers";
-    description =
-      "Microchip's MPLAB XC16 C compiler toolchain for all dsPIC DSCs";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ remexre nyadiia ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/mi/microchip/xc16/default.nix b/pkgs/by-name/mi/microchip/xc16/default.nix
deleted file mode 100644
index ba9bdd936d8e..000000000000
--- a/pkgs/by-name/mi/microchip/xc16/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib, stdenvNoCC, bubblewrap, buildFHSEnv, fakeroot, fetchurl, glibc, rsync }:
-
-let
-  fhsEnv = buildFHSEnv {
-    name = "mplab-x-build-fhs-env";
-    targetPkgs = pkgs: [ fakeroot glibc ];
-  };
-
-in stdenvNoCC.mkDerivation rec {
-  pname = "microchip-xc16-unwrapped";
-  version = "2.10";
-
-  src = fetchurl {
-    url =
-      "https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/xc16-v${version}-full-install-linux64-installer.run";
-    hash = "sha256-1k1ec5Hshi1N0Wk2G2aAtyX4lgQ1EhcJtF6xpK/hXcg=";
-  };
-
-  nativeBuildInputs = [ bubblewrap rsync ];
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    install $src installer.run
-
-    runHook postUnpack
-  '';
-  installPhase = ''
-    runHook preInstall
-
-    rsync -a ${fhsEnv.fhsenv}/ chroot/
-    find chroot -type d -exec chmod 755 {} \;
-    echo "root:x:0:0:root:/root:/bin/bash" > chroot/etc/passwd
-    echo "root:x:0:root" > chroot/etc/group
-    mkdir -p chroot/tmp/home
-
-    bwrap \
-      --bind chroot / \
-      --bind /nix /nix \
-      --ro-bind installer.run /installer \
-      --setenv HOME /tmp/home \
-      -- /bin/fakeroot /installer \
-      --LicenseType FreeMode \
-      --mode unattended \
-      --netservername localhost \
-      --prefix $out
-
-    runHook postInstall
-  '';
-  dontFixup = true;
-
-  meta = with lib; {
-    homepage =
-      "https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers";
-    description =
-      "Microchip's MPLAB XC16 C compiler toolchain for all 16-bit PIC microcontrollers (MCUs)";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ remexre nyadiia ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/mi/microchip/xc32/default.nix b/pkgs/by-name/mi/microchip/xc32/default.nix
deleted file mode 100644
index 4458ac65cdb4..000000000000
--- a/pkgs/by-name/mi/microchip/xc32/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib, stdenvNoCC, bubblewrap, buildFHSEnv, fakeroot, fetchurl, glibc, rsync }:
-
-let
-  fhsEnv = buildFHSEnv {
-    name = "mplab-x-build-fhs-env";
-    targetPkgs = pkgs: [ fakeroot glibc ];
-  };
-
-in stdenvNoCC.mkDerivation rec {
-  pname = "microchip-xc32-unwrapped";
-  version = "4.35";
-
-  src = fetchurl {
-    url =
-      "https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/xc32-v${version}-full-install-linux-x64-installer.run";
-    hash = "sha256-TYRPGJZMn9LEoLgvITGB++xBKHzf+2s/GLSNZu/+f9Y=";
-  };
-
-  nativeBuildInputs = [ bubblewrap rsync ];
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    install $src installer.run
-
-    runHook postUnpack
-  '';
-  installPhase = ''
-    runHook preInstall
-
-    rsync -a ${fhsEnv.fhsenv}/ chroot/
-    find chroot -type d -exec chmod 755 {} \;
-    echo "root:x:0:0:root:/root:/bin/bash" > chroot/etc/passwd
-    echo "root:x:0:root" > chroot/etc/group
-    mkdir -p chroot/tmp/home
-
-    bwrap \
-      --bind chroot / \
-      --bind /nix /nix \
-      --ro-bind installer.run /installer \
-      --setenv HOME /tmp/home \
-      -- /bin/fakeroot /installer \
-      --LicenseType FreeMode \
-      --mode unattended \
-      --netservername localhost \
-      --prefix $out
-
-    runHook postInstall
-  '';
-  dontFixup = true;
-
-  meta = with lib; {
-    homepage =
-      "https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers";
-    description =
-      "Microchip's MPLAB XC16 C compiler toolchain for all 32-bit PIC and SAM MCUs and MPUs featuring Arm® and MIPS® cores";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ remexre nyadiia ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/mi/microchip/xc8/default.nix b/pkgs/by-name/mi/microchip/xc8/default.nix
deleted file mode 100644
index 22caf0982e8b..000000000000
--- a/pkgs/by-name/mi/microchip/xc8/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib, stdenvNoCC, bubblewrap, buildFHSEnv, fakeroot, fetchurl, glibc, rsync }:
-
-let
-  fhsEnv = buildFHSEnv {
-    name = "mplab-x-build-fhs-env";
-    targetPkgs = pkgs: [ fakeroot glibc ];
-  };
-
-in
-stdenvNoCC.mkDerivation rec {
-  pname = "microchip-xc8-unwrapped";
-  version = "2.46";
-
-  src = fetchurl {
-    url =
-      "https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/xc8-v${version}-full-install-linux-x64-installer.run";
-    hash = "sha256-FlWPjPEKpq+Nla3ucC4+VwWIEM+0Tsdf1LveAYV2CSs=";
-  };
-
-  nativeBuildInputs = [ bubblewrap rsync ];
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    install $src installer.run
-
-    runHook postUnpack
-  '';
-  installPhase = ''
-    runHook preInstall
-
-    rsync -a ${fhsEnv.fhsenv}/ chroot/
-    find chroot -type d -exec chmod 755 {} \;
-    echo "root:x:0:0:root:/root:/bin/bash" > chroot/etc/passwd
-    echo "root:x:0:root" > chroot/etc/group
-    mkdir -p chroot/tmp/home
-
-    bwrap \
-      --bind chroot / \
-      --bind /nix /nix \
-      --ro-bind installer.run /installer \
-      --setenv HOME /tmp/home \
-      -- /bin/fakeroot /installer \
-      --debuglevel 4 \
-      --LicenseType FreeMode \
-      --mode unattended \
-      --netservername localhost \
-      --prefix $out
-
-    runHook postInstall
-  '';
-  dontFixup = true;
-
-  meta = with lib; {
-    homepage =
-      "https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers";
-    description =
-      "Microchip's MPLAB XC8 C compiler toolchain for all 8-bit PIC® and AVR® microcontrollers (MCUs).";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ remexre nyadiia ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/mp/mplabx/default.nix b/pkgs/by-name/mp/mplabx/default.nix
deleted file mode 100644
index df7307110592..000000000000
--- a/pkgs/by-name/mp/mplabx/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{ lib, stdenvNoCC, bubblewrap, buildFHSEnv, fakeroot, fetchurl, glibc, rsync }:
-
-let
-  fhsEnv = buildFHSEnv {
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
-    ];
-  };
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
-
-    runHook postInstall
-  '';
-  dontFixup = true;
-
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
-}
diff --git a/pkgs/by-name/mp/mplabx/package.nix b/pkgs/by-name/mp/mplabx/package.nix
new file mode 100644
index 000000000000..df7307110592
--- /dev/null
+++ b/pkgs/by-name/mp/mplabx/package.nix
@@ -0,0 +1,80 @@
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0883de26a72..fa8df1e1e853 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33636,13 +33636,13 @@ with pkgs;
 
   memento = libsForQt5.callPackage ../applications/video/memento { };
 
-  microchip-xc8 = callPackage ../by-name/mi/microchip/xc8 { };
+  microchip-xc8 = callPackage ../by-name/mi/microchip-xc8/package.nix { };
 
-  microchip-xc16 = callPackage ../by-name/mi/microchip/xc16 { };
+  microchip-xc16 = callPackage ../by-name/mi/microchip-xc16/package.nix { };
 
-  microchip-xc32 = callPackage ../by-name/mi/microchip/xc32 { };
+  microchip-xc32 = callPackage ../by-name/mi/microchip-xc32/package.nix { };
 
-  microchip-xc-dsc = callPackage ../by-name/mi/microchip/xc-dsc { };
+  microchip-xc-dsc = callPackage ../by-name/mi/microchip-xc-dsc/package.nix { };
 
   mm = callPackage ../applications/networking/instant-messengers/mm { };
 
@@ -33650,9 +33650,9 @@ with pkgs;
 
   mpc-qt = qt6Packages.callPackage ../applications/video/mpc-qt { };
 
-  mplab-x = callPackage ../by-name/mp/wrapper.nix { };
+  mplab-x = callPackage ../by-name/mp/mplabx/wrapper.nix { };
 
-  mplab-x-unwrapped = callPackage ../by-name/mp/mplab-x { };
+  mplab-x-unwrapped = callPackage ../by-name/mp/mplabx/package.nix { };
 
   mplayer = callPackage ../applications/video/mplayer ({
     libdvdnav = libdvdnav_4_2_1;
