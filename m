From: =?utf-8?q?Francis_Gagn=C3=A9?= <fragag1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode-extensions.vadimcn.vscode-lldb: Fix update.sh
Date: Tue, 18 Feb 2025 05:02:00 +0000
Message-ID: <383013.patch.a3e3458f4bc6@nixpkgs.nixlore.dev>
In-Reply-To: <383013@nixpkgs.nixlore.dev>
References: <383013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383013/commits/a3e3458f4bc6f3646adec9ce2aeab56d086bf3be
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix nix-shell invocation (`-p packages` and `path` are mutually
  exclusive)
- Patch hashes in the correct files
- Use nurl instead of nix-prefetch (the latter currently fails due to
  <https://github.com/msteen/nix-prefetch/issues/54>)
- Update GitHub repo name

Fixes #204311
---
 .../vadimcn.vscode-lldb/update-shell.nix        | 17 +++++++++++++++++
 .../extensions/vadimcn.vscode-lldb/update.sh    | 14 ++++++++------
 2 files changed, 25 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update-shell.nix

diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update-shell.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update-shell.nix
new file mode 100644
index 000000000000..a10cfb9d366e
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update-shell.nix
@@ -0,0 +1,17 @@
+{
+  pkgs ? import ../../../../../.. { },
+}:
+
+# Ideally, pkgs points to default.nix file of Nixpkgs official tree
+with pkgs;
+
+mkShell {
+  inputsFrom = [
+    (import ../../update-shell.nix { inherit pkgs; })
+  ];
+  packages = [
+    nix-prefetch-github
+    nurl
+    prefetch-npm-deps
+  ];
+}
diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh
index c6cce01e6d3a..27269014a6c6 100755
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh
@@ -1,5 +1,5 @@
 #! /usr/bin/env nix-shell
-#! nix-shell ../../update-shell.nix -i bash -p nix-prefetch-github prefetch-npm-deps
+#! nix-shell update-shell.nix -i bash
 
 set -eo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
@@ -12,8 +12,10 @@ of https://github.com/vadimcn/llvm-project and update lldb with correct version
 # Ideally, nixpkgs points to default.nix file of Nixpkgs official tree
 nixpkgs=../../../../../..
 nixFile=./default.nix
+adapterNixFile=./adapter.nix
+nodeDepsNixFile=./node_deps.nix
 owner=vadimcn
-repo=vscode-lldb
+repo=codelldb
 version="$1"
 if [[ $# -ne 1 ]]; then
     # no version specified, find the newest one
@@ -34,14 +36,14 @@ echo "$old_version -> $version"
 
 # update hashes
 sed -E 's/\bversion = ".*?"/version = "'$version'"/' --in-place "$nixFile"
-srcHash=$(nix-prefetch-github vadimcn vscode-lldb --rev "v$version" | jq --raw-output .hash)
+srcHash=$(nix-prefetch-github vadimcn codelldb --rev "v$version" | jq --raw-output .hash)
 sed -E 's#\bhash = ".*?"#hash = "'$srcHash'"#' --in-place "$nixFile"
-cargoHash=$(nix-prefetch "{ sha256 }: (import $nixpkgs {}).vscode-extensions.vadimcn.vscode-lldb.adapter.cargoDeps.overrideAttrs (_: { outputHash = sha256; })")
-sed -E 's#\bcargoHash = ".*?"#cargoHash = "'$cargoHash'"#' --in-place "$nixFile"
+cargoHash=$(nurl --expr "(import $nixpkgs {}).vscode-extensions.vadimcn.vscode-lldb.adapter.cargoDeps.vendorStaging")
+sed -E 's#\bcargoHash = ".*?"#cargoHash = "'$cargoHash'"#' --in-place "$adapterNixFile"
 
 pushd $TMPDIR
 curl -LO https://raw.githubusercontent.com/$owner/$repo/v${version}/package-lock.json
 npmDepsHash=$(prefetch-npm-deps ./package-lock.json)
 popd
-sed -E 's#\bnpmDepsHash = ".*?"#npmDepsHash = "'$npmDepsHash'"#' --in-place "$nixFile"
+sed -E 's#\bnpmDepsHash = ".*?"#npmDepsHash = "'$npmDepsHash'"#' --in-place "$nodeDepsNixFile"
 
