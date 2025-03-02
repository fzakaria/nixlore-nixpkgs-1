From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thorium: init at 130.0.6723.174
Date: Sun, 02 Mar 2025 12:42:00 +0000
Message-ID: <386370.patch.0519dad97bf4@nixpkgs.nixlore.dev>
In-Reply-To: <386370@nixpkgs.nixlore.dev>
References: <386370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386370/commits/0519dad97bf4a6c0c675a564ba8b4b32ad2ee7c0
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/thorium/default.nix   |   3 +
 .../networking/browsers/thorium/src.json      |   6 +
 .../networking/browsers/thorium/src.nix       |   7 +
 .../networking/browsers/thorium/thorium.nix   | 188 ++++++++++++++++++
 .../networking/browsers/thorium/update.nix    |  27 +++
 5 files changed, 231 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/thorium/default.nix
 create mode 100644 pkgs/applications/networking/browsers/thorium/src.json
 create mode 100644 pkgs/applications/networking/browsers/thorium/src.nix
 create mode 100644 pkgs/applications/networking/browsers/thorium/thorium.nix
 create mode 100644 pkgs/applications/networking/browsers/thorium/update.nix

diff --git a/pkgs/applications/networking/browsers/thorium/default.nix b/pkgs/applications/networking/browsers/thorium/default.nix
new file mode 100644
index 000000000000..f62dd3cb832a
--- /dev/null
+++ b/pkgs/applications/networking/browsers/thorium/default.nix
@@ -0,0 +1,3 @@
+{ callPackage }:
+
+callPackage ./thorium.nix { }
diff --git a/pkgs/applications/networking/browsers/thorium/src.json b/pkgs/applications/networking/browsers/thorium/src.json
new file mode 100644
index 000000000000..937f1cbfc654
--- /dev/null
+++ b/pkgs/applications/networking/browsers/thorium/src.json
@@ -0,0 +1,6 @@
+{
+    "version": "130.0.6723.174",
+    "url": "https://github.com/Alex313031/thorium/releases/download/M130.0.6723.174/thorium-browser_130.0.6723.174_AVX.deb",
+    "sha256": "sha256-TBPWsMKulaNaUHO+F98y/e7W/AqciMt1ekf/bcl2RvY="
+  }
+  
\ No newline at end of file
diff --git a/pkgs/applications/networking/browsers/thorium/src.nix b/pkgs/applications/networking/browsers/thorium/src.nix
new file mode 100644
index 000000000000..3634ce1cadbd
--- /dev/null
+++ b/pkgs/applications/networking/browsers/thorium/src.nix
@@ -0,0 +1,7 @@
+let
+  data = builtins.fromJSON (builtins.readFile ./src.json);
+in
+{
+  url = data.url;
+  sha256 = data.sha256;
+}
diff --git a/pkgs/applications/networking/browsers/thorium/thorium.nix b/pkgs/applications/networking/browsers/thorium/thorium.nix
new file mode 100644
index 000000000000..b36780c3e607
--- /dev/null
+++ b/pkgs/applications/networking/browsers/thorium/thorium.nix
@@ -0,0 +1,188 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  wrapGAppsHook,
+  dpkg,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libX11,
+  libXScrnSaver,
+  libXcomposite,
+  libXcursor,
+  libXdamage,
+  libXext,
+  libXfixes,
+  libXi,
+  libXrandr,
+  libXrender,
+  libXtst,
+  libdrm,
+  libnotify,
+  libpulseaudio,
+  libuuid,
+  libxcb,
+  libxshmfence,
+  mesa,
+  nspr,
+  nss,
+  pango,
+  udev,
+  xdg-utils,
+  libxkbcommon,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "thorium";
+  version = "130.0.6723.174";
+
+  src = fetchurl (import ./src.nix);
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    libX11
+    libXScrnSaver
+    libXcomposite
+    libXcursor
+    libXdamage
+    libXext
+    libXfixes
+    libXi
+    libXrandr
+    libXrender
+    libXtst
+    libdrm
+    libnotify
+    libpulseaudio
+    libuuid
+    libxcb
+    libxshmfence
+    mesa
+    nspr
+    nss
+    pango
+    udev
+    libxkbcommon
+  ];
+
+  unpackPhase = ''
+    dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
+  '';
+
+  # No need to patch files that don't exist yet
+  dontPatchELF = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/opt/chromium.org/thorium
+
+    if [ -d ./opt/chromium.org/thorium ]; then
+      cp -a ./opt/chromium.org/thorium/* $out/opt/chromium.org/thorium/
+    elif [ -d ./opt/thorium ]; then
+      cp -a ./opt/thorium/* $out/opt/chromium.org/thorium/
+    fi
+
+    makeWrapper "$out/opt/chromium.org/thorium/thorium" "$out/bin/thorium" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
+      --prefix PATH : "${xdg-utils}/bin" \
+      --add-flags "--no-sandbox"
+
+    if [ -f $out/opt/chromium.org/thorium/chromedriver ]; then
+      makeWrapper "$out/opt/chromium.org/thorium/chromedriver" "$out/bin/chromedriver" \
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}"
+    fi
+
+    if [ -f $out/opt/chromium.org/thorium/thorium-shell ]; then
+      makeWrapper "$out/opt/chromium.org/thorium/thorium-shell" "$out/bin/thorium-shell" \
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
+        --add-flags "--no-sandbox"
+    fi
+
+    if [ -d ./usr/share/applications ]; then
+      mkdir -p $out/share/applications
+      cp ./usr/share/applications/thorium*.desktop $out/share/applications/ || true
+      
+      for file in $out/share/applications/*.desktop; do
+        if [ -f "$file" ]; then
+          substituteInPlace $file \
+            --replace "/opt/chromium.org/thorium/thorium" "$out/bin/thorium" \
+            --replace "/opt/chromium.org/thorium/" "$out/opt/chromium.org/thorium/" \
+            --replace "/opt/thorium/thorium" "$out/bin/thorium" \
+            --replace "/opt/thorium/" "$out/opt/chromium.org/thorium/"
+        fi
+      done
+    fi
+
+    if [ -d ./usr/share/icons ]; then
+      mkdir -p $out/share/icons
+      cp -r ./usr/share/icons/* $out/share/icons/ || true
+    fi
+
+    # If no desktop file was found, create one
+    if [ ! -f $out/share/applications/thorium.desktop ] && [ -f $out/opt/chromium.org/thorium/product_logo_256.png ]; then
+      mkdir -p $out/share/applications
+      cat > $out/share/applications/thorium.desktop << EOF
+    [Desktop Entry]
+    Type=Application
+    Name=Thorium Browser
+    Exec=$out/bin/thorium %U
+    Icon=$out/opt/chromium.org/thorium/product_logo_256.png
+    Comment=Chromium fork with various patches and optimizations
+    Categories=Network;WebBrowser;
+    MimeType=x-scheme-handler/http;x-scheme-handler/https;
+    StartupNotify=true
+    EOF
+    fi
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for file in $(find $out/opt/chromium.org/thorium -type f -executable); do
+      if [ -f "$file" ]; then
+        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
+      fi
+    done
+  '';
+
+  meta = with lib; {
+    description = "Chromium fork with JPEG XL support, performance and privacy patches";
+    homepage = "https://thorium.rocks/";
+    license = licenses.bsd3;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ qxrein ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "thorium";
+  };
+}
diff --git a/pkgs/applications/networking/browsers/thorium/update.nix b/pkgs/applications/networking/browsers/thorium/update.nix
new file mode 100644
index 000000000000..67e410cebbe1
--- /dev/null
+++ b/pkgs/applications/networking/browsers/thorium/update.nix
@@ -0,0 +1,27 @@
+{ lib, writeScript, common-updater-scripts, bash, coreutils, curl, gnused, jq }:
+
+let
+  src = ./src.json;
+in writeScript "update-thorium" ''
+  #!${bash}/bin/bash
+  set -eu -o pipefail
+  
+  PATH=${lib.makeBinPath [ common-updater-scripts coreutils curl gnused jq ]}
+  
+  latest_tag=$(curl -s https://api.github.com/repos/Alex313031/thorium/releases/latest | jq -r '.tag_name')
+  version=$(echo $latest_tag | sed 's/^M//')  # Remove leading 'M' if present
+  
+  # Check if we already have the latest version
+  current_version=$(jq -r '.version' < ${src})
+  if [[ "$version" == "$current_version" ]]; then
+    echo "Thorium is already at the latest version: $version"
+    exit 0
+  fi
+  
+  asset_url="https://github.com/Alex313031/thorium/releases/download/M$version/thorium-browser_$'''{version}_AVX.deb"
+  
+  # Download the file and compute its hash
+  tmp_file=$(mktemp)
+  curl -L -o "$tmp_file" "$asset_url"
+  sha
+''
\ No newline at end of file
