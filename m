From: "Gabe Dunn" <gabe@sent.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercury-browser-bin: init at 122.0.2
Date: Wed, 18 Oct 2023 10:54:16 +0000
Message-ID: <261805.patch.a05fbbf6394e@nixpkgs.nixlore.dev>
In-Reply-To: <261805@nixpkgs.nixlore.dev>
References: <261805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261805/commits/a05fbbf6394eb5473e1a17367d40fe62241e508d
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../me/mercury-browser-bin/package.nix        | 155 ++++++++++++++++++
 pkgs/by-name/me/mercury-browser-bin/update.sh |  41 +++++
 2 files changed, 196 insertions(+)
 create mode 100644 pkgs/by-name/me/mercury-browser-bin/package.nix
 create mode 100755 pkgs/by-name/me/mercury-browser-bin/update.sh

diff --git a/pkgs/by-name/me/mercury-browser-bin/package.nix b/pkgs/by-name/me/mercury-browser-bin/package.nix
new file mode 100644
index 000000000000..db8c58fe8cf0
--- /dev/null
+++ b/pkgs/by-name/me/mercury-browser-bin/package.nix
@@ -0,0 +1,155 @@
+{ lib
+, stdenv
+, fetchurl
+, autoPatchelfHook
+, dpkg
+, wrapGAppsHook
+, alsa-lib
+, browserpass
+, bukubrow
+, cairo
+, cups
+, dbus
+, dbus-glib
+, ffmpeg
+, fontconfig
+, freetype
+, fx-cast-bridge
+, glib
+, glibc
+, gnome-browser-connector
+, gtk3
+, harfbuzz
+, libcanberra
+, libdbusmenu
+, libdbusmenu-gtk3
+, libglvnd
+, libjack2
+, libkrb5
+, libnotify
+, libpulseaudio
+, libva
+, lyx
+, mesa
+, nspr
+, nss
+, opensc
+, pango
+, pciutils
+, pipewire
+, plasma5Packages
+, sndio
+, speechd
+, tridactyl-native
+, udev
+, uget-integrator
+, vulkan-loader
+, xdg-utils
+, xorg
+, simd ? "SSE3"
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mercury-browser-bin";
+  version = "122.0.2";
+
+  src = fetchurl {
+    url =
+    "https://github.com/Alex313031/Mercury/releases/download/v.${version}/mercury-browser_${version}_${simd}.deb";
+    hash = {
+      AVX2_hash = "sha256-mF2MvfbNUksJECHIMis8GlgiEzGiLe7NImRSnMSR37o=";
+      AVX_hash = "sha256-MbFZlDv2wruNfVcw5GcKl1KLqsstcUbFo/ELfuNK3dg=";
+      SSE4_hash = "sha256-vNRS37uLYIN7WVwaS0sX058oXOWPfwjmIv1VOaJ1v5g=";
+      SSE3_hash = "sha256-txDISoNW9/pXarn/8QfQhSo8AHFqPbrxjXwyUo3f3MA=";
+    }."${simd}_hash";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook dpkg wrapGAppsHook ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    alsa-lib
+    browserpass
+    bukubrow
+    cairo
+    cups
+    dbus
+    dbus-glib
+    ffmpeg
+    fontconfig
+    freetype
+    fx-cast-bridge
+    glib
+    glibc
+    gnome-browser-connector
+    gtk3
+    harfbuzz
+    libcanberra
+    libdbusmenu
+    libdbusmenu-gtk3
+    libglvnd
+    libjack2
+    libkrb5
+    libnotify
+    libpulseaudio
+    libva
+    lyx
+    mesa
+    nspr
+    nss
+    opensc
+    pango
+    pciutils
+    pipewire
+    plasma5Packages.plasma-browser-integration
+    sndio
+    speechd
+    tridactyl-native
+    udev
+    uget-integrator
+    vulkan-loader
+    xdg-utils
+    xorg.libxcb
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXcomposite
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXtst
+    xorg.libXxf86vm
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r usr/* $out
+
+    substituteInPlace $out/share/applications/mercury-browser.desktop \
+      --replace Exec=mercury-browser Exec=$out/bin/mercury-browser \
+      --replace StartupWMClass=mercury StartupWMClass=mercury-default \
+      --replace Icon=mercury Icon=$out/share/icons/hicolor/512x512/apps/mercury.png
+    addAutoPatchelfSearchPath $out/lib/mercury
+    substituteInPlace $out/bin/mercury-browser \
+      --replace 'export LD_LIBRARY_PATH' "export LD_LIBRARY_PATH=\$LD_LIBRARY_PATH:${
+        lib.makeLibraryPath buildInputs
+      }:$out/lib/mercury" \
+      --replace /usr $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Compiler-optimized private Firefox fork";
+    homepage = "https://thorium.rocks/mercury";
+    maintainers = with lib.maintainers; [ redxtech ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.mpl20;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "mercury-browser";
+  };
+}
diff --git a/pkgs/by-name/me/mercury-browser-bin/update.sh b/pkgs/by-name/me/mercury-browser-bin/update.sh
new file mode 100755
index 000000000000..771eb8ea09fd
--- /dev/null
+++ b/pkgs/by-name/me/mercury-browser-bin/update.sh
@@ -0,0 +1,41 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-prefetch
+
+set -e
+
+dirname="$(dirname "$0")"
+
+updateHash() {
+	version=$1
+	simd=$2
+
+	hashKey="${simd}_hash"
+
+	url="https://github.com/Alex313031/Mercury/releases/download/v.${version}/mercury-browser_${version}_${simd}.deb"
+	hash=$(nix-prefetch-url --type sha256 "$url")
+	sriHash="$(nix hash to-sri --type sha256 "$hash")"
+
+	sed -i "s|$hashKey = \"[a-zA-Z0-9\/+-=]*\";|$hashKey = \"$sriHash\";|g" "$dirname/default.nix"
+}
+
+updateVersion() {
+	sed -i "s/version = \"[0-9.]*\";/version = \"$1\";/g" "$dirname/default.nix"
+}
+
+currentVersion=$(grep -m 1 'version = ' <"$dirname/default.nix" | awk '{ print $3 }' | tr -d '";')
+latestTag=$(curl https://api.github.com/repos/Alex313031/Mercury/tags | jq -r '.[] | .name' | sort --version-sort | tail -1)
+latestVersion="$(expr "$latestTag" : 'v.\(.*\)')"
+
+echo "Current version: ${currentVersion}"
+echo "Latest version: ${latestVersion}"
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+	echo "Mercury is up-to-date: ${currentVersion}"
+	exit 0
+fi
+
+updateVersion "$latestVersion"
+
+for simd in AVX2 AVX SSE4 SSE3; do
+	updateHash "$latestVersion" "$simd"
+done
