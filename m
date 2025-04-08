From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] segger-jlink: refactor build attributes in preparation for adding Darwin
Date: Tue, 08 Apr 2025 20:42:24 +0000
Message-ID: <397211.patch.829674115b10@nixpkgs.nixlore.dev>
In-Reply-To: <397211@nixpkgs.nixlore.dev>
References: <397211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397211/commits/829674115b10f68c8c901f1a546ae1717255039d
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isolate linux-specific build attributes.
Provide a mechanism for specifying Darwin attributes.

No functional change.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/by-name/se/segger-jlink/package.nix | 230 ++++++++++++-----------
 1 file changed, 119 insertions(+), 111 deletions(-)

diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
index 7b650f71094c..7e46d1c430f0 100644
--- a/pkgs/by-name/se/segger-jlink/package.nix
+++ b/pkgs/by-name/se/segger-jlink/package.nix
@@ -55,117 +55,125 @@ let
 
   qt4-bundled = callPackage ./qt4-bundled.nix { inherit src version; };
 
-in
-stdenv.mkDerivation {
-  pname = "segger-jlink";
-  inherit src version;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ]
-  ++ lib.optionals (!headless) [
-    copyDesktopItems
-  ];
-
-  buildInputs = lib.optionals (!headless) [
-    qt4-bundled
-  ];
-
-  # Udev is loaded late at runtime
-  appendRunpaths = [
-    "${udev}/lib"
-  ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  desktopItems = lib.optionals (!headless) (
-    map
-      (
-        entry:
-        (makeDesktopItem {
-          name = entry;
-          exec = entry;
-          icon = "applications-utilities";
-          desktopName = entry;
-          genericName = "SEGGER ${entry}";
-          categories = [ "Development" ];
-          type = "Application";
-          terminal = false;
-          startupNotify = false;
-        })
-      )
-      [
-        "JFlash"
-        "JFlashLite"
-        "JFlashSPI"
-        "JLinkConfig"
-        "JLinkGDBServer"
-        "JLinkLicenseManager"
-        "JLinkRTTViewer"
-        "JLinkRegistration"
-        "JLinkRemoteServer"
-        "JLinkSWOViewer"
-        "JLinkUSBWebServer"
-        "JMem"
-      ]
-  );
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/opt/SEGGER/JLink
-
-    ${lib.optionalString (!headless) ''
-      # Install binaries and runtime files into /opt/SEGGER/JLink
-      mv J* ETC GDBServer Firmwares $out/opt/SEGGER/JLink
-
-      # Link executables into /bin/
-      mkdir -p $out/bin
-      for binr in $out/opt/SEGGER/JLink/*Exe; do
-        binrlink=''${binr#"$out/opt/SEGGER/JLink/"}
-        ln -s $binr $out/bin/$binrlink
-        # Create additional symlinks without "Exe" suffix
-        binrlink=''${binrlink/%Exe}
-        ln -s $binr $out/bin/$binrlink
-      done
+  buildAttrsLinux = {
+    nativeBuildInputs = [
+      autoPatchelfHook
+    ]
+    ++ lib.optionals (!headless) [
+      copyDesktopItems
+    ];
 
-      # Copy special alias symlinks
-      for slink in $(find $out/opt/SEGGER/JLink/. -type l); do
-        cp -P -n $slink $out/bin || true
-        rm $slink
-      done
-    ''}
-
-    # Install libraries
-    install -Dm444 libjlinkarm.so* -t $out/lib
-    for libr in $out/lib/libjlinkarm.*; do
-      ln -s $libr $out/opt/SEGGER/JLink
-    done
-
-    # Install docs and examples
-    mkdir -p $out/share
-    mv Doc $out/share/docs
-    mv Samples $out/share/examples
-
-    # Install udev rules
-    install -Dm444 99-jlink.rules -t $out/lib/udev/rules.d/
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update.py;
-
-  meta = with lib; {
-    description = "J-Link Software and Documentation pack";
-    homepage = "https://www.segger.com/downloads/jlink/#J-LinkSoftwareAndDocumentationPack";
-    changelog = "https://www.segger.com/downloads/jlink/ReleaseNotes_JLink.html";
-    license = licenses.unfree;
-    platforms = attrNames supported;
-    maintainers = with maintainers; [
-      FlorianFranzen
-      h7x4
-      stargate01
+    buildInputs = lib.optionals (!headless) [
+      qt4-bundled
     ];
+
+    # Udev is loaded late at runtime
+    appendRunpaths = [
+      "${udev}/lib"
+    ];
+
+    desktopItems = lib.optionals (!headless) (
+      map
+        (
+          entry:
+          (makeDesktopItem {
+            name = entry;
+            exec = entry;
+            icon = "applications-utilities";
+            desktopName = entry;
+            genericName = "SEGGER ${entry}";
+            categories = [ "Development" ];
+            type = "Application";
+            terminal = false;
+            startupNotify = false;
+          })
+        )
+        [
+          "JFlash"
+          "JFlashLite"
+          "JFlashSPI"
+          "JLinkConfig"
+          "JLinkGDBServer"
+          "JLinkLicenseManager"
+          "JLinkRTTViewer"
+          "JLinkRegistration"
+          "JLinkRemoteServer"
+          "JLinkSWOViewer"
+          "JLinkUSBWebServer"
+          "JMem"
+        ]
+    );
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/opt/SEGGER/JLink
+
+      ${lib.optionalString (!headless) ''
+        # Install binaries and runtime files into /opt/SEGGER/JLink
+        mv J* ETC GDBServer Firmwares $out/opt/SEGGER/JLink
+
+        # Link executables into /bin/
+        mkdir -p $out/bin
+        for binr in $out/opt/SEGGER/JLink/*Exe; do
+          binrlink=''${binr#"$out/opt/SEGGER/JLink/"}
+          ln -s $binr $out/bin/$binrlink
+          # Create additional symlinks without "Exe" suffix
+          binrlink=''${binrlink/%Exe}
+          ln -s $binr $out/bin/$binrlink
+        done
+
+        # Copy special alias symlinks
+        for slink in $(find $out/opt/SEGGER/JLink/. -type l); do
+          cp -P -n $slink $out/bin || true
+          rm $slink
+        done
+      ''}
+
+      # Install libraries
+      install -Dm444 libjlinkarm.so* -t $out/lib
+      for libr in $out/lib/libjlinkarm.*; do
+        ln -s $libr $out/opt/SEGGER/JLink
+      done
+
+      # Install docs and examples
+      mkdir -p $out/share
+      mv Doc $out/share/docs
+      mv Samples $out/share/examples
+
+      # Install udev rules
+      install -Dm444 99-jlink.rules -t $out/lib/udev/rules.d/
+
+      runHook postInstall
+    '';
   };
-}
+
+  buildAttrs = if stdenv.isLinux then buildAttrsLinux else throw "platform not supported";
+
+in
+stdenv.mkDerivation (
+  finalAttrs:
+  buildAttrs
+  // {
+    pname = "segger-jlink";
+    inherit src version;
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    passthru.updateScript = ./update.py;
+
+    meta = with lib; {
+      description = "J-Link Software and Documentation pack";
+      homepage = "https://www.segger.com/downloads/jlink/#J-LinkSoftwareAndDocumentationPack";
+      changelog = "https://www.segger.com/downloads/jlink/ReleaseNotes_JLink.html";
+      license = licenses.unfree;
+      platforms = attrNames supported;
+      maintainers = with maintainers; [
+        FlorianFranzen
+        h7x4
+        stargate01
+      ];
+    };
+  }
+)
