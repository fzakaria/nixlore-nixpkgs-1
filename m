From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bluez: nixfmt-rfc-style
Date: Tue, 24 Sep 2024 01:07:59 +0000
Message-ID: <344094.patch.99396a1dc56c@nixpkgs.nixlore.dev>
In-Reply-To: <344094@nixpkgs.nixlore.dev>
References: <344094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344094/commits/99396a1dc56cfdc7796fd3879505449b380ba447
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 228 +++++++++++++++++-------------
 1 file changed, 130 insertions(+), 98 deletions(-)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index bd9a612416da..9a2444237019 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -1,25 +1,29 @@
-{ lib
-, stdenv
-, alsa-lib
-, dbus
-, docutils
-, ell
-, enableExperimental ? false
-, fetchpatch
-, fetchurl
-, glib
-, json_c
-, libical
-, pkg-config
-, python3Packages
-, readline
-, systemdMinimal
-, udev
-# Test gobject-introspection instead of pygobject because the latter
-# causes an infinite recursion.
-, gobject-introspection
-, buildPackages
-, installTests ? lib.meta.availableOn stdenv.hostPlatform gobject-introspection && stdenv.hostPlatform.emulatorAvailable buildPackages
+{
+  lib,
+  alsa-lib,
+  buildPackages,
+  dbus,
+  docutils,
+  ell,
+  enableExperimental ? false,
+  fetchpatch,
+  fetchurl,
+  glib,
+  # Test gobject-introspection instead of pygobject because the latter
+  # causes an infinite recursion.
+  gobject-introspection,
+  json_c,
+  libical,
+  pkg-config,
+  python3Packages,
+  readline,
+  stdenv,
+  systemdMinimal,
+  udev,
+  # Boolean flags
+  installTests ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,21 +35,24 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-gw/tGRXF03W43g9eb0X83qDcxf9f+z0x227Q8A1zxeM=";
   };
 
-  patches = [
-    # Upstream fix is wrong:
-    # https://github.com/bluez/bluez/issues/843#issuecomment-2352696535
-    (fetchurl {
-      name = "basename.patch";
-      url = "https://github.com/void-linux/void-packages/raw/187b45d47d93b6857a95cae10c2132d76e4955fc/srcpkgs/bluez/patches/basename.patch";
-      hash = "sha256-Jb4u7rxIShDp1yUgaQVDJo2HJfZBzRoVlcDEWxooFgk=";
-    })
-  ] ++ lib.optional (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64)
-    # Disable one failing test with musl libc, also seen by alpine
-    # https://github.com/bluez/bluez/issues/726
-    (fetchurl {
-      url = "https://git.alpinelinux.org/aports/plain/main/bluez/disable_aics_unit_testcases.patch?id=8e96f7faf01a45f0ad8449c1cd825db63a8dfd48";
-      hash = "sha256-1PJkipqBO3qxxOqRFQKfpWlne1kzTCgtnTFYI1cFQt4=";
-    });
+  patches =
+    [
+      # Upstream fix is wrong:
+      # https://github.com/bluez/bluez/issues/843#issuecomment-2352696535
+      (fetchurl {
+        name = "basename.patch";
+        url = "https://github.com/void-linux/void-packages/raw/187b45d47d93b6857a95cae10c2132d76e4955fc/srcpkgs/bluez/patches/basename.patch";
+        hash = "sha256-Jb4u7rxIShDp1yUgaQVDJo2HJfZBzRoVlcDEWxooFgk=";
+      })
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64) [
+      # Disable one failing test with musl libc, also seen by alpine
+      # https://github.com/bluez/bluez/issues/726
+      (fetchurl {
+        url = "https://git.alpinelinux.org/aports/plain/main/bluez/disable_aics_unit_testcases.patch?id=8e96f7faf01a45f0ad8449c1cd825db63a8dfd48";
+        hash = "sha256-1PJkipqBO3qxxOqRFQKfpWlne1kzTCgtnTFYI1cFQt4=";
+      })
+    ];
 
   buildInputs = [
     alsa-lib
@@ -66,24 +73,32 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.wrapPython
   ];
 
-  outputs = [ "out" "dev" ]
-    ++ lib.optional installTests "test";
+  outputs =
+    [
+      "out"
+      "dev"
+    ]
+    ++ lib.optionals installTests [
+      "test"
+    ];
 
-  postPatch = ''
-    substituteInPlace tools/hid2hci.rules \
-      --replace-fail /sbin/udevadm ${systemdMinimal}/bin/udevadm \
-      --replace-fail "hid2hci " "$out/lib/udev/hid2hci "
-  '' +
-  # Disable some tests:
-  # - test-mesh-crypto depends on the following kernel settings:
-  #   CONFIG_CRYPTO_[USER|USER_API|USER_API_AEAD|USER_API_HASH|AES|CCM|AEAD|CMAC]
-  ''
-    if [[ ! -f unit/test-mesh-crypto.c ]]; then
-      echo "unit/test-mesh-crypto.c no longer exists"
-      false
-    fi
-    echo 'int main() { return 77; }' > unit/test-mesh-crypto.c
-  '';
+  postPatch = lib.concatStringsSep "\n" [
+    ''
+      substituteInPlace tools/hid2hci.rules \
+        --replace-fail /sbin/udevadm ${systemdMinimal}/bin/udevadm \
+        --replace-fail "hid2hci " "$out/lib/udev/hid2hci "
+    ''
+    # Disable some tests:
+    # - test-mesh-crypto depends on the following kernel settings:
+    #   CONFIG_CRYPTO_[USER|USER_API|USER_API_AEAD|USER_API_HASH|AES|CCM|AEAD|CMAC]
+    ''
+      if [[ ! -f unit/test-mesh-crypto.c ]]; then
+        echo "unit/test-mesh-crypto.c no longer exists"
+        false
+      fi
+      echo 'int main() { return 77; }' > unit/test-mesh-crypto.c
+    ''
+  ];
 
   configureFlags = [
     "--localstatedir=/var"
@@ -122,49 +137,61 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = stdenv.hostPlatform.isx86_64;
 
-  postInstall = let
-    pythonPath = with python3Packages; [
-      dbus-python
-      pygobject3
-    ];
-  in
-  ''
-    # for bluez4 compatibility for NixOS
-    mkdir $out/sbin
-    ln -s ../libexec/bluetooth/bluetoothd $out/sbin/bluetoothd
-    ln -s ../libexec/bluetooth/obexd $out/sbin/obexd
-
-    # Add extra configuration
-    rm $out/etc/bluetooth/{main,input,network}.conf
-    ln -s /etc/bluetooth/main.conf $out/etc/bluetooth/main.conf
-
-    # https://github.com/NixOS/nixpkgs/issues/204418
-    ln -s /etc/bluetooth/input.conf $out/etc/bluetooth/input.conf
-    ln -s /etc/bluetooth/network.conf $out/etc/bluetooth/network.conf
-
-    # Add missing tools, ref https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/bluez
-    for files in $(find tools/ -type f -perm -755); do
-      filename=$(basename $files)
-      install -Dm755 tools/$filename $out/bin/$filename
-    done
-    install -Dm755 attrib/gatttool $out/bin/gatttool
-  '' + lib.optionalString installTests ''
-    mkdir -p $test/{bin,test}
-    cp -a test $test
-    pushd $test/test
-    for t in \
-            list-devices \
-            monitor-bluetooth \
-            simple-agent \
-            test-adapter \
-            test-device \
-            test-thermometer \
-            ; do
-      ln -s ../test/$t $test/bin/bluez-$t
-    done
-    popd
-    wrapPythonProgramsIn $test/test "$test/test ${toString pythonPath}"
-  '';
+  postInstall =
+    let
+      pythonPath = with python3Packages; [
+        dbus-python
+        pygobject3
+      ];
+    in
+    lib.concatStringsSep "\n" (
+      [
+        # for bluez4 compatibility for NixOS
+        ''
+          mkdir $out/sbin
+          ln -s ../libexec/bluetooth/bluetoothd $out/sbin/bluetoothd
+          ln -s ../libexec/bluetooth/obexd $out/sbin/obexd
+        ''
+        # Add extra configuration
+        ''
+          rm $out/etc/bluetooth/{main,input,network}.conf
+          ln -s /etc/bluetooth/main.conf $out/etc/bluetooth/main.conf
+        ''
+        # https://github.com/NixOS/nixpkgs/issues/204418
+        ''
+          ln -s /etc/bluetooth/input.conf $out/etc/bluetooth/input.conf
+          ln -s /etc/bluetooth/network.conf $out/etc/bluetooth/network.conf
+        ''
+        # Add missing tools
+        # ref: https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/bluez
+        ''
+          for files in $(find tools/ -type f -perm -755); do
+            filename=$(basename $files)
+            install -Dm755 tools/$filename $out/bin/$filename
+          done
+          install -Dm755 attrib/gatttool $out/bin/gatttool
+        ''
+      ]
+      ++ lib.optionals installTests [
+        ''
+          mkdir -p $test/{bin,test}
+          cp -a test $test
+          pushd $test/test
+          for t in \
+                  list-devices \
+                  monitor-bluetooth \
+                  simple-agent \
+                  test-adapter \
+                  test-device \
+                  test-thermometer \
+                  ; do
+            ln -s ../test/$t $test/bin/bluez-$t
+          done
+          popd
+          wrapPythonProgramsIn $test/test "$test/test ${toString pythonPath}"
+        ''
+      ]
+    );
 
   enableParallelBuilding = true;
 
@@ -172,7 +199,12 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.bluez.org/";
     description = "Official Linux Bluetooth protocol stack";
     changelog = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/tree/ChangeLog?h=${finalAttrs.version}";
-    license = with lib.licenses; [ bsd2 gpl2Plus lgpl21Plus mit ];
+    license = with lib.licenses; [
+      bsd2
+      gpl2Plus
+      lgpl21Plus
+      mit
+    ];
     mainProgram = "btinfo";
     maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.linux;
