From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] code-cursor: add darwin to update.sh
Date: Mon, 03 Feb 2025 04:56:57 +0000
Message-ID: <379019.patch.531eaa793a92@nixpkgs.nixlore.dev>
In-Reply-To: <379019@nixpkgs.nixlore.dev>
References: <379019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379019/commits/531eaa793a9247ea9e89f7f630b29ac22735f9cb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/package.nix | 52 +++++++++++++++++--------
 1 file changed, 35 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index f895e91a9973..690f3b019ba8 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -100,30 +100,48 @@ stdenvNoCC.mkDerivation {
     inherit sources;
     updateScript = writeScript "update.sh" ''
       #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl yq coreutils gnused common-updater-scripts
+      #!nix-shell -i bash -p curl yq coreutils gnused trurl common-updater-scripts
       set -eu -o pipefail
+
       baseUrl="https://download.todesktop.com/230313mzl4w4u92"
       latestLinux="$(curl -s $baseUrl/latest-linux.yml)"
-      version="$(echo "$latestLinux" | yq -r .version)"
-      filename="$(echo "$latestLinux" | yq -r '.files[] | .url | select(. | endswith(".AppImage"))')"
-      linuxStem="$(echo "$filename" | sed -E s/^\(cursor-.+-build-.*\)-.+$/\\1/)"
+      latestDarwin="$(curl -s $baseUrl/latest-mac.yml)"
+      linuxVersion="$(echo "$latestLinux" | yq -r .version)"
 
       currentVersion=$(nix-instantiate --eval -E "with import ./. {}; code-cursor.version or (lib.getVersion code-cursor)" | tr -d '"')
 
-      if [[ "$version" != "$currentVersion" ]]; then
-        for platform in "x86_64-linux" "aarch64-linux"; do
-          if [ $platform = "x86_64-linux" ]; then
-            url="$baseUrl/$linuxStem-x86_64.AppImage"
-          elif [ $platform = "aarch64-linux" ]; then
-            url="$baseUrl/$linuxStem-arm64.AppImage"
-          else
-            echo "Unsupported platform: $platform"
-            exit 1
+      if [[ "$linuxVersion" != "$currentVersion" ]]; then
+          darwinVersion="$(echo "$latestDarwin" | yq -r .version)"
+          if [ "$linuxVersion" != "$darwinVersion" ]; then
+              echo "Linux version ($linuxVersion) and Darwin version ($darwinVersion) do not match"
+              exit 1
           fi
-
-          hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$url")")
-          update-source-version code-cursor $version $hash $url --system=$platform --ignore-same-version --source-key="sources.$platform"
-        done
+          version="$linuxVersion"
+
+          linuxFilename="$(echo "$latestLinux" | yq -r '.files[] | .url | select(. | endswith(".AppImage"))' | head -n 1)"
+          linuxStem="$(echo "$linuxFilename" | sed -E s/^\(.+build.+\)-[^-]+AppImage$/\\1/)"
+
+          darwinFilename="$(echo "$latestDarwin" | yq -r '.files[] | .url | select(. | endswith(".dmg"))' | head -n 1)"
+          darwinStem="$(echo "$darwinFilename" | sed -E s/^\(.+Build[^-]+\)-.+dmg$/\\1/)"
+
+          for platform in  "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"; do
+              if [ $platform = "x86_64-linux" ]; then
+                  url="$baseUrl/$linuxStem-x86_64.AppImage"
+              elif [ $platform = "aarch64-linux" ]; then
+                  url="$baseUrl/$linuxStem-arm64.AppImage"
+              elif [ $platform = "x86_64-darwin" ]; then
+                  url="$baseUrl/$darwinStem-x64.dmg"
+              elif [ $platform = "aarch64-darwin" ]; then
+                  url="$baseUrl/$darwinStem-arm64.dmg"
+              else
+                  echo "Unsupported platform: $platform"
+                  exit 1
+              fi
+
+              url=$(trurl --accept-space "$url")
+              hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$url" --name "cursor-$version")")
+              update-source-version code-cursor $version $hash $url --system=$platform --ignore-same-version --source-key="sources.$platform"
+          done
       fi
     '';
   };
