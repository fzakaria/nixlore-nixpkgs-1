From: "fbettag" <franz@bett.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-bin: adds binary release
Date: Fri, 01 Nov 2024 12:14:21 +0000
Message-ID: <352851.patch.9d7425b5be57@nixpkgs.nixlore.dev>
In-Reply-To: <352851@nixpkgs.nixlore.dev>
References: <352851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352851/commits/9d7425b5be57ae5babc9950139127ae10f82711b
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre-bin/package.nix | 87 +++++++++++++++++++++++++
 pkgs/by-name/ca/calibre-bin/update.sh   | 16 +++++
 2 files changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/ca/calibre-bin/package.nix
 create mode 100755 pkgs/by-name/ca/calibre-bin/update.sh

diff --git a/pkgs/by-name/ca/calibre-bin/package.nix b/pkgs/by-name/ca/calibre-bin/package.nix
new file mode 100644
index 000000000000..1c1a4b6d4503
--- /dev/null
+++ b/pkgs/by-name/ca/calibre-bin/package.nix
@@ -0,0 +1,87 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  xz,
+  _7zz,
+}:
+
+let
+  pname = "calibre-bin";
+  version = "7.20.0";
+
+  sources = {
+    x86_64-linux = {
+      url = "https://github.com/kovidgoyal/calibre/releases/download/v${version}/calibre-${version}-x86_64.txz";
+      hash = "sha256-yw+Uly6uI+eiWZjFHdXJr4bP41EnW8JOY11CLc9Yb78=";
+    };
+    aarch64-linux = {
+      url = "https://github.com/kovidgoyal/calibre/releases/download/v${version}/calibre-${version}-arm64.txz";
+      hash = "sha256-hyW8BIy23nRxckTdw8x+Piqy3/aU/lI9/k/3BsLgAKk=";
+    };
+    universal-darwin = {
+      url = "https://github.com/kovidgoyal/calibre/releases/download/v${version}/calibre-${version}.dmg";
+      hash = "sha256-kEbxO2K9Fo7CplxBn0IxPIwh88xKTY/udiLjC1Z4JVw=";
+    };
+  };
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl (
+    sources.${if stdenv.hostPlatform.isDarwin then "universal-darwin" else stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}")
+  );
+
+  sourceRoot = ".";
+  nativeBuildInputs = lib.optionals stdenv.isLinux [ xz ] ++ lib.optionals stdenv.isDarwin [ _7zz ];
+  # the extra flag is required for the 7zz binary to extract properly
+  unpackCmd = lib.strings.optionalString stdenv.isDarwin ''
+    7zz x -snld $curSrc
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase =
+    lib.strings.optionalString stdenv.isDarwin ''
+      runHook preInstall
+
+      mkdir -p $out/Applications
+      cp -r Calibre.app $out/Applications
+
+      runHook postInstall
+    ''
+    + lib.strings.optionalString stdenv.isLinux ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -r . $out/
+
+      runHook postInstall
+    '';
+
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "E-book manager";
+    longDescription = ''
+      Calibre is a free and open source e-book library management application
+      developed by users of e-books for users of e-books.
+    '';
+    homepage = "https://calibre-ebook.com";
+    downloadPage = "https://calibre-ebook.com/download";
+    changelog = "https://calibre-ebook.com/whats-new";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ fbettag ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/ca/calibre-bin/update.sh b/pkgs/by-name/ca/calibre-bin/update.sh
new file mode 100755
index 000000000000..23bd83daca08
--- /dev/null
+++ b/pkgs/by-name/ca/calibre-bin/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
+#shellcheck shell=bash
+
+set -eu -o pipefail
+
+version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+    https://api.github.com/repos/kovidgoyal/calibre/releases/latest | jq -e -r .tag_name | sed 's/^v//')
+old_version=$(nix-instantiate --eval -A calibre-bin.version | jq -e -r)
+
+if [[ $version == "$old_version" ]]; then
+    echo "New version same as old version, nothing to do." >&2
+    exit 0
+fi
+
+update-source-version calibre-bin "$version"
