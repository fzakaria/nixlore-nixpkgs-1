From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] butterfly: add update script
Date: Mon, 06 Jan 2025 16:15:02 +0000
Message-ID: <371485.patch.3b9136f76a1d@nixpkgs.nixlore.dev>
In-Reply-To: <371485@nixpkgs.nixlore.dev>
References: <371485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371485/commits/3b9136f76a1d57f51166ffd32d2534a382ed6bbd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit afbf117bf4ba97d166858de668f91d4efdaf9e05)
---
 pkgs/by-name/bu/butterfly/package.nix |  2 ++
 pkgs/by-name/bu/butterfly/update.sh   | 20 ++++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100755 pkgs/by-name/bu/butterfly/update.sh

diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index 4d68d43ce0d0..4b28679b2254 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -37,6 +37,8 @@ flutter.buildFlutterApplication {
     cp -r linux/debian/usr/share $out/share
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Powerful, minimalistic, cross-platform, opensource note-taking app";
     homepage = "https://github.com/LinwoodDev/Butterfly";
diff --git a/pkgs/by-name/bu/butterfly/update.sh b/pkgs/by-name/bu/butterfly/update.sh
new file mode 100755
index 000000000000..3eea1b417fc7
--- /dev/null
+++ b/pkgs/by-name/bu/butterfly/update.sh
@@ -0,0 +1,20 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq yq nixVersions.latest bash coreutils nix-update
+
+set -eou pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+
+latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/LinwoodDev/Butterfly/releases/latest | jq --raw-output .tag_name)
+latestVersion=$(echo "$latestTag" | sed 's/^v//')
+
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; butterfly.version or (lib.getVersion butterfly)" | tr -d '"')
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "package is up-to-date: $currentVersion"
+    exit 0
+fi
+
+nix-update butterfly
+
+curl https://raw.githubusercontent.com/LinwoodDev/Butterfly/${latestTag}/app/pubspec.lock | yq . >$ROOT/pubspec.lock.json
