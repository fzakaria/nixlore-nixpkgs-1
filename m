From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] victoriametrics: add update script for maintainers/scripts/update.nix
Date: Thu, 05 Jun 2025 17:32:17 +0000
Message-ID: <414290.patch.07e7d5cb223d@nixpkgs.nixlore.dev>
In-Reply-To: <414290@nixpkgs.nixlore.dev>
References: <414290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414290/commits/07e7d5cb223deee9cf3184fe1d866d977aebfbab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 037c360635a2a548694a4411dafa95857cfff3f7)
---
 pkgs/by-name/vi/victoriametrics/package.nix |  7 +++++--
 pkgs/by-name/vi/victoriametrics/update.sh   | 13 +++++++++++++
 2 files changed, 18 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/vi/victoriametrics/update.sh

diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index 2cb333913c17..3bda816fd16f 100644
--- a/pkgs/by-name/vi/victoriametrics/package.nix
+++ b/pkgs/by-name/vi/victoriametrics/package.nix
@@ -78,8 +78,11 @@ buildGoModule (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  passthru.tests = {
-    inherit (nixosTests) victoriametrics;
+  passthru = {
+    tests = {
+      inherit (nixosTests) victoriametrics;
+    };
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/vi/victoriametrics/update.sh b/pkgs/by-name/vi/victoriametrics/update.sh
new file mode 100755
index 000000000000..84f2f275740e
--- /dev/null
+++ b/pkgs/by-name/vi/victoriametrics/update.sh
@@ -0,0 +1,13 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p curl jq nix-update
+
+set -ex
+
+curl_github() {
+    curl -L ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "$@"
+}
+
+latestRelease=$(curl_github https://api.github.com/repos/VictoriaMetrics/VictoriaMetrics/releases/latest | jq -r ".tag_name")
+latestVersion="$(expr "$latestRelease" : 'v\(.*\)')"
+
+nix-update --version "$latestVersion" victoriametrics
