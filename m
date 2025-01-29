From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flclash: add update script
Date: Wed, 29 Jan 2025 10:14:43 +0000
Message-ID: <377719.patch.052f5f4c2bd9@nixpkgs.nixlore.dev>
In-Reply-To: <377719@nixpkgs.nixlore.dev>
References: <377719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377719/commits/052f5f4c2bd9f0b0f2f6ccb8b504088390eb9e6f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flclash/package.nix |  9 ++++++++-
 pkgs/by-name/fl/flclash/update.sh   | 20 ++++++++++++++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/by-name/fl/flclash/update.sh

diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
index 235b7add65a0..21d7099fe2cb 100644
--- a/pkgs/by-name/fl/flclash/package.nix
+++ b/pkgs/by-name/fl/flclash/package.nix
@@ -53,7 +53,12 @@ let
   };
 in
 flutter324.buildFlutterApplication {
-  inherit pname version src;
+  inherit
+    pname
+    version
+    src
+    libclash
+    ;
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
@@ -96,6 +101,8 @@ flutter324.buildFlutterApplication {
     install -Dm644 ./assets/images/icon.png $out/share/pixmaps/flclash.png
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Multi-platform proxy client based on ClashMeta, simple and easy to use, open-source and ad-free";
     homepage = "https://github.com/chen08209/FlClash";
diff --git a/pkgs/by-name/fl/flclash/update.sh b/pkgs/by-name/fl/flclash/update.sh
new file mode 100755
index 000000000000..b2fea37f8187
--- /dev/null
+++ b/pkgs/by-name/fl/flclash/update.sh
@@ -0,0 +1,20 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p curl gnused jq yq nix bash coreutils nix-update
+
+set -eou pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+
+latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/chen08209/FlClash/releases/latest | jq --raw-output .tag_name)
+latestVersion=$(echo "$latestTag" | sed 's/^v//')
+
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; flclash.version or (lib.getVersion flclash)" | tr -d '"')
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "package is up-to-date: $currentVersion"
+    exit 0
+fi
+
+nix-update --subpackage libclash flclash
+
+curl https://raw.githubusercontent.com/chen08209/FlClash/${latestTag}/pubspec.lock | yq . >$ROOT/pubspec.lock.json
