From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inav-configurator: 5.1.0 -> 7.1.1, 6.1.0, added versioning
Date: Sat, 11 May 2024 10:27:41 +0000
Message-ID: <310815.patch.28f0c36ae716@nixpkgs.nixlore.dev>
In-Reply-To: <310815@nixpkgs.nixlore.dev>
References: <310815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310815/commits/28f0c36ae716a120de663006bdebdd7308f2ad8a
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../robotics/inav-configurator/default.nix    | 60 +++++++++++--------
 pkgs/top-level/all-packages.nix               | 14 ++++-
 2 files changed, 48 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/science/robotics/inav-configurator/default.nix b/pkgs/applications/science/robotics/inav-configurator/default.nix
index 364f5185d00a..23d91c3f719d 100644
--- a/pkgs/applications/science/robotics/inav-configurator/default.nix
+++ b/pkgs/applications/science/robotics/inav-configurator/default.nix
@@ -1,34 +1,44 @@
-{ lib, stdenv, fetchurl, makeDesktopItem, copyDesktopItems, nwjs, wrapGAppsHook3, gsettings-desktop-schemas, gtk3 }:
+{ lib, stdenv, fetchurl, makeDesktopItem, copyDesktopItems, nwjs, wrapGAppsHook3, gsettings-desktop-schemas, version, hash, packed ? false }:
 
+let
+  shortVersion = lib.versions.major version;
+  bin_name = "inav-configurator";
+in
 stdenv.mkDerivation rec {
-  pname = "inav-configurator";
-  version = "5.1.0";
+  pname = "${bin_name}-" + shortVersion;
+  inherit version;
 
   src = fetchurl {
     url = "https://github.com/iNavFlight/inav-configurator/releases/download/${version}/INAV-Configurator_linux64_${version}.tar.gz";
-    sha256 = "sha256-ZvZxQICa5fnJBTx0aW/hqQCuhQW9MkcVa2sOjPYaPXM=";
+    inherit hash;
   };
 
-  icon = fetchurl {
-    url = "https://raw.githubusercontent.com/iNavFlight/inav-configurator/bf3fc89e6df51ecb83a386cd000eebf16859879e/images/inav_icon_128.png";
-    sha256 = "1i844dzzc5s5cr4vfpi6k2kdn8jiqq2n6c0fjqvsp4wdidwjahzw";
-  };
+  postUnpack = ''
+    find -name "lib*.so" -delete
+    find -name "lib*.so.*" -delete
+  '';
 
   nativeBuildInputs = [ copyDesktopItems wrapGAppsHook3 ];
 
-  buildInputs = [ gsettings-desktop-schemas gtk3 ];
+  buildInputs = [ gsettings-desktop-schemas ];
 
-  installPhase = ''
+  installPhase = let
+    icon = fetchurl {
+      url = "https://raw.githubusercontent.com/iNavFlight/inav-configurator/bf3fc89e6df51ecb83a386cd000eebf16859879e/images/inav_icon_128.png";
+      hash = "sha256-/EMleYuNk6s3lg4wYwXGUSLbppgmXrdJZkUX9n8jBMU=";
+    };
+  in ''
     runHook preInstall
 
     mkdir -p $out/bin \
              $out/opt/${pname}
 
-    cp -r inav-configurator $out/opt/inav-configurator/
-    install -m 444 -D $icon $out/share/icons/hicolor/128x128/apps/${pname}.png
+    cp -r * $out/opt/${pname}/
+    install -m 444 -D ${icon} $out/share/icons/hicolor/128x128/apps/${pname}.png
 
-    chmod +x $out/opt/inav-configurator/inav-configurator
-    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} --add-flags $out/opt/inav-configurator/inav-configurator
+    chmod +x $out/opt/${pname}/inav-configurator
+    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} \
+                --add-flags $out/opt/${pname}${if packed then "/${bin_name}" else ""}
 
     runHook postInstall
   '';
@@ -37,23 +47,23 @@ stdenv.mkDerivation rec {
     name = pname;
     exec = pname;
     icon = pname;
-    comment = "iNavFlight configuration tool";
-    desktopName = "iNav Configurator";
+    comment = "INAV configuration tool " + version;
+    desktopName = "INAV Configurator " + version;
     genericName = "Flight controller configuration tool";
   };
 
-  meta = with lib; {
-    description = "INav flight control system configuration tool";
-    mainProgram = "inav-configurator";
+  meta = {
+    description = "The INAV flight control system configuration tool";
+    mainProgram = pname;
     longDescription = ''
-      A crossplatform configuration tool for the iNav flight control system.
-      Various types of aircraft are supported by the tool and by iNav, e.g.
+      A crossplatform configuration tool for the INAV flight control system.
+      Various types of aircraft are supported by the tool and by INAV, e.g.
       quadcopters, hexacopters, octocopters and fixed-wing aircraft.
     '';
     homepage = "https://github.com/iNavFlight/inav/wiki";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ tilcreator wucke13 ];
-    platforms = platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tilcreator wucke13 ilya-epifanov ];
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c505e186ee67..0a2c71d48fa6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38983,7 +38983,19 @@ with pkgs;
 
   emuflight-configurator = callPackage ../applications/science/robotics/emuflight-configurator { };
 
-  inav-configurator = callPackage ../applications/science/robotics/inav-configurator { };
+  inav-configurator7 = callPackage ../applications/science/robotics/inav-configurator {
+    version = "7.1.1";
+    hash = "sha256-lKQ/qkePKlAIrqQ4CNvTb4ccNh36p3tZr118W23ueLo=";
+  };
+  inav-configurator6 = callPackage ../applications/science/robotics/inav-configurator {
+    version = "6.1.0";
+    hash = "sha256-HIicfkPM824+T+zNWK9l6VDZd9Yt/1fVTQjYqfqoUSs=";
+  };
+  inav-configurator5 = callPackage ../applications/science/robotics/inav-configurator {
+    version = "5.1.0";
+    hash = "sha256-ZvZxQICa5fnJBTx0aW/hqQCuhQW9MkcVa2sOjPYaPXM=";
+    packed = true;
+  };
 
   mission-planner = callPackage ../applications/science/robotics/mission-planner { };
 
