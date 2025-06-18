From: "Alexander Lampalzer" <sascha@localhost.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foxglove-studio: init at 2.37.0
Date: Wed, 18 Jun 2025 22:48:02 +0000
Message-ID: <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
In-Reply-To: <417985@nixpkgs.nixlore.dev>
References: <417985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417985/commits/6f6eb93373d1a2b0febbdfdf917c19375e8c7a63
X-GitHub-Login: sascha8a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxglove-studio/package.nix | 94 +++++++++++++++++++++
 pkgs/by-name/fo/foxglove-studio/update.sh   | 17 ++++
 2 files changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/fo/foxglove-studio/package.nix
 create mode 100755 pkgs/by-name/fo/foxglove-studio/update.sh

diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
new file mode 100644
index 000000000000..f3b8479644af
--- /dev/null
+++ b/pkgs/by-name/fo/foxglove-studio/package.nix
@@ -0,0 +1,94 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  makeDesktopItem,
+  makeWrapper,
+  copyDesktopItems,
+  alsa-lib,
+  at-spi2-core,
+  gtk3,
+  libGL,
+  libappindicator,
+  libdrm,
+  libgbm,
+  libnotify,
+  libxcb,
+  nss,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "foxglove-studio";
+  version = "2.37.0";
+
+  src = fetchurl {
+    url = "https://get.foxglove.dev/desktop/v${finalAttrs.version}/foxglove-studio-${finalAttrs.version}-linux-amd64.deb";
+    hash = "sha256-XY+RclsP8uQS5aKe1FopdItAjbQ9uWQ8uVD9pb9n42U=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    dpkg
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-core
+    gtk3
+    libGL
+    libappindicator
+    libdrm
+    libgbm
+    libnotify
+    libxcb
+    nss
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,opt,share}
+
+    cp -r opt/Foxglove $out/opt/
+    cp -r usr/share/icons $out/share/
+    cp -r usr/share/mime $out/share/
+
+    ln -s "$out/opt/Foxglove/foxglove-studio" $out/bin/foxglove-studio
+
+    runHook postInstall
+  '';
+
+  preFixup = ''patchelf --add-needed libGL.so.1 --add-needed libEGL.so.1 $out/opt/Foxglove/foxglove-studio'';
+
+  passthru.updateScript = ./update.sh;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "foxglove-studio";
+      desktopName = "Foxglove Studio";
+      comment = "Integrated robotics visualization and debugging";
+      exec = "foxglove-studio %U";
+      icon = "foxglove-studio";
+      categories = [ "Development" ];
+      mimeTypes = [
+        "application/octet-stream"
+        "application/zip"
+        "x-scheme-handler/foxglove"
+      ];
+    })
+  ];
+
+  meta = {
+    changelog = "https://docs.foxglove.dev/changelog/foxglove/v${finalAttrs.version}";
+    description = "Visualization and observability platform for robotics";
+    downloadPage = "https://foxglove.dev/download";
+    homepage = "https://foxglove.dev/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ sascha8a ];
+    platforms = [ "x86_64-linux" ];
+    hydraPlatforms = [ ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/fo/foxglove-studio/update.sh b/pkgs/by-name/fo/foxglove-studio/update.sh
new file mode 100755
index 000000000000..d95bb4f04964
--- /dev/null
+++ b/pkgs/by-name/fo/foxglove-studio/update.sh
@@ -0,0 +1,17 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -eu -o pipefail
+
+changelog_url="https://docs.foxglove.dev/changelog/tags/foxglove"
+
+# Extract the latest version from the changelog page
+version=$(
+  curl -s "$changelog_url" \
+  | grep 'Downloads: ' \
+  | grep '<a href="https://get.foxglove.dev/desktop/v' \
+  | grep -oP '[0-9]+\.[0-9]+\.[0-9]+' \
+  | head -1
+)
+
+update-source-version foxglove-studio "$version"
