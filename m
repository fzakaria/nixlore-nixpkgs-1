From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] gn: add update script
Date: Mon, 23 Jun 2025 18:19:08 +0000
Message-ID: <419337.patch.a760bcce342b@nixpkgs.nixlore.dev>
In-Reply-To: <419337@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337/commits/a760bcce342bdf28ea62b069d72422d26a3c57f4
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/gn/gn/package.nix |  2 ++
 pkgs/by-name/gn/gn/update.sh   | 21 +++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100755 pkgs/by-name/gn/gn/update.sh

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index b408e835dca4..b6c90306e030 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -77,6 +77,8 @@ stdenv.mkDerivation {
 
   setupHook = ./setup-hook.sh;
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Meta-build system that generates build files for Ninja";
     mainProgram = "gn";
diff --git a/pkgs/by-name/gn/gn/update.sh b/pkgs/by-name/gn/gn/update.sh
new file mode 100755
index 000000000000..e6a498fd2778
--- /dev/null
+++ b/pkgs/by-name/gn/gn/update.sh
@@ -0,0 +1,21 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p jq curl common-updater-scripts
+
+set -ex
+
+rev=$(
+  curl --location "https://raw.githubusercontent.com/NixOS/nixpkgs/refs/heads/master/pkgs/applications/networking/browsers/chromium/info.json" \
+  | jq -r ".chromium.deps.gn.rev"
+)
+
+commit_time=$(
+  curl "https://gn.googlesource.com/gn/+/$rev?format=json" \
+  | sed "s/)]}'//" \
+  | jq -r ".committer.time" \
+  | awk '{print $2, $3, $5, $4 $6}'
+)
+
+commit_date=$(TZ= date --date "$commit_time" --iso-8601)
+version="0-unstable-$commit_date"
+
+update-source-version --rev="$rev" --version-key="version" "gn" "$version"
