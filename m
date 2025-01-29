From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] teamspeak6-client: add update script
Date: Wed, 29 Jan 2025 13:18:59 +0000
Message-ID: <377748.patch.a8c8d69ddf70@nixpkgs.nixlore.dev>
In-Reply-To: <377748@nixpkgs.nixlore.dev>
References: <377748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377748/commits/a8c8d69ddf70424aadbadc8997b895f0bac36db5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teamspeak6-client/package.nix |  3 ++-
 pkgs/by-name/te/teamspeak6-client/update.sh   | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/by-name/te/teamspeak6-client/update.sh

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index aad5a9954efb..006afd52d63f 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -32,7 +32,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "6.0.0-beta2";
 
   src = fetchurl {
-    # check https://teamspeak.com/en/downloads/#ts6 for version and checksum
     url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.gz";
     hash = "sha256-3jNPv3uQ2RztR1p4XQNLUg5IVrvW/dcdtqXdiGJKVSs=";
   };
@@ -108,6 +107,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  updateScript = ./update.sh;
+
   meta = {
     description = "TeamSpeak voice communication tool (beta version)";
     homepage = "https://teamspeak.com/";
diff --git a/pkgs/by-name/te/teamspeak6-client/update.sh b/pkgs/by-name/te/teamspeak6-client/update.sh
new file mode 100755
index 000000000000..42cab86f9373
--- /dev/null
+++ b/pkgs/by-name/te/teamspeak6-client/update.sh
@@ -0,0 +1,21 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -p bash curl cacert ripgrep nix nix-update
+set -euo pipefail
+
+latest_version=$(
+    curl https://teamspeak.com/en/downloads/#ts6client | \
+    rg -o 'https://files.teamspeak-services.com/pre_releases/client/.*/teamspeak-client.tar.gz' | \
+    head -n1 | \
+    sed -n 's|.*/client/\(.*\)/teamspeak-client.tar.gz|\1|p'
+)
+current_version=$(nix eval --raw .#teamspeak6-client.version)
+
+echo "latest  version: $latest_version"
+echo "current version: $current_version"
+
+if [[ "$latest_version" == "$current_version" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+nix-update teamspeak6-client --version $latest_version
