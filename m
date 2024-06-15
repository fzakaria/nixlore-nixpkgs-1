From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] inav-configurator: moved to pkgs/by-name
Date: Sat, 15 Jun 2024 13:24:53 +0000
Message-ID: <320056.patch.5240d1f2e362@nixpkgs.nixlore.dev>
In-Reply-To: <320056@nixpkgs.nixlore.dev>
References: <320056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320056/commits/5240d1f2e3620bba5ddff347c2cbda92203f8394
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../robotics/inav-configurator/default.nix    | 69 -------------------
 pkgs/by-name/in/inav-configurator/package.nix | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 70 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/applications/science/robotics/inav-configurator/default.nix
 create mode 100644 pkgs/by-name/in/inav-configurator/package.nix

diff --git a/pkgs/applications/science/robotics/inav-configurator/default.nix b/pkgs/applications/science/robotics/inav-configurator/default.nix
deleted file mode 100644
index 23d91c3f719d..000000000000
--- a/pkgs/applications/science/robotics/inav-configurator/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{ lib, stdenv, fetchurl, makeDesktopItem, copyDesktopItems, nwjs, wrapGAppsHook3, gsettings-desktop-schemas, version, hash, packed ? false }:
-
-let
-  shortVersion = lib.versions.major version;
-  bin_name = "inav-configurator";
-in
-stdenv.mkDerivation rec {
-  pname = "${bin_name}-" + shortVersion;
-  inherit version;
-
-  src = fetchurl {
-    url = "https://github.com/iNavFlight/inav-configurator/releases/download/${version}/INAV-Configurator_linux64_${version}.tar.gz";
-    inherit hash;
-  };
-
-  postUnpack = ''
-    find -name "lib*.so" -delete
-    find -name "lib*.so.*" -delete
-  '';
-
-  nativeBuildInputs = [ copyDesktopItems wrapGAppsHook3 ];
-
-  buildInputs = [ gsettings-desktop-schemas ];
-
-  installPhase = let
-    icon = fetchurl {
-      url = "https://raw.githubusercontent.com/iNavFlight/inav-configurator/bf3fc89e6df51ecb83a386cd000eebf16859879e/images/inav_icon_128.png";
-      hash = "sha256-/EMleYuNk6s3lg4wYwXGUSLbppgmXrdJZkUX9n8jBMU=";
-    };
-  in ''
-    runHook preInstall
-
-    mkdir -p $out/bin \
-             $out/opt/${pname}
-
-    cp -r * $out/opt/${pname}/
-    install -m 444 -D ${icon} $out/share/icons/hicolor/128x128/apps/${pname}.png
-
-    chmod +x $out/opt/${pname}/inav-configurator
-    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} \
-                --add-flags $out/opt/${pname}${if packed then "/${bin_name}" else ""}
-
-    runHook postInstall
-  '';
-
-  desktopItems = makeDesktopItem {
-    name = pname;
-    exec = pname;
-    icon = pname;
-    comment = "INAV configuration tool " + version;
-    desktopName = "INAV Configurator " + version;
-    genericName = "Flight controller configuration tool";
-  };
-
-  meta = {
-    description = "The INAV flight control system configuration tool";
-    mainProgram = pname;
-    longDescription = ''
-      A crossplatform configuration tool for the INAV flight control system.
-      Various types of aircraft are supported by the tool and by INAV, e.g.
-      quadcopters, hexacopters, octocopters and fixed-wing aircraft.
-    '';
-    homepage = "https://github.com/iNavFlight/inav/wiki";
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tilcreator wucke13 ilya-epifanov ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/in/inav-configurator/package.nix b/pkgs/by-name/in/inav-configurator/package.nix
new file mode 100644
index 000000000000..23d91c3f719d
--- /dev/null
+++ b/pkgs/by-name/in/inav-configurator/package.nix
@@ -0,0 +1,69 @@
+{ lib, stdenv, fetchurl, makeDesktopItem, copyDesktopItems, nwjs, wrapGAppsHook3, gsettings-desktop-schemas, version, hash, packed ? false }:
+
+let
+  shortVersion = lib.versions.major version;
+  bin_name = "inav-configurator";
+in
+stdenv.mkDerivation rec {
+  pname = "${bin_name}-" + shortVersion;
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/iNavFlight/inav-configurator/releases/download/${version}/INAV-Configurator_linux64_${version}.tar.gz";
+    inherit hash;
+  };
+
+  postUnpack = ''
+    find -name "lib*.so" -delete
+    find -name "lib*.so.*" -delete
+  '';
+
+  nativeBuildInputs = [ copyDesktopItems wrapGAppsHook3 ];
+
+  buildInputs = [ gsettings-desktop-schemas ];
+
+  installPhase = let
+    icon = fetchurl {
+      url = "https://raw.githubusercontent.com/iNavFlight/inav-configurator/bf3fc89e6df51ecb83a386cd000eebf16859879e/images/inav_icon_128.png";
+      hash = "sha256-/EMleYuNk6s3lg4wYwXGUSLbppgmXrdJZkUX9n8jBMU=";
+    };
+  in ''
+    runHook preInstall
+
+    mkdir -p $out/bin \
+             $out/opt/${pname}
+
+    cp -r * $out/opt/${pname}/
+    install -m 444 -D ${icon} $out/share/icons/hicolor/128x128/apps/${pname}.png
+
+    chmod +x $out/opt/${pname}/inav-configurator
+    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} \
+                --add-flags $out/opt/${pname}${if packed then "/${bin_name}" else ""}
+
+    runHook postInstall
+  '';
+
+  desktopItems = makeDesktopItem {
+    name = pname;
+    exec = pname;
+    icon = pname;
+    comment = "INAV configuration tool " + version;
+    desktopName = "INAV Configurator " + version;
+    genericName = "Flight controller configuration tool";
+  };
+
+  meta = {
+    description = "The INAV flight control system configuration tool";
+    mainProgram = pname;
+    longDescription = ''
+      A crossplatform configuration tool for the INAV flight control system.
+      Various types of aircraft are supported by the tool and by INAV, e.g.
+      quadcopters, hexacopters, octocopters and fixed-wing aircraft.
+    '';
+    homepage = "https://github.com/iNavFlight/inav/wiki";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tilcreator wucke13 ilya-epifanov ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86f6f471ce1d..cd8de9e91d8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17877,7 +17877,7 @@ with pkgs;
 
   apmplanner2 = libsForQt5.callPackage ../applications/science/robotics/apmplanner2 { };
 
-  inav-configurator = callPackage ../applications/science/robotics/inav-configurator {
+  inav-configurator = callPackage ../by-name/in/inav-configurator/package.nix {
     version = "5.1.0";
     hash = "sha256-ZvZxQICa5fnJBTx0aW/hqQCuhQW9MkcVa2sOjPYaPXM=";
     packed = true;
