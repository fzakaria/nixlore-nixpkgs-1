From: "Zebreus" <lennart@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hterm: init at 0.8.9
Date: Thu, 30 May 2024 19:24:02 +0000
Message-ID: <315966.patch.fb9ca468ea9b@nixpkgs.nixlore.dev>
In-Reply-To: <315966@nixpkgs.nixlore.dev>
References: <315966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315966/commits/fb9ca468ea9b554bc406353581128cbcfe0ea42a
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/hterm/package.nix | 72 +++++++++++++++++++++++++++++++
 pkgs/by-name/ht/hterm/update.sh   | 18 ++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/ht/hterm/package.nix
 create mode 100755 pkgs/by-name/ht/hterm/update.sh

diff --git a/pkgs/by-name/ht/hterm/package.nix b/pkgs/by-name/ht/hterm/package.nix
new file mode 100644
index 000000000000..22acf86af892
--- /dev/null
+++ b/pkgs/by-name/ht/hterm/package.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cairo,
+  pango,
+  libpng,
+  expat,
+  fontconfig,
+  gtk2,
+  xorg,
+  autoPatchelfHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hterm";
+  version = "0.8.9";
+
+  src =
+    let
+      versionWithoutDots = builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version;
+    in
+    if stdenv.targetPlatform.is64bit then
+      fetchurl {
+        url = "https://www.der-hammer.info/terminal/hterm${versionWithoutDots}-linux-64.tgz";
+        hash = "sha256-DY+X7FaU1UBbNf/Kgy4TzBZiocQ4/TpJW3KLW1iu0M0=";
+      }
+    else
+      fetchurl {
+        url = "https://www.der-hammer.info/terminal/hterm${versionWithoutDots}-linux-32.tgz";
+        hash = "sha256-7wJFCpeXNMX94tk0QVc0T22cbv3ODIswFge5Cs0JhI8=";
+      };
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
+    cairo
+    pango
+    libpng
+    expat
+    fontconfig.lib
+    gtk2
+    xorg.libSM
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -m755 -D hterm $out/bin/hterm
+    install -m644 -D desktop/hterm.png $out/share/pixmaps/hterm.png
+    install -m644 -D desktop/hterm.desktop $out/share/applications/hterm.desktop
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    homepage = "https://www.der-hammer.info/pages/terminal.html";
+    changelog = "https://www.der-hammer.info/terminal/CHANGELOG.txt";
+    description = "A terminal program for serial communication";
+    # See https://www.der-hammer.info/terminal/LICENSE.txt
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    maintainers = with lib.maintainers; [ zebreus ];
+    mainProgram = "hterm";
+  };
+})
diff --git a/pkgs/by-name/ht/hterm/update.sh b/pkgs/by-name/ht/hterm/update.sh
new file mode 100755
index 000000000000..31966eec66d0
--- /dev/null
+++ b/pkgs/by-name/ht/hterm/update.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl
+# shellcheck shell=bash
+
+set -eu -o pipefail
+
+# The first valid version in the changelog should always be the latest version.
+version="$(curl https://www.der-hammer.info/terminal/CHANGELOG.txt | grep -m1 -Po '[0-9]+\.[0-9]+\.[0-9]+')"
+
+function update_hash_for_system() {
+    local system="$1"
+    # Reset the version number so the second architecture update doesn't get ignored.
+    update-source-version hterm 0 "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA" --system="$system"
+    update-source-version hterm "$version" --system="$system"
+}
+
+update_hash_for_system x86_64-linux
+update_hash_for_system i686-linux
