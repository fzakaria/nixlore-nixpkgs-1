From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cherry-studio: fix update script
Date: Thu, 01 May 2025 03:06:53 +0000
Message-ID: <403205.patch.34feb229d5e5@nixpkgs.nixlore.dev>
In-Reply-To: <403205@nixpkgs.nixlore.dev>
References: <403205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403205/commits/34feb229d5e52cd59190fe98d711e5b6a50e4351
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cherry-studio/update.sh | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/cherry-studio/update.sh b/pkgs/by-name/ch/cherry-studio/update.sh
index 78609183ed43..b76c758d637b 100755
--- a/pkgs/by-name/ch/cherry-studio/update.sh
+++ b/pkgs/by-name/ch/cherry-studio/update.sh
@@ -1,8 +1,10 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq nix bash coreutils nix-update
+#!nix-shell -i bash -p curl gnused jq nix bash coreutils nix-update yarn-berry.yarn-berry-fetcher
 
 set -eou pipefail
 
+PACKAGE_DIR=$(realpath $(dirname $0))
+
 latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/CherryHQ/cherry-studio/releases/latest | jq --raw-output .tag_name)
 latestVersion=$(echo "$latestTag" | sed 's/^v//')
 
@@ -13,4 +15,14 @@ if [[ "$currentVersion" == "$latestVersion" ]]; then
     exit 0
 fi
 
-nix-update cherry-studio --version "$latestVersion"
+nix-update cherry-studio --version "$latestVersion" || true
+
+export HOME=$(mktemp -d)
+src=$(nix-build --no-link $PWD -A cherry-studio.src)
+TMPDIR=$(mktemp -d)
+cp --recursive --no-preserve=mode $src/* $TMPDIR
+cd $TMPDIR
+yarn-berry-fetcher missing-hashes yarn.lock >$PACKAGE_DIR/missing-hashes.json
+rm -rf $TMPDIR
+
+nix-update cherry-studio --version skip || true
