From: "L-Trump" <ltrump@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snipaste: add updateScript
Date: Thu, 17 Oct 2024 15:43:03 +0000
Message-ID: <349305.patch.117bafd4d2e4@nixpkgs.nixlore.dev>
In-Reply-To: <349305@nixpkgs.nixlore.dev>
References: <349305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349305/commits/117bafd4d2e40cbfe0ce863bf5dec4e18c3fa379
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snipaste/package.nix |  2 ++
 pkgs/by-name/sn/snipaste/update.sh   | 15 +++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100755 pkgs/by-name/sn/snipaste/update.sh

diff --git a/pkgs/by-name/sn/snipaste/package.nix b/pkgs/by-name/sn/snipaste/package.nix
index ebdcd47936b5..12cf92be8f51 100644
--- a/pkgs/by-name/sn/snipaste/package.nix
+++ b/pkgs/by-name/sn/snipaste/package.nix
@@ -12,6 +12,8 @@ appimageTools.wrapType2 rec {
     hash = "sha256-u9e2d9ZpHDbDIsFkseOdJX2Kspn9TkhFfZxbeielDA8=";
   };
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Screenshot tools";
     homepage = "https://www.snipaste.com/";
diff --git a/pkgs/by-name/sn/snipaste/update.sh b/pkgs/by-name/sn/snipaste/update.sh
new file mode 100755
index 000000000000..1c6843fe6839
--- /dev/null
+++ b/pkgs/by-name/sn/snipaste/update.sh
@@ -0,0 +1,15 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl coreutils jq common-updater-scripts
+
+latestTag=$(curl -sSfL https://www.snipaste.com/linux_version | jq -r ".subject")
+latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; snipaste.version" | tr -d '"')
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+prefetch=$(nix-prefetch-url "https://download.snipaste.com/archives/Snipaste-$latestVersion-x86_64.AppImage")
+hash=$(nix-hash --type sha256 --to-sri "$prefetch")
+update-source-version snipaste "$latestVersion" "$hash" --ignore-same-version
