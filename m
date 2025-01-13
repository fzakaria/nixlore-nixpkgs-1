From: "ymstnt" <21342713+ymstnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepdwn: init at 0.41.0
Date: Mon, 13 Jan 2025 22:34:34 +0000
Message-ID: <373579.patch.82c8f194a1a1@nixpkgs.nixlore.dev>
In-Reply-To: <373579@nixpkgs.nixlore.dev>
References: <373579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373579/commits/82c8f194a1a148be092cb1d958f7b406c558ea54
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deepdwn/package.nix | 45 +++++++++++++++++++++++++++++
 pkgs/by-name/de/deepdwn/source.json |  4 +++
 pkgs/by-name/de/deepdwn/update.sh   | 19 ++++++++++++
 3 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/de/deepdwn/package.nix
 create mode 100644 pkgs/by-name/de/deepdwn/source.json
 create mode 100755 pkgs/by-name/de/deepdwn/update.sh

diff --git a/pkgs/by-name/de/deepdwn/package.nix b/pkgs/by-name/de/deepdwn/package.nix
new file mode 100644
index 000000000000..be68f29ddd64
--- /dev/null
+++ b/pkgs/by-name/de/deepdwn/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  requireFile,
+  appimageTools,
+}:
+
+let
+  pname = "deepdwn";
+  version = source.version;
+
+  source = lib.importJSON ./source.json;
+
+  src = requireFile {
+    name = "Deepdwn-${version}.AppImage";
+    hash = source.hash;
+    url = "https://www.deepdwn.com/";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/deepdwn.desktop $out/share/applications/deepdwn.desktop
+    install -m 444 -D ${appimageContents}/deepdwn.png $out/share/icons/hicolor/512x512/apps/deepdwn.png
+    substituteInPlace $out/share/applications/deepdwn.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=deepdwn'
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Markdown editor and organizer for Windows, Mac and Linux";
+    homepage = "https://www.deepdwn.com/";
+    downloadPage = "https://billiam.itch.io/deepdwn";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ymstnt ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "deepdwn";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/de/deepdwn/source.json b/pkgs/by-name/de/deepdwn/source.json
new file mode 100644
index 000000000000..bebd65090996
--- /dev/null
+++ b/pkgs/by-name/de/deepdwn/source.json
@@ -0,0 +1,4 @@
+{
+  "version": "0.41.0",
+  "hash": "sha256-kMv8GDOFuqjkNyehkj/onKJgbWKc4WuHAMeBM/xzWDQ="
+}
diff --git a/pkgs/by-name/de/deepdwn/update.sh b/pkgs/by-name/de/deepdwn/update.sh
new file mode 100755
index 000000000000..595a7733861b
--- /dev/null
+++ b/pkgs/by-name/de/deepdwn/update.sh
@@ -0,0 +1,19 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -p nix jq
+set -euo pipefail
+cd "$(dirname "${BASH_SOURCE[0]}")"
+package=(~/.config/itch/apps/deepdwn/Deepdwn-*.AppImage)
+
+if [ ! -e "${package[0]}" ]; then
+  echo "No matching file found.";
+  exit 1
+fi
+
+hash=$(nix hash file --type sha256 --sri "${package[0]}")
+filename=$(basename "${package[0]}")
+version="${filename#Deepdwn-}"
+version="${version%.AppImage}"
+
+jq -n "{version: \"$version\", hash: \"$hash\"}" > source.json
+
+nix-store --add-fixed sha256 "${package[0]}"
