From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rundeck: add update script
Date: Fri, 25 Apr 2025 12:23:52 +0000
Message-ID: <401735.patch.69c509c3cfd0@nixpkgs.nixlore.dev>
In-Reply-To: <401735@nixpkgs.nixlore.dev>
References: <401735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401735/commits/69c509c3cfd0c0cb62fc486f8bd43441217863b4
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rundeck/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/ru/rundeck/package.nix b/pkgs/by-name/ru/rundeck/package.nix
index 914495c525b6..dce0dc27d73b 100644
--- a/pkgs/by-name/ru/rundeck/package.nix
+++ b/pkgs/by-name/ru/rundeck/package.nix
@@ -7,6 +7,7 @@
   which,
   coreutils,
   openssh,
+  writeScript,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,6 +44,22 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = writeScript "update-rundeck" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts curl jq
+    set -eu -o pipefail
+
+    latest_tag=$(curl -s "https://api.github.com/repos/rundeck/rundeck/tags" | jq -r '.[0].name')
+    version=$(echo "$latest_tag" | sed -E 's/^v//')
+    full_version="$version-$(date +"%Y%m%d")"
+
+    if [[ "x$UPDATE_NIX_OLD_VERSION" != "x$full_version" ]]; then
+      download_url="https://packagecloud.io/pagerduty/rundeck/packages/java/org.rundeck/rundeck-$full_version.war/artifacts/rundeck-$full_version.war/download?distro_version_id=167"
+      hash=$(curl -L "$download_url" | nix-hash --flat --type sha256 --base32 - | nix hash to-sri --type sha256)
+      update-source-version "$UPDATE_NIX_ATTR_PATH" "$full_version" "$hash"
+    fi
+  '';
+
   meta = {
     description = "Job scheduler and runbook automation";
     longDescription = ''
