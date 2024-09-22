From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] omnisharp-roslyn: set passthru.updateScript
Date: Sun, 22 Sep 2024 10:02:10 +0000
Message-ID: <343690.patch.ac2f7cf25a11@nixpkgs.nixlore.dev>
In-Reply-To: <343690@nixpkgs.nixlore.dev>
References: <343690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343690/commits/ac2f7cf25a11216f157a709f83724ae00220fc2d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnisharp-roslyn/package.nix |  2 ++
 pkgs/by-name/om/omnisharp-roslyn/update.sh   | 20 ++++++++++++++++++++
 pkgs/by-name/om/omnisharp-roslyn/updater.sh  | 20 --------------------
 3 files changed, 22 insertions(+), 20 deletions(-)
 create mode 100755 pkgs/by-name/om/omnisharp-roslyn/update.sh
 delete mode 100755 pkgs/by-name/om/omnisharp-roslyn/updater.sh

diff --git a/pkgs/by-name/om/omnisharp-roslyn/package.nix b/pkgs/by-name/om/omnisharp-roslyn/package.nix
index 5d3d57080011..098187ce981a 100644
--- a/pkgs/by-name/om/omnisharp-roslyn/package.nix
+++ b/pkgs/by-name/om/omnisharp-roslyn/package.nix
@@ -101,6 +101,8 @@ let
         no-sdk = with-sdk null;
       };
 
+    passthru.updateScript = ./update.sh;
+
     meta = {
       description = "OmniSharp based on roslyn workspaces";
       homepage = "https://github.com/OmniSharp/omnisharp-roslyn";
diff --git a/pkgs/by-name/om/omnisharp-roslyn/update.sh b/pkgs/by-name/om/omnisharp-roslyn/update.sh
new file mode 100755
index 000000000000..74980c3d57ef
--- /dev/null
+++ b/pkgs/by-name/om/omnisharp-roslyn/update.sh
@@ -0,0 +1,20 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
+# shellcheck shell=bash
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+new_version="$(curl -s "https://api.github.com/repos/OmniSharp/omnisharp-roslyn/releases?per_page=1" | jq -r '.[0].name')"
+old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
+
+if [[ "$new_version" == "$old_version" ]]; then
+  echo "Already up to date!"
+  exit 0
+fi
+
+cd ../../../..
+update-source-version omnisharp-roslyn "${new_version//v}"
+
+$(nix-build -A omnisharp-roslyn.fetch-deps --no-out-link)
diff --git a/pkgs/by-name/om/omnisharp-roslyn/updater.sh b/pkgs/by-name/om/omnisharp-roslyn/updater.sh
deleted file mode 100755
index 74980c3d57ef..000000000000
--- a/pkgs/by-name/om/omnisharp-roslyn/updater.sh
+++ /dev/null
@@ -1,20 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
-# shellcheck shell=bash
-
-set -euo pipefail
-
-cd "$(dirname "${BASH_SOURCE[0]}")"
-
-new_version="$(curl -s "https://api.github.com/repos/OmniSharp/omnisharp-roslyn/releases?per_page=1" | jq -r '.[0].name')"
-old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
-
-if [[ "$new_version" == "$old_version" ]]; then
-  echo "Already up to date!"
-  exit 0
-fi
-
-cd ../../../..
-update-source-version omnisharp-roslyn "${new_version//v}"
-
-$(nix-build -A omnisharp-roslyn.fetch-deps --no-out-link)
