From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] speedify: 16.7.0-12928 -> 17.3.0-12956, add updateScript
Date: Tue, 08 Dec 2026 00:40:38 +0000
Message-ID: <599033.patch.32984aeb0c73@nixpkgs.nixlore.dev>
In-Reply-To: <599033@nixpkgs.nixlore.dev>
References: <599033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599033/commits/32984aeb0c73bc74b60123d5f77e698176a0c2d3
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208004038.IUY2QSLKB7H82ME2xGHaC7E4QvaO0driFcl_lbuOrLw@z>

16.7.0-12928 has been removed from the apt pool, so it fails to download
on fresh machines.

This commit adds an updateScript to find new pkg versions and bump them, which
will also be used automatically by the r-ryantm bot in the future, hopefully
making it easier to keep on top of versions.

Since I use this daily, add myself as a maintainer. Thanks
@GraysonTinker for saving this from oblivion in #520986

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/sp/speedify/package.nix | 12 ++++++++----
 pkgs/by-name/sp/speedify/update.sh   | 28 ++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+), 4 deletions(-)
 create mode 100755 pkgs/by-name/sp/speedify/update.sh

diff --git a/pkgs/by-name/sp/speedify/package.nix b/pkgs/by-name/sp/speedify/package.nix
index 592d86ada965..a0cde1a4d824 100644
--- a/pkgs/by-name/sp/speedify/package.nix
+++ b/pkgs/by-name/sp/speedify/package.nix
@@ -9,12 +9,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "speedify";
-  # Find latest version within https://apt.connectify.me/dists/speedify/main/binary-amd64/Packages.gz
-  version = "16.7.0-12928";
+  version = "17.3.0-12956";
 
   src = fetchurl {
     url = "https://apt.connectify.me/pool/main/s/speedify/speedify_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-A77LYBGLAgoRFV64/ZmpTL76NQx6xHq0a7leDYi9Izg=";
+    hash = "sha256-lD61i3l4lxTUvTTehIBo/yHPgAUDSudzbkJHmDQSKqs=";
   };
 
   nativeBuildInputs = [
@@ -46,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     homepage = "https://speedify.com/";
     description = "Use multiple internet connections in parallel";
@@ -57,6 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ zahrun ];
+    maintainers = with lib.maintainers; [
+      bhipple
+      zahrun
+    ];
   };
 })
diff --git a/pkgs/by-name/sp/speedify/update.sh b/pkgs/by-name/sp/speedify/update.sh
new file mode 100755
index 000000000000..abea60f450c8
--- /dev/null
+++ b/pkgs/by-name/sp/speedify/update.sh
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gawk coreutils common-updater-scripts
+#shellcheck shell=bash
+set -euo pipefail
+
+index="https://apt.connectify.me/dists/speedify/main/binary-amd64/Packages"
+
+# Emit "<version> <sha256>" for every speedify entry, then keep the newest.
+read -r version sha256 < <(
+  curl --silent --show-error --fail --proto '=https' "$index" |
+    awk '
+      /^Package: /  { pkg = $2; ver = ""; sha = "" }
+      /^Version: /  { ver = $2 }
+      /^SHA256: /   { sha = $2 }
+      /^$/          { if (pkg == "speedify" && ver && sha) print ver, sha; pkg = "" }
+      END           { if (pkg == "speedify" && ver && sha) print ver, sha }
+    ' |
+    sort -V -k1,1 |
+    tail -n1
+)
+
+if [[ -z ${version:-} ]]; then
+  echo "could not find a speedify version in $index" >&2
+  exit 1
+fi
+
+hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$sha256")
+update-source-version speedify "$version" "$hash"
