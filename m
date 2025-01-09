From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mangayomi: add update script
Date: Thu, 09 Jan 2025 18:59:49 +0000
Message-ID: <372457.patch.f70bd08d9419@nixpkgs.nixlore.dev>
In-Reply-To: <372457@nixpkgs.nixlore.dev>
References: <372457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372457/commits/f70bd08d94195511faa1c231e019d6d529497596
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangayomi/package.nix |  9 ++++++++-
 pkgs/by-name/ma/mangayomi/update.sh   | 20 ++++++++++++++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/by-name/ma/mangayomi/update.sh

diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index 1cd4bbbb29da..0bbd9e36b496 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -32,7 +32,12 @@ let
   };
 in
 flutter324.buildFlutterApplication {
-  inherit pname version src;
+  inherit
+    pname
+    version
+    src
+    rustDep
+    ;
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
@@ -104,6 +109,8 @@ flutter324.buildFlutterApplication {
     --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib"
   '';
 
+  passthru.updateScript = ./update.sh;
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
