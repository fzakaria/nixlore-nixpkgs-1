From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mangayomi: add update script
Date: Fri, 14 Feb 2025 16:44:31 +0000
Message-ID: <382094.patch.0be91b8e52bc@nixpkgs.nixlore.dev>
In-Reply-To: <382094@nixpkgs.nixlore.dev>
References: <382094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382094/commits/0be91b8e52bc24fc162e0e6852559dc2a92f1a75
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangayomi/package.nix |  5 +++++
 pkgs/by-name/ma/mangayomi/update.sh   | 20 ++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100755 pkgs/by-name/ma/mangayomi/update.sh

diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index daf5e4585f1f..b7347d6f09b6 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -104,6 +104,11 @@ flutter324.buildFlutterApplication {
     --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib"
   '';
 
+  passthru = {
+    inherit rustDep;
+    updateScript = ./update.sh;
+  };
+
   meta = {
     changelog = "https://github.com/kodjodevf/mangayomi/releases/tag/v${version}";
     description = "Read manga and stream anime from a variety of sources including BitTorrent";
diff --git a/pkgs/by-name/ma/mangayomi/update.sh b/pkgs/by-name/ma/mangayomi/update.sh
new file mode 100755
index 000000000000..6fb5e4d57c93
--- /dev/null
+++ b/pkgs/by-name/ma/mangayomi/update.sh
@@ -0,0 +1,20 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p curl gnused jq yq nix bash coreutils nix-update
+
+set -eou pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+
+latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/kodjodevf/mangayomi/releases/latest | jq --raw-output .tag_name)
+latestVersion=$(echo "$latestTag" | sed 's/^v//')
+
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; mangayomi.version or (lib.getVersion mangayomi)" | tr -d '"')
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "package is up-to-date: $currentVersion"
+    exit 0
+fi
+
+nix-update --subpackage rustDep mangayomi
+
+curl https://raw.githubusercontent.com/kodjodevf/mangayomi/${latestTag}/pubspec.lock | yq . >$ROOT/pubspec.lock.json
