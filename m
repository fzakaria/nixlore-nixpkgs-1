From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] grafanaPlugins: modify the update script to work for all systems
Date: Tue, 13 Feb 2024 19:43:54 +0000
Message-ID: <288642.patch.31483e284748@nixpkgs.nixlore.dev>
In-Reply-To: <288642@nixpkgs.nixlore.dev>
References: <288642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288642/commits/31483e28474895b4c0a93bae87425c0dcf254975
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also now grabs checksums off the API which saves on downloads and
such.
---
 .../grafana/plugins/update-grafana-plugin.sh  | 44 +++++++++++++++++--
 1 file changed, 41 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
index dd8f050c633c..db1463c7333c 100755
--- a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
+++ b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
@@ -1,8 +1,46 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq common-updater-scripts
+#!nix-shell -i bash -p nix curl jq common-updater-scripts
 
 set -eu -o pipefail
 
+cd "${0%/*}"/../../../../../
+
+
 readonly plugin_name="$1"
-readonly latest_version="$(curl "https://grafana.com/api/plugins/${plugin_name}" | jq -r .version)"
-update-source-version "grafanaPlugins.${plugin_name}" "$latest_version"
+readonly api_response="$(curl --silent "https://grafana.com/api/plugins/${plugin_name}")"
+readonly latest_version="$(echo "$api_response" | jq -r .version)"
+
+update() {
+    local system="${2:+--system=$2}"
+    local pkg="$(echo "$api_response" | jq -e .packages.\""$1"\")"
+    if echo "$pkg" | jq -er .sha256 > /dev/null; then
+        local hash="$(echo "$pkg" | jq -er .sha256)"
+    else
+        # Some packages only have an md5 hash. Download the file for hash computation.
+        local urlPath="$(echo "$pkg" | jq -er .downloadUrl)"
+        local hash="$(nix-prefetch-url --type sha256 --name "$plugin_name" "https://grafana.com$urlPath")"
+    fi
+    hash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash")"
+    # Set version number to a random number first to force update to happen.
+    #
+    # `update-source-version` will exit early if it considers the version number to be the same.
+    # However we have already downloaded the file and computed the hash, so it makes sense to set
+    # the newly computed information unconditionally.
+    #
+    # As an example of a workflow that was made more complicated than strictly necessary is my own
+    # attempts to improve this script where I spent multiple hours investigating why the update
+    # script would refuse to update a hash that I intentionally malformed (in hopes to test the
+    # operation of this script.)
+    update-source-version $system "grafanaPlugins.${plugin_name}" $RANDOM "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+    update-source-version $system "grafanaPlugins.${plugin_name}" "$latest_version" "$hash"
+}
+
+if echo "$api_response" | jq -e .packages.any > /dev/null; then
+    # the package contains an "any" package, so there should be only one zipHash.
+    update "any"
+else
+    update "linux-amd64" "x86_64-linux"
+    update "linux-arm64" "aarch64-linux"
+    update "darwin-amd64" "x86_64-darwin"
+    update "darwin-arm64" "aarch64-darwin"
+fi
