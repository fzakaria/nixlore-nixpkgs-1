From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] segger-jlink: drop
Date: Tue, 05 Nov 2024 18:08:46 +0000
Message-ID: <353880.patch.c084f36f0e43@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880/commits/c084f36f0e4350fcda700189b18eb60c578f4666
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a proprietary package that depends on the
vulnerability‐ridden Qt 4, and was removed along with Qt 4 in
2022. It was re‐added at the beginning of the year, but upstream
is unwilling to upgrade their Qt version and as it is proprietary
software we have no way to patch it on our end.

I think that it would be best not to ship this in 24.11. While it’s
clearly useful software, we made the deliberate decision to remove Qt 4
seven years after it reached end of life, and since this software is
seemingly doomed to eternal `knownVulnerabilities` I think that it does
not meet our standards for inclusion. This would be better maintained in
a third‐party repository, as suggested by the maintainer in
<https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1644329222>.

This reverts commit d5fd2638269a1e140f2c30d1f3535e755183ccfb.
---
 pkgs/by-name/se/segger-jlink/package.nix | 163 -----------------------
 pkgs/top-level/aliases.nix               |   2 +
 pkgs/top-level/all-packages.nix          |   2 -
 3 files changed, 2 insertions(+), 165 deletions(-)
 delete mode 100644 pkgs/by-name/se/segger-jlink/package.nix

diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
deleted file mode 100644
index a092097bce3b..000000000000
--- a/pkgs/by-name/se/segger-jlink/package.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, callPackage
-, autoPatchelfHook
-, udev
-, config
-, acceptLicense ? config.segger-jlink.acceptLicense or false
-, headless ? false
-, makeDesktopItem
-, copyDesktopItems
-}:
-
-let
-  source = import ./source.nix;
-  supported = removeAttrs source ["version"];
-
-  platform = supported.${stdenv.system} or (throw "unsupported platform ${stdenv.system}");
-
-  inherit (source) version;
-
-  url = "https://www.segger.com/downloads/jlink/JLink_Linux_V${version}_${platform.name}.tgz";
-
-  src =
-    assert !acceptLicense -> throw ''
-      Use of the "SEGGER JLink Software and Documentation pack" requires the
-      acceptance of the following licenses:
-
-        - SEGGER Downloads Terms of Use [1]
-        - SEGGER Software Licensing [2]
-
-      You can express acceptance by setting acceptLicense to true in your
-      configuration. Note that this is not a free license so it requires allowing
-      unfree licenses as well.
-
-      configuration.nix:
-        nixpkgs.config.allowUnfree = true;
-        nixpkgs.config.segger-jlink.acceptLicense = true;
-
-      config.nix:
-        allowUnfree = true;
-        segger-jlink.acceptLicense = true;
-
-      [1]: ${url}
-      [2]: https://www.segger.com/purchase/licensing/
-    '';
-      fetchurl {
-        inherit url;
-        inherit (platform) hash;
-        curlOpts = "--data accept_license_agreement=accepted";
-      };
-
-  qt4-bundled = callPackage ./qt4-bundled.nix { inherit src version; };
-
-in stdenv.mkDerivation {
-  pname = "segger-jlink";
-  inherit src version;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ] ++ lib.optionals (!headless) [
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
-    map (entry:
-      (makeDesktopItem {
-        name = entry;
-        exec = entry;
-        icon = "applications-utilities";
-        desktopName = entry;
-        genericName = "SEGGER ${entry}";
-        categories = [ "Development" ];
-        type = "Application";
-        terminal = false;
-        startupNotify = false;
-      })
-    ) [
-      "JFlash"
-      "JFlashLite"
-      "JFlashSPI"
-      "JLinkConfig"
-      "JLinkGDBServer"
-      "JLinkLicenseManager"
-      "JLinkRTTViewer"
-      "JLinkRegistration"
-      "JLinkRemoteServer"
-      "JLinkSWOViewer"
-      "JLinkUSBWebServer"
-      "JMem"
-    ]
-  );
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/opt
-
-    ${lib.optionalString (!headless) ''
-      # Install binaries and runtime files into /opt/
-      mv J* ETC GDBServer Firmwares $out/opt
-
-      # Link executables into /bin/
-      mkdir -p $out/bin
-      for binr in $out/opt/*Exe; do
-        binrlink=''${binr#"$out/opt/"}
-        ln -s $binr $out/bin/$binrlink
-        # Create additional symlinks without "Exe" suffix
-        binrlink=''${binrlink/%Exe}
-        ln -s $binr $out/bin/$binrlink
-      done
-
-      # Copy special alias symlinks
-      for slink in $(find $out/opt/. -type l); do
-        cp -P -n $slink $out/bin || true
-        rm $slink
-      done
-    ''}
-
-    # Install libraries
-    install -Dm444 libjlinkarm.so* -t $out/lib
-    for libr in $out/lib/libjlinkarm.*; do
-      ln -s $libr $out/opt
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
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8636f8f48883..a76f03a590d8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1083,6 +1083,8 @@ mapAliases {
   schildichat-desktop = schildichat-web;
   schildichat-desktop-wayland = schildichat-web;
   scitoken-cpp = scitokens-cpp; # Added 2024-02-12
+  segger-jlink = throw "segger-jlink has been removed as it requires Qt 4, which has been end‐of‐life since 2015"; # Added 2024-11-05
+  segger-jlink-headless = throw "segger-jlink-headless has been removed as it requires Qt 4, which has been end‐of‐life since 2015"; # Added 2024-11-05
   semeru-bin-16 = throw "Semeru 16 has been removed as it has reached its end of life"; # Added 2024-08-01
   semeru-jre-bin-16 = throw "Semeru 16 has been removed as it has reached its end of life"; # Added 2024-08-01
   session-desktop-appimage = session-desktop;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 169919e3fc3a..8f46fe1120f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11988,8 +11988,6 @@ with pkgs;
 
   seehecht = callPackage ../tools/text/seehecht { };
 
-  segger-jlink-headless = callPackage ../by-name/se/segger-jlink/package.nix { headless = true; };
-
   selectdefaultapplication = libsForQt5.callPackage ../applications/misc/selectdefaultapplication { };
 
   semantic-release = callPackage ../development/tools/semantic-release { };
