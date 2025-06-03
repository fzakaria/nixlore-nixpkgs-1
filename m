From: "DreamingCodes" <me@dreaming.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] add expo-orbit
Date: Tue, 03 Jun 2025 17:10:22 +0000
Message-ID: <413657.patch.4ce15f6817ad@nixpkgs.nixlore.dev>
In-Reply-To: <413657@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657/commits/4ce15f6817adc876959f396c97b93a2bce249013
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expo-orbit/package.nix | 115 +++++++++++++++++++++++++
 pkgs/by-name/ex/expo-orbit/update.sh   |  34 ++++++++
 2 files changed, 149 insertions(+)
 create mode 100644 pkgs/by-name/ex/expo-orbit/package.nix
 create mode 100755 pkgs/by-name/ex/expo-orbit/update.sh

diff --git a/pkgs/by-name/ex/expo-orbit/package.nix b/pkgs/by-name/ex/expo-orbit/package.nix
new file mode 100644
index 000000000000..1b3aded2697f
--- /dev/null
+++ b/pkgs/by-name/ex/expo-orbit/package.nix
@@ -0,0 +1,115 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  dpkg,
+  alsa-lib,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  libdrm,
+  glib,
+  pango,
+  nspr,
+  nss,
+  gtk3,
+  libgbm,
+  xorg,
+  autoPatchelfHook,
+  systemd,
+  makeWrapper,
+  versionCheckHook,
+}: let
+  deps = [
+    alsa-lib
+    cairo
+    cups
+    dbus
+    expat
+    glib
+    gtk3
+    libdrm
+    libgbm
+    nspr
+    nss
+    pango
+    systemd
+    xorg.libX11
+    xorg.libXcomposite
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXrandr
+    xorg.libxcb
+  ];
+
+  version = "2.0.4";
+
+  selectSystem = attrs:
+    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  platform = selectSystem {
+    x86_64-linux = "amd64";
+  };
+
+  hash = selectSystem {
+    x86_64-linux = "sha256-ayT1ol7hocHSqtWAzksT95DYwjmk+95jcrtyt0PtN68=";
+  };
+in
+  stdenv.mkDerivation {
+    pname = "expo-orbit";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://github.com/expo/orbit/releases/download/expo-orbit-v${version}/expo-orbit_${version}_${platform}.deb";
+      inherit hash;
+    };
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+      dpkg
+      makeWrapper
+    ];
+
+    buildInputs = deps;
+
+    dontBuild = true;
+    dontConfigure = true;
+
+    runtimeDependencies = [
+      (lib.getLib systemd)
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/share $out/bin
+
+      mv usr/share/* $out/share
+      mv usr/lib/expo-orbit $out/share/
+
+      ln -s $out/share/expo-orbit/expo-orbit $out/bin/
+
+      wrapProgram $out/bin/expo-orbit \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland --enable-wayland-ime=true}}"
+
+      sed -i "s|Exec.*$|Exec=$out/bin/expo-orbit %U|" $out/share/applications/expo-orbit.desktop
+
+      runHook postInstall
+    '';
+
+    doInstallCheck = false;
+
+    passthru.updateScript = ./update.sh;
+
+    meta = {
+      homepage = "https://expo.dev/orbit";
+      description = "Accelerate your development workflow with one-click build launches and simulator management from your menu bar ";
+      changelog = "https://github.com/expo/orbit/releases/tag/expo-orbit-v${version}";
+      sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
+      license = lib.licenses.mit;
+      platforms = ["x86_64-linux"];
+      maintainers = [];
+    };
+  }
diff --git a/pkgs/by-name/ex/expo-orbit/update.sh b/pkgs/by-name/ex/expo-orbit/update.sh
new file mode 100755
index 000000000000..1f85e65f55bb
--- /dev/null
+++ b/pkgs/by-name/ex/expo-orbit/update.sh
@@ -0,0 +1,34 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused gawk jq nix-prefetch
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_DRV="$ROOT/package.nix"
+if [ ! -f "$NIX_DRV" ]; then
+  echo "ERROR: cannot find package.nix in $ROOT"
+  exit 1
+fi
+
+fetch_arch() {
+  VER="$1"; ARCH="$2"
+  URL="https://github.com/expo/orbit/releases/download/expo-orbit-v${VER}/expo-orbit_${VER}_${ARCH}.deb"
+  nix-prefetch "{ stdenv, fetchzip }:
+stdenv.mkDerivation rec {
+  pname = \"expo-orbit\"; version = \"${VER}\";
+  src = fetchurl { url = \"$URL\"; };
+}
+"
+}
+
+replace_sha() {
+  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
+}
+
+EXPO_VER=$(curl -s https://api.github.com/repos/expo/orbit/releases/latest | jq -r '.tag_name | ltrimstr("expo-orbit-v")')
+
+EXPO_LINUX_X64_SHA256=$(fetch_arch "$EXPO_VER" "amd64")
+
+sed -i "s/version = \".*\"/version = \"$EXPO_VER\"/" "$NIX_DRV"
+
+replace_sha "x86_64-linux" "$EXPO_LINUX_X64_SHA256"
