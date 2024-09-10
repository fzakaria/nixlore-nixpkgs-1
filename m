From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] steamUpdater: init
Date: Tue, 10 Sep 2024 20:28:41 +0000
Message-ID: <341095.patch.052f74a489f1@nixpkgs.nixlore.dev>
In-Reply-To: <341095@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095/commits/052f74a489f10d7e88ee19a28d3183eda014ef05
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/steam-updater.nix | 79 +++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/common-updater/steam-updater.nix

diff --git a/pkgs/common-updater/steam-updater.nix b/pkgs/common-updater/steam-updater.nix
new file mode 100644
index 000000000000..1c5aeb527d1a
--- /dev/null
+++ b/pkgs/common-updater/steam-updater.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  common-updater-scripts,
+  coreutils,
+  depotdownloader,
+  gnugrep,
+  gnused,
+  steamctl,
+  jq,
+  nix,
+  writeScript,
+}:
+
+{
+  name ? null,
+  pname ? null,
+  version ? null,
+  attrPath ? null,
+  # Explicit Steam appId required for the update script to work.
+  appId ? null,
+}:
+
+let
+  # shell script to update package
+  updateScript = writeScript "generic-update-script.sh" ''
+    #! ${stdenv.shell}
+
+    # Set strict shell mode and enable debugging
+    set -o errexit
+    set -x
+
+    # Add utilities to PATH
+    export PATH=${
+      lib.makeBinPath [
+        "${common-updater-scripts}/bin"
+        "${depotdownloader}/bin"
+        "${gnugrep}/bin"
+        "${gnused}/bin"
+        "${jq}/bin"
+        "${steamctl}/bin"
+      ]
+    }:$PATH
+
+    # Get necessary variables
+    name="$1"
+    pname="$2"
+    version="$3"
+    attr_path="$4"
+    app_id="$5"
+
+    [[ -n "$name" ]] || name="$UPDATE_NIX_NAME"
+    [[ -n "$pname" ]] || pname="$UPDATE_NIX_PNAME"
+    [[ -n "$version" ]] || version="$UPDATE_NIX_OLD_VERSION"
+    [[ -n "$attr_path" ]] || attr_path="$UPDATE_NIX_ATTR_PATH"
+
+    # Use steamctl to get information about latest depots
+    APP_INFO=$(steamctl -l quiet --anonymous depot info --app $app_id)
+    LATEST_VERSION=$(echo $APP_INFO | grep -oP 'Created On: \K[0-9\-]+' | sort -r | head -n 1)
+    DEPOT_IDS=$(echo $APP_INFO | grep -oP 'Depot ID: \K[0-9]+')
+    MANIFEST_GIDS=$(echo $APP_INFO | grep -oP 'Manifest GID: \K[0-9]+')
+  '';
+
+in
+{
+  name = "steam-update-script";
+  command = [
+    updateScript
+    name
+    pname
+    version
+    attrPath
+    appId
+  ];
+  supportedFeatures = [
+    # Stdout must contain output according to the updateScript commit protocol when the update script finishes with a non-zero exit code.
+    "commit"
+  ];
+}
