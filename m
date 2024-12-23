From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keyguard: add update script
Date: Mon, 23 Dec 2024 21:42:22 +0000
Message-ID: <367752.patch.678fae38c730@nixpkgs.nixlore.dev>
In-Reply-To: <367752@nixpkgs.nixlore.dev>
References: <367752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367752/commits/678fae38c73075b5309e4ab79e2f27e9c932e134
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/package.nix |  2 ++
 pkgs/by-name/ke/keyguard/update.sh   | 28 ++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100755 pkgs/by-name/ke/keyguard/update.sh

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 477dc9e3fff1..827a05718a1a 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     useBwrap = false;
   };
 
+  passthru.updateScript = ./update.sh;
+
   doCheck = false;
 
   gradleFlags = [ "-Dorg.gradle.java.home=${jdk17}" ];
diff --git a/pkgs/by-name/ke/keyguard/update.sh b/pkgs/by-name/ke/keyguard/update.sh
new file mode 100755
index 000000000000..57df067cd413
--- /dev/null
+++ b/pkgs/by-name/ke/keyguard/update.sh
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p bash nixVersions.latest curl coreutils jq common-updater-scripts
+
+set -eou pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+
+latest=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/AChep/keyguard-app/releases/latest)
+latestTag=$(echo "$latest" | jq -r ".tag_name")
+latestName=$(echo "$latest" | jq -r ".name")
+latestVersion=$(echo "$latestName" | awk -F'v|-' '{print $2}')
+
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; keyguard.version" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+hash=$(nix hash convert --hash-algo sha256 --to sri $(nix-prefetch-url --unpack "https://github.com/AChep/keyguard-app/archive/refs/tags/${latestTag}.tar.gz"))
+update-source-version keyguard $latestVersion $hash
+
+sed -i "s/tag = \"r[0-9]\+\";/tag = \"$latestTag\";/g" "$ROOT/package.nix"
+
+$(nix-build -A keyguard.mitmCache.updateScript)
