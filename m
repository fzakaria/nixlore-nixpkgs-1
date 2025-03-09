From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] samsung-unified-linux-driver_1_00_39: init at 1.00.39
Date: Sun, 09 Mar 2025 18:01:21 +0000
Message-ID: <388490.patch.c4e43de15a04@nixpkgs.nixlore.dev>
In-Reply-To: <388490@nixpkgs.nixlore.dev>
References: <388490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388490/commits/c4e43de15a04e7c6589cc7367d4daeb0b5a8bf9b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/samsung/1.00.37.nix | 108 -----------------
 pkgs/misc/cups/drivers/samsung/1.00.39.nix | 128 +++++++++++++++++++++
 pkgs/top-level/aliases.nix                 |   2 +
 pkgs/top-level/all-packages.nix            |   3 +-
 4 files changed, 132 insertions(+), 109 deletions(-)
 delete mode 100644 pkgs/misc/cups/drivers/samsung/1.00.37.nix
 create mode 100644 pkgs/misc/cups/drivers/samsung/1.00.39.nix

diff --git a/pkgs/misc/cups/drivers/samsung/1.00.37.nix b/pkgs/misc/cups/drivers/samsung/1.00.37.nix
deleted file mode 100644
index 4d0bb0e96a24..000000000000
--- a/pkgs/misc/cups/drivers/samsung/1.00.37.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cups,
-  libusb-compat-0_1,
-  libxml2,
-}:
-
-let
-
-  arch = if stdenv.hostPlatform.system == "x86_64-linux" then "x86_64" else "i386";
-
-in
-stdenv.mkDerivation rec {
-  pname = "samsung-unified-linux-driver";
-  version = "1.00.37";
-
-  src = fetchurl {
-    sha256 = "0r66l9zp0p1qgakh4j08hynwsr4lsgq5yrpxyr0x4ldvl0z2b1bb";
-    url = "http://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-${version}.tar.gz";
-  };
-
-  buildInputs = [
-    cups
-    libusb-compat-0_1
-    libxml2
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -R ${arch}/{gettext,pstosecps,rastertospl,smfpnetdiscovery,usbresetter} $out/bin
-
-    mkdir -p $out/etc/sane.d/dll.d/
-    install -m644 noarch/etc/smfp.conf $out/etc/sane.d
-    echo smfp >> $out/etc/sane.d/dll.d/smfp-scanner.conf
-
-    mkdir -p $out/lib
-    install -m755 ${arch}/libscmssc.so* $out/lib
-
-    mkdir -p $out/lib/cups/backend
-    ln -s $out/bin/smfpnetdiscovery $out/lib/cups/backend
-
-    mkdir -p $out/lib/cups/filter
-    ln -s $out/bin/{pstosecps,rastertospl} $out/lib/cups/filter
-    ln -s $ghostscript/bin/gs $out/lib/cups/filter
-
-    mkdir -p $out/lib/sane
-    install -m755 ${arch}/libsane-smfp.so* $out/lib/sane
-    ln -s libsane-smfp.so.1.0.1 $out/lib/sane/libsane-smfp.so.1
-    ln -s libsane-smfp.so.1     $out/lib/sane/libsane-smfp.so
-
-    mkdir -p $out/lib/udev/rules.d
-    (
-      OEM_FILE=noarch/oem.conf
-      INSTALL_LOG_FILE=/dev/null
-      . noarch/scripting_utils
-      . noarch/package_utils
-      . noarch/scanner-script.pkg
-      fill_full_template noarch/etc/smfp.rules.in $out/lib/udev/rules.d/60_smfp_samsung.rules
-      chmod -x $out/lib/udev/rules.d/60_smfp_samsung.rules
-    )
-
-    mkdir -p $out/share
-    cp -R noarch/share/* $out/share
-    gzip -9 $out/share/ppd/*.ppd
-    rm -r $out/share/locale/*/*/install.mo
-
-    mkdir -p $out/share/cups
-    cd $out/share/cups
-    ln -s ../ppd .
-    ln -s ppd model
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    for bin in "$out/bin/"*; do
-      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$bin"
-      patchelf --set-rpath "$out/lib:${lib.getLib cups}/lib" "$bin"
-    done
-
-    patchelf --set-rpath "$out/lib:${lib.getLib cups}/lib" "$out/lib/libscmssc.so"
-    patchelf --set-rpath "$out/lib:${libxml2.out}/lib:${libusb-compat-0_1.out}/lib" "$out/lib/sane/libsane-smfp.so.1.0.1"
-
-    ln -s ${lib.getLib stdenv.cc.cc}/lib/libstdc++.so.6 $out/lib/
-  '';
-
-  # all binaries are already stripped
-  dontStrip = true;
-
-  # we did this in prefixup already
-  dontPatchELF = true;
-
-  meta = with lib; {
-    description = "Unified Linux Driver for Samsung printers and scanners";
-    homepage = "http://www.bchemnet.com/suldr";
-    downloadPage = "http://www.bchemnet.com/suldr/driver/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-
-    # Tested on linux-x86_64. Might work on linux-i386.
-    # Probably won't work on anything else.
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/misc/cups/drivers/samsung/1.00.39.nix b/pkgs/misc/cups/drivers/samsung/1.00.39.nix
new file mode 100644
index 000000000000..27c10e64638c
--- /dev/null
+++ b/pkgs/misc/cups/drivers/samsung/1.00.39.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cups,
+  libusb-compat-0_1,
+  libxml2,
+  perl,
+}:
+
+let
+
+  arch = if stdenv.hostPlatform.system == "x86_64-linux" then "x86_64" else "i386";
+
+in
+stdenv.mkDerivation rec {
+  pname = "samsung-unified-linux-driver";
+  version = "1.00.39";
+
+  src = fetchurl {
+    url = "http://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-${version}.tar.gz";
+    hash = "sha256-DDghO4RmRFAFJr8oHKqm42xAuPIkHKwvA5jJfDgUVA4=";
+  };
+
+  nativeBuildInputs = [ perl ];
+
+  buildInputs = [
+    cups
+    libusb-compat-0_1
+    libxml2
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -R ${arch}/{gettext,pstosecps,rastertospl,smfpnetdiscovery,usbresetter} $out/bin
+
+    mkdir -p $out/etc/sane.d/dll.d/
+    install -m644 noarch/etc/smfp.conf $out/etc/sane.d
+    echo smfp >> $out/etc/sane.d/dll.d/smfp-scanner.conf
+
+    mkdir -p $out/etc/smfp-common/scanner/share/
+    install -m644 noarch/libsane-smfp.cfg $out/etc/smfp-common/scanner/share/
+    install -m644 noarch/pagesize.xml $out/etc/smfp-common/scanner/share/
+
+    mkdir -p $out/etc/samsung/scanner/share/
+    install -m644 noarch/oem.conf $out/etc/samsung/scanner/share/
+
+    mkdir -p $out/lib
+    install -m755 ${arch}/libscmssc.so* $out/lib
+
+    mkdir -p $out/lib/cups/backend
+    ln -s $out/bin/smfpnetdiscovery $out/lib/cups/backend
+
+    mkdir -p $out/lib/cups/filter
+    ln -s $out/bin/{pstosecps,rastertospl} $out/lib/cups/filter
+    ln -s $ghostscript/bin/gs $out/lib/cups/filter
+
+    mkdir -p $out/lib/sane
+    install -m755 ${arch}/libsane-smfp.so* $out/lib/sane
+    ln -s libsane-smfp.so.1.0.1 $out/lib/sane/libsane-smfp.so.1
+    ln -s libsane-smfp.so.1     $out/lib/sane/libsane-smfp.so
+
+    perl -pi -e \
+      's|/opt/smfp-common/scanner/.usedby/|/tmp/\0\0fp-common/scanner/.usedby/|g' \
+       $out/lib/sane/libsane-smfp.so.1.0.1
+    perl -pi -e 's|/opt|/etc|g' \
+       $out/lib/sane/libsane-smfp.so.1.0.1 \
+       $out/bin/rastertospl \
+       noarch/package_utils \
+       noarch/pre_install.sh
+
+    mkdir -p $out/lib/udev/rules.d
+    (
+      OEM_FILE=noarch/oem.conf
+      INSTALL_LOG_FILE=/dev/null
+      . noarch/scripting_utils
+      . noarch/package_utils
+      . noarch/scanner-script.pkg
+      fill_full_template noarch/etc/smfp.rules.in $out/lib/udev/rules.d/60_smfp_samsung.rules
+      chmod -x $out/lib/udev/rules.d/60_smfp_samsung.rules
+    )
+
+    mkdir -p $out/share
+    cp -R noarch/share/* $out/share
+    gzip -9 $out/share/ppd/*.ppd
+    rm -r $out/share/locale/*/*/install.mo
+
+    mkdir -p $out/share/cups
+    cd $out/share/cups
+    ln -s ../ppd .
+    ln -s ppd model
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    for bin in "$out/bin/"*; do
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$bin"
+      patchelf --set-rpath "$out/lib:${lib.getLib cups}/lib" "$bin"
+    done
+
+    patchelf --set-rpath "$out/lib:${lib.getLib cups}/lib" "$out/lib/libscmssc.so"
+    patchelf --set-rpath "$out/lib:${libxml2.out}/lib:${libusb-compat-0_1.out}/lib" "$out/lib/sane/libsane-smfp.so.1.0.1"
+
+    ln -s ${lib.getLib stdenv.cc.cc}/lib/libstdc++.so.6 $out/lib/
+  '';
+
+  # all binaries are already stripped
+  dontStrip = true;
+
+  # we did this in prefixup already
+  dontPatchELF = true;
+
+  meta = {
+    description = "Unified Linux Driver for Samsung printers and scanners";
+    homepage = "http://www.bchemnet.com/suldr";
+    downloadPage = "http://www.bchemnet.com/suldr/driver/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+
+    # Tested on linux-x86_64. Might work on linux-i386.
+    # Probably won't work on anything else.
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 07c6c8fe5a02..faed877d93d9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1337,6 +1337,8 @@ mapAliases {
 
   SDL_classic = SDL1; # Added 2024-09-03
   s2n = throw "'s2n' has been renamed to/replaced by 's2n-tls'"; # Converted to throw 2024-10-17
+  samsung-unified-linux-driver_1_00_36 = samsung-unified-linux-driver_1; # Added 2025-03-09
+  samsung-unified-linux-driver_1_00_37 = samsung-unified-linux-driver_1; # Added 2025-03-09
   sandboxfs = throw "'sandboxfs' has been removed due to being unmaintained, consider using linux namespaces for sandboxing instead"; # Added 2024-06-06
   sane-backends-git = throw "'sane-backends-git' has been renamed to/replaced by 'sane-backends'"; # Converted to throw 2024-10-17
   scantailor = scantailor-advanced; # Added 2022-05-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94c4bb31d57c..3e458f3ef256 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17793,8 +17793,9 @@ with pkgs;
   mfcl3770cdwlpr = (callPackage ../misc/cups/drivers/brother/mfcl3770cdw { }).driver;
   mfcl3770cdwcupswrapper = (callPackage ../misc/cups/drivers/brother/mfcl3770cdw { }).cupswrapper;
 
-  samsung-unified-linux-driver_1_00_37 = callPackage ../misc/cups/drivers/samsung/1.00.37.nix { };
+  samsung-unified-linux-driver_1_00_39 = callPackage ../misc/cups/drivers/samsung/1.00.39.nix { };
   samsung-unified-linux-driver_4_01_17 = callPackage ../misc/cups/drivers/samsung/4.01.17.nix { };
+  samsung-unified-linux-driver_1 = res.samsung-unified-linux-driver_1_00_39;
   samsung-unified-linux-driver = res.samsung-unified-linux-driver_4_01_17;
 
   sane-backends = callPackage ../applications/graphics/sane/backends (config.sane or {});
