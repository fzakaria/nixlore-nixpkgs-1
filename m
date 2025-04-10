From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-cursor: mark aarch64-linux as bad
Date: Thu, 10 Apr 2025 00:02:42 +0000
Message-ID: <397532.patch.032793e9d0f1@nixpkgs.nixlore.dev>
In-Reply-To: <397532@nixpkgs.nixlore.dev>
References: <397532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397532/commits/032793e9d0f1ff4f20a2e581ba1f493190a3d7ab
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 chroium-snap.worksheet                  | 35 +++++++++++++++++++++++++
 pkgs/by-name/co/code-cursor/package.nix | 10 ++++---
 pkgs/by-name/co/code-cursor/update.sh   |  4 ++-
 3 files changed, 44 insertions(+), 5 deletions(-)
 create mode 100644 chroium-snap.worksheet

diff --git a/chroium-snap.worksheet b/chroium-snap.worksheet
new file mode 100644
index 000000000000..60061e7f8f4b
--- /dev/null
+++ b/chroium-snap.worksheet
@@ -0,0 +1,35 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+<plist version="1.0">
+<dict>
+	<key>CurrentWorkingDirectory</key>
+	<string>/Users/seclark/Library/Application Support/BBEdit/Stationery</string>
+	<key>WorksheetContents</key>
+	<string>releases=$(curl --header 'Snap-Device-Series: 16' http://api.snapcraft.io/v2/snaps/info/chromium)
+# echo $releases | yq -p=json
+echo $releases | jq '."channel-map"|.[]|select(.channel.risk=="stable")'
+echo $releases | jq '."channel-map"|.[]|select(.channel.risk=="stable") | {arch: .channel.architecture, url: .download.url, version}'
+{
+  "arch": "amd64",
+  "url": "https://api.snapcraft.io/api/v1/snaps/download/XKEcBqPM06H1Z7zGOdG5fbICuf8NWK5R_3099.snap",
+  "version": "135.0.7049.52"
+}
+{
+  "arch": "arm64",
+  "url": "https://api.snapcraft.io/api/v1/snaps/download/XKEcBqPM06H1Z7zGOdG5fbICuf8NWK5R_3092.snap",
+  "version": "135.0.7049.52"
+}
+{
+  "arch": "armhf",
+  "url": "https://api.snapcraft.io/api/v1/snaps/download/XKEcBqPM06H1Z7zGOdG5fbICuf8NWK5R_3091.snap",
+  "version": "135.0.7049.52"
+}
+{
+  "arch": "i386",
+  "url": "https://api.snapcraft.io/api/v1/snaps/download/XKEcBqPM06H1Z7zGOdG5fbICuf8NWK5R_1862.snap",
+  "version": "98.0.4758.9"
+}
+
+</string>
+</dict>
+</plist>
diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index f601b788fa6d..fa537f1873f6 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -57,10 +57,11 @@ let
       url = "https://downloads.cursor.com/production/1d623c4cc1d3bb6e0fe4f1d5434b47b958b05876/linux/x64/Cursor-0.48.7-x86_64.AppImage";
       hash = "sha256-LxAUhmEM02qCaeUUsHgjv0upAF7eerX+/QiGeKzRY4M=";
     };
-    aarch64-linux = fetchurl {
-      url = "https://downloads.cursor.com/production/1d623c4cc1d3bb6e0fe4f1d5434b47b958b05876/linux/arm64/Cursor-0.48.7-aarch64.AppImage";
-      hash = "sha256-l1T0jLX7oWjq4KzxO4QniUAjzVbBu4SWA1r5aXGpDS4=";
-    };
+    # Broken: see https://github.com/NixOS/nixpkgs/issues/304751 (blocked by https://github.com/NixOS/nixpkgs/issues/304751)
+    # aarch64-linux = fetchurl {
+    #   url = "https://downloads.cursor.com/production/1d623c4cc1d3bb6e0fe4f1d5434b47b958b05876/linux/arm64/Cursor-0.48.7-aarch64.AppImage";
+    #   hash = "sha256-l1T0jLX7oWjq4KzxO4QniUAjzVbBu4SWA1r5aXGpDS4=";
+    # };
     x86_64-darwin = fetchurl {
       url = "https://downloads.cursor.com/production/1d623c4cc1d3bb6e0fe4f1d5434b47b958b05876/darwin/x64/Cursor-darwin-x64.dmg";
       hash = "sha256-h9zcmZRpOcfBRK5Xw/AdY/rwlINEHYiUgpCoGXg6hSY=";
@@ -197,6 +198,7 @@ stdenvNoCC.mkDerivation {
       aspauldingcode
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    badPlatforms = [ "aarch64-linux" ]; # Blocked by https://github.com/NixOS/nixpkgs/issues/304751
     mainProgram = "cursor";
   };
 }
diff --git a/pkgs/by-name/co/code-cursor/update.sh b/pkgs/by-name/co/code-cursor/update.sh
index e0ee1c274321..71b2dda0442d 100755
--- a/pkgs/by-name/co/code-cursor/update.sh
+++ b/pkgs/by-name/co/code-cursor/update.sh
@@ -4,7 +4,9 @@ set -eu -o pipefail
 
 currentVersion=$(nix-instantiate --eval -E "with import ./. {}; code-cursor.version or (lib.getVersion code-cursor)" | tr -d '"')
 
-declare -A platforms=( [x86_64-linux]='linux-x64' [aarch64-linux]='linux-arm64' [x86_64-darwin]='darwin-x64' [aarch64-darwin]='darwin-arm64' )
+# declare -A platforms=( [x86_64-linux]='linux-x64' [aarch64-linux]='linux-arm64' [x86_64-darwin]='darwin-x64' [aarch64-darwin]='darwin-arm64' )
+# Ignoring aarch64-linux for now, as it depends on an unavailable package
+declare -A platforms=( [x86_64-linux]='linux-x64' [x86_64-darwin]='darwin-x64' [aarch64-darwin]='darwin-arm64' )
 declare -A updates=( )
 first_version=""
 
