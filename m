From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] betaflight-configurator: fixed app initialization, added versioning
Date: Sat, 11 May 2024 10:23:39 +0000
Message-ID: <310811.patch.08e02394e409@nixpkgs.nixlore.dev>
In-Reply-To: <310811@nixpkgs.nixlore.dev>
References: <310811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310811/commits/08e02394e40960940043aed0032431f5d8431e2d
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/betaflight-configurator/package.nix    | 48 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  5 ++
 2 files changed, 30 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/be/betaflight-configurator/package.nix b/pkgs/by-name/be/betaflight-configurator/package.nix
index a6cfb99d492b..4ffff735d63a 100644
--- a/pkgs/by-name/be/betaflight-configurator/package.nix
+++ b/pkgs/by-name/be/betaflight-configurator/package.nix
@@ -1,30 +1,25 @@
-{lib, stdenv, fetchurl, unzip, makeDesktopItem, nwjs, wrapGAppsHook3, gsettings-desktop-schemas, gtk3 }:
+{lib, stdenv, fetchurl, unzip, makeDesktopItem, copyDesktopItems, nwjs084, wrapGAppsHook3, gsettings-desktop-schemas, gtk3, version, sha256 }:
 
 let
-  pname = "betaflight-configurator";
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = pname;
-    icon = pname;
-    comment = "Betaflight configuration tool";
-    desktopName = "Betaflight Configurator";
-    genericName = "Flight controller configuration tool";
-  };
+  shortVersion = lib.versions.majorMinor version;
+  pname = "betaflight-configurator-" + shortVersion;
 in
 stdenv.mkDerivation rec {
   inherit pname;
-  version = "10.10.0";
+  inherit version;
+
   src = fetchurl {
-    url = "https://github.com/betaflight/${pname}/releases/download/${version}/${pname}_${version}_linux64-portable.zip";
-    sha256 = "sha256-UB5Vr5wyCUZbOaQNckJQ1tAXwh8VSLNI1IgTiJzxV08=";
+    url = "https://github.com/betaflight/betaflight-configurator/releases/download/${version}/betaflight-configurator_${version}_linux64-portable.zip";
+    inherit sha256;
   };
 
   # remove large unneeded files
   postUnpack = ''
     find -name "lib*.so" -delete
+    find -name "lib*.so.*" -delete
   '';
 
-  nativeBuildInputs = [ wrapGAppsHook3 unzip ];
+  nativeBuildInputs = [ copyDesktopItems wrapGAppsHook3 unzip ];
 
   buildInputs = [ gsettings-desktop-schemas gtk3 ];
 
@@ -35,24 +30,31 @@ stdenv.mkDerivation rec {
 
     cp -r . $out/opt/${pname}/
     install -m 444 -D icon/bf_icon_128.png $out/share/icons/hicolor/128x128/apps/${pname}.png
-    cp -r ${desktopItem}/share/applications $out/share/
 
-    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} --add-flags $out/opt/${pname}
+    makeWrapper ${nwjs084}/bin/nw $out/bin/${pname} --add-flags $out/opt/${pname}
     runHook postInstall
   '';
 
-  meta = with lib; {
-    description = "Betaflight flight control system configuration tool";
-    mainProgram = "betaflight-configurator";
+  desktopItems = makeDesktopItem {
+    name = pname;
+    exec = pname;
+    icon = pname;
+    comment = "Betaflight configuration tool " + version;
+    desktopName = "Betaflight Configurator " + version;
+    genericName = "Flight controller configuration tool";
+  };
+  meta = {
+    description = "The Betaflight flight control system configuration tool";
+    mainProgram = pname;
     longDescription = ''
       A crossplatform configuration tool for the Betaflight flight control system.
       Various types of aircraft are supported by the tool and by Betaflight, e.g.
       quadcopters, hexacopters, octocopters and fixed-wing aircraft.
     '';
     homepage    = "https://github.com/betaflight/betaflight/wiki";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license     = licenses.gpl3;
-    maintainers = with maintainers; [ wucke13 ];
-    platforms   = platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license     = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ wucke13 ilya-epifanov ];
+    platforms   = lib.platforms.linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f45b720e1db..0e672dcce179 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18299,6 +18299,11 @@ with pkgs;
 
   apmplanner2 = libsForQt5.callPackage ../applications/science/robotics/apmplanner2 { };
 
+  betaflight-configurator = callPackage ../by-name/be/betaflight-configurator/package.nix {
+    version = "10.10.0";
+    sha256 = "sha256-UB5Vr5wyCUZbOaQNckJQ1tAXwh8VSLNI1IgTiJzxV08";
+  };
+
   ### MISC
 
   android-file-transfer = libsForQt5.callPackage ../tools/filesystems/android-file-transfer { };
