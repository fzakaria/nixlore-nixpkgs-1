From: "YMSTNT" <21342713+YMSTNT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hifile: add update script
Date: Mon, 14 Oct 2024 14:04:58 +0000
Message-ID: <348540.patch.3ff2adbb80da@nixpkgs.nixlore.dev>
In-Reply-To: <348540@nixpkgs.nixlore.dev>
References: <348540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348540/commits/3ff2adbb80da6648ce46b1122ebe02c68c5c57e4
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hifile/package.nix |  2 ++
 pkgs/by-name/hi/hifile/update.sh   | 22 ++++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100755 pkgs/by-name/hi/hifile/update.sh

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index 88a1d420247b..9a565f74f10c 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -28,6 +28,8 @@ appimageTools.wrapType2 rec {
       --replace-fail 'Exec=HiFile' 'Exec=${pname}'
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "Dual-pane graphical file manager for Windows, macOS and Linux";
     longDescription = ''
diff --git a/pkgs/by-name/hi/hifile/update.sh b/pkgs/by-name/hi/hifile/update.sh
new file mode 100755
index 000000000000..95a0ae8440db
--- /dev/null
+++ b/pkgs/by-name/hi/hifile/update.sh
@@ -0,0 +1,22 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p curl common-updater-scripts
+
+latestVersion=$(curl -s "https://www.hifile.app/otherdownloads" | grep -A 10 '<h1>All downloads</h1>' | grep -m 1 '<li>.*AppImage.*' | sed -n 's/.*HiFile-\([0-9.]*\)\.AppImage.*/\1/p')
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; hifile.version" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+
+prefetch=$(nix-prefetch-url "https://www.hifile.app/files/HiFile-$latestVersion.AppImage")
+hash=$(nix-hash --type sha256 --to-sri "$prefetch")
+
+update-source-version hifile 0 "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=" --system="x86_64-linux"
+update-source-version hifile "$latestVersion" "$hash" --system="x86_64-linux"
+
+
