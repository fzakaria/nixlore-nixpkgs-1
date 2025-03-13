From: "Ariel Ebersberger" <ariel@ebersberger.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] morgen: move package to pkgs/by-name
Date: Thu, 13 Mar 2025 18:33:19 +0000
Message-ID: <389592.patch.248d620e3640@nixpkgs.nixlore.dev>
In-Reply-To: <389592@nixpkgs.nixlore.dev>
References: <389592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389592/commits/248d620e3640fafc6d3d7a3cb7f28bc4cfabbac8
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/morgen/default.nix | 57 ---------------------
 pkgs/applications/office/morgen/update.sh   | 26 ----------
 pkgs/by-name/mo/morgen/package.nix          | 57 +++++++++++++++++++++
 pkgs/by-name/mo/morgen/update.sh            | 26 ++++++++++
 pkgs/top-level/all-packages.nix             |  4 --
 5 files changed, 83 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/office/morgen/default.nix
 delete mode 100755 pkgs/applications/office/morgen/update.sh
 create mode 100644 pkgs/by-name/mo/morgen/package.nix
 create mode 100755 pkgs/by-name/mo/morgen/update.sh

diff --git a/pkgs/applications/office/morgen/default.nix b/pkgs/applications/office/morgen/default.nix
deleted file mode 100644
index df939e531e47..000000000000
--- a/pkgs/applications/office/morgen/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ lib, stdenv, fetchurl, dpkg, autoPatchelfHook, makeWrapper, electron
-, asar, alsa-lib, gtk3, libxshmfence, libgbm, nss }:
-
-stdenv.mkDerivation rec {
-  pname = "morgen";
-  version = "3.6.6";
-
-  src = fetchurl {
-    name = "morgen-${version}.deb";
-    url = "https://dl.todesktop.com/210203cqcj00tw1/versions/${version}/linux/deb";
-    hash = "sha256-QisOXMj6uUMluPruUjtOEK93l+aZe7qsJUAZ589RzvU=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-    makeWrapper
-    asar
-  ];
-
-  buildInputs = [ alsa-lib gtk3 libxshmfence libgbm nss ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mv usr $out
-    mv opt $out
-
-    asar extract $out/opt/Morgen/resources/app.asar "$TMP/work"
-    # 1. Fixes path for todesktop-runtime-config.json
-    # 2. Fixes startup script
-    substituteInPlace $TMP/work/dist/main.js \
-      --replace "process.resourcesPath,\"todesktop-runtime-config.json" "\"$out/opt/Morgen/resources/todesktop-runtime-config.json" \
-      --replace "Exec=\".concat(process.execPath," "Exec=\".concat(\"$out/bin/morgen\","
-    asar pack --unpack='{*.node,*.ftz,rect-overlay}' "$TMP/work" $out/opt/Morgen/resources/app.asar
-
-    substituteInPlace $out/share/applications/morgen.desktop \
-      --replace '/opt/Morgen' $out/bin
-
-    makeWrapper ${electron}/bin/electron $out/bin/morgen \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer --enable-wayland-ime=true}} $out/opt/Morgen/resources/app.asar"
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    description = "All-in-one Calendars, Tasks and Scheduler";
-    homepage = "https://morgen.so/download";
-    mainProgram = "morgen";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    maintainers = with maintainers; [ justanotherariel ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/office/morgen/update.sh b/pkgs/applications/office/morgen/update.sh
deleted file mode 100755
index e12f86a04bbc..000000000000
--- a/pkgs/applications/office/morgen/update.sh
+++ /dev/null
@@ -1,26 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq common-updater-scripts
-
-set -euo pipefail
-
-# URL to check for the latest version
-latestUrl="https://dl.todesktop.com/210203cqcj00tw1/linux/deb/x64"
-
-# Fetch the latest version information
-latestInfo=$(curl -sI -X GET $latestUrl | grep -oP 'morgen-\K\d+(\.\d+)*(?=[^\d])')
-
-if [[ -z "$latestInfo" ]]; then
-    echo "Could not find the latest version number."
-    exit 1
-fi
-
-# Extract the version number
-latestVersion=$(echo "$latestInfo" | head -n 1)
-
-echo "Latest version of Morgen is $latestVersion"
-
-# Update the package definition
-update-source-version morgen "$latestVersion"
-
-# Fetch and update the hash
-nix-prefetch-url --unpack "https://dl.todesktop.com/210203cqcj00tw1/versions/${latestVersion}/linux/deb"
diff --git a/pkgs/by-name/mo/morgen/package.nix b/pkgs/by-name/mo/morgen/package.nix
new file mode 100644
index 000000000000..5c59d7a2ec64
--- /dev/null
+++ b/pkgs/by-name/mo/morgen/package.nix
@@ -0,0 +1,57 @@
+{ lib, stdenv, fetchurl, dpkg, autoPatchelfHook, makeWrapper, electron
+, asar, alsa-lib, gtk3, libxshmfence, libgbm, nss }:
+
+stdenv.mkDerivation rec {
+  pname = "morgen";
+  version = "3.6.6";
+
+  src = fetchurl {
+    name = "morgen-${version}.deb";
+    url = "https://dl.todesktop.com/210203cqcj00tw1/versions/${version}/linux/deb";
+    hash = "sha256-QisOXMj6uUMluPruUjtOEK93l+aZe7qsJUAZ589RzvU=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+    asar
+  ];
+
+  buildInputs = [ alsa-lib gtk3 libxshmfence libgbm nss ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mv usr $out
+    mv opt $out
+
+    asar extract $out/opt/Morgen/resources/app.asar "$TMP/work"
+    # 1. Fixes path for todesktop-runtime-config.json
+    # 2. Fixes startup script
+    substituteInPlace $TMP/work/dist/main.js \
+      --replace "process.resourcesPath,\"todesktop-runtime-config.json" "\"$out/opt/Morgen/resources/todesktop-runtime-config.json" \
+      --replace "Exec=\".concat(process.execPath," "Exec=\".concat(\"$out/bin/morgen\","
+    asar pack --unpack='{*.node,*.ftz,rect-overlay}' "$TMP/work" $out/opt/Morgen/resources/app.asar
+
+    substituteInPlace $out/share/applications/morgen.desktop \
+      --replace '/opt/Morgen' $out/bin
+
+    makeWrapper ${electron}/bin/electron $out/bin/morgen \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer --enable-wayland-ime=true}} $out/opt/Morgen/resources/app.asar"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "All-in-one Calendars, Tasks and Scheduler";
+    homepage = "https://morgen.so/";
+    mainProgram = "morgen";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ justanotherariel ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/mo/morgen/update.sh b/pkgs/by-name/mo/morgen/update.sh
new file mode 100755
index 000000000000..e12f86a04bbc
--- /dev/null
+++ b/pkgs/by-name/mo/morgen/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+# URL to check for the latest version
+latestUrl="https://dl.todesktop.com/210203cqcj00tw1/linux/deb/x64"
+
+# Fetch the latest version information
+latestInfo=$(curl -sI -X GET $latestUrl | grep -oP 'morgen-\K\d+(\.\d+)*(?=[^\d])')
+
+if [[ -z "$latestInfo" ]]; then
+    echo "Could not find the latest version number."
+    exit 1
+fi
+
+# Extract the version number
+latestVersion=$(echo "$latestInfo" | head -n 1)
+
+echo "Latest version of Morgen is $latestVersion"
+
+# Update the package definition
+update-source-version morgen "$latestVersion"
+
+# Fetch and update the hash
+nix-prefetch-url --unpack "https://dl.todesktop.com/210203cqcj00tw1/versions/${latestVersion}/linux/deb"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04b2f59bb27c..27271bd668b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4222,10 +4222,6 @@ with pkgs;
     docbook-xsl = docbook_xsl;
   };
 
-  morgen = callPackage ../applications/office/morgen {
-    electron = electron_32;
-  };
-
   metasploit = callPackage ../tools/security/metasploit { };
 
   mhost = callPackage ../applications/networking/mhost {
