From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] beekeeper-studio: fix update script
Date: Thu, 15 May 2025 05:32:44 +0000
Message-ID: <407251.patch.3948075eb593@nixpkgs.nixlore.dev>
In-Reply-To: <407251@nixpkgs.nixlore.dev>
References: <407251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407251/commits/3948075eb59320a6a3c20fde75209761ac765d42
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beekeeper-studio/package.nix |  7 +------
 pkgs/by-name/be/beekeeper-studio/update.sh   | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+), 6 deletions(-)
 create mode 100755 pkgs/by-name/be/beekeeper-studio/update.sh

diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index 3bd484a1db57..3f80d92b09cd 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -26,8 +26,6 @@
   vulkan-loader,
   systemd,
   libGL,
-  writeShellScript,
-  nix-update,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -113,10 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
       } $out/opt/beekeeper-studio/beekeeper-studio-bin
   '';
 
-  passthru.updateScript = writeShellScript "beekeeper-studio-update-script" ''
-    ${lib.getExe nix-update} beekeeper-studio --system x86_64-linux
-    ${lib.getExe nix-update} beekeeper-studio --system aarch64-linux --version "skip"
-  '';
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Modern and easy to use SQL client for MySQL, Postgres, SQLite, SQL Server, and more";
diff --git a/pkgs/by-name/be/beekeeper-studio/update.sh b/pkgs/by-name/be/beekeeper-studio/update.sh
new file mode 100755
index 000000000000..8bca15d4e3c8
--- /dev/null
+++ b/pkgs/by-name/be/beekeeper-studio/update.sh
@@ -0,0 +1,20 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused jq nix bash coreutils nix-update common-updater-scripts
+
+set -eou pipefail
+
+PACKAGE_DIR=$(realpath $(dirname $0))
+
+latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/beekeeper-studio/beekeeper-studio/releases/latest | jq --raw-output .tag_name | sed 's/^v//')
+
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; beekeeper-studio.version or (lib.getVersion beekeeper-studio)" | tr -d '"')
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "package is up-to-date: $currentVersion"
+    exit 0
+fi
+
+nix-update beekeeper-studio --version "$latestVersion" || true
+
+hash=$(nix hash convert --to sri --hash-algo sha256 $(nix-prefetch-url "$(nix eval -f . --raw beekeeper-studio.src.url --system aarch64-linux)"))
+update-source-version beekeeper-studio $latestVersion $hash --system=aarch64-linux --ignore-same-version
