From: "cr0n" <cr0n@cypherpunks.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] necesse-server: add udpate script
Date: Mon, 28 Apr 2025 17:24:00 +0000
Message-ID: <402581.patch.735ca2b3a4c5@nixpkgs.nixlore.dev>
In-Reply-To: <402581@nixpkgs.nixlore.dev>
References: <402581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402581/commits/735ca2b3a4c57206d3cfaac93257baaf84c7226e
X-GitHub-Login: nani8ot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 601d77be83b6d85d3b2121e45859606e57a7d04b)
---
 pkgs/by-name/ne/necesse-server/package.nix |  2 ++
 pkgs/by-name/ne/necesse-server/update.sh   | 15 +++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100755 pkgs/by-name/ne/necesse-server/update.sh

diff --git a/pkgs/by-name/ne/necesse-server/package.nix b/pkgs/by-name/ne/necesse-server/package.nix
index eab106307a0d..e338cc02af71 100644
--- a/pkgs/by-name/ne/necesse-server/package.nix
+++ b/pkgs/by-name/ne/necesse-server/package.nix
@@ -39,6 +39,8 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     homepage = "https://necessegame.com/server/";
     description = "Dedicated server for Necesse";
diff --git a/pkgs/by-name/ne/necesse-server/update.sh b/pkgs/by-name/ne/necesse-server/update.sh
new file mode 100755
index 000000000000..19c409d3700a
--- /dev/null
+++ b/pkgs/by-name/ne/necesse-server/update.sh
@@ -0,0 +1,15 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl pup common-updater-scripts
+
+set -eu -o pipefail
+
+version=$(
+    curl -s http://www.necessegame.com/server \
+        | pup 'a[href*="linux64"] text{}' \
+        | awk -F'[v ]' '/Linux64/ {print $4"-"$6}' \
+        | sort -Vu \
+        | tail -n1
+)
+
+[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+\-[0-9]+$ ]] \
+    && update-source-version necesse-server "$version"
