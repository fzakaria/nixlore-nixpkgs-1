From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] servo: add update script
Date: Wed, 19 Feb 2025 22:49:58 +0000
Message-ID: <383495.patch.063a4fa0fc62@nixpkgs.nixlore.dev>
In-Reply-To: <383495@nixpkgs.nixlore.dev>
References: <383495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383495/commits/063a4fa0fc6209983d6c5dff2eee06e90d445933
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/servo/package.nix |  2 ++
 pkgs/by-name/se/servo/update.sh   | 28 ++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100755 pkgs/by-name/se/servo/update.sh

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index d19cde2a18d4..dfe47663b412 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -143,6 +143,8 @@ rustPlatform.buildRustPackage {
       --prefix LD_LIBRARY_PATH : ${runtimePaths}
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "The embeddable, independent, memory-safe, modular, parallel web rendering engine";
     homepage = "https://servo.org";
diff --git a/pkgs/by-name/se/servo/update.sh b/pkgs/by-name/se/servo/update.sh
new file mode 100755
index 000000000000..ffb4265b6c70
--- /dev/null
+++ b/pkgs/by-name/se/servo/update.sh
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils common-updater-scripts curl jq nix-update
+
+# This update script exists, because nix-update is unable to ignore various
+# bogus tags that exist on the upstream repo e.g.
+#  - selectors-v0.18.0/v0.20.0/v0.21.0/v0.22.0
+#  - homu-tmp
+#
+# Once https://github.com/Mic92/nix-update/issues/322 is resolved it can be
+# removed.
+
+set -exuo pipefail
+
+# Determine latest commit id and date
+TMP=$(mktemp)
+curl -o "$TMP" https://api.github.com/repos/servo/servo/commits/main
+COMMIT_ID=$(jq -r '.sha' "$TMP")
+COMMIT_TIMESTAMP=$(jq -r '.commit.author.date' "$TMP")
+COMMIT_DATE=$(date -d "$COMMIT_TIMESTAMP" +"%Y-%m-%d")
+rm $TMP
+
+cd "$(git rev-parse --show-toplevel)"
+
+# Update version, src
+update-source-version servo "0-unstable-${COMMIT_DATE}" --file=pkgs/by-name/se/servo/package.nix --rev="$COMMIT_ID"
+
+# Update cargoHash
+nix-update --version=skip servo
