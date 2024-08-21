From: "Benjamin LeBrun" <17264415+bglebrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Added update script for multiviewer-for-f1
Date: Wed, 21 Aug 2024 04:14:14 +0000
Message-ID: <336246.patch.b0b53565f3a3@nixpkgs.nixlore.dev>
In-Reply-To: <336246@nixpkgs.nixlore.dev>
References: <336246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336246/commits/b0b53565f3a3ccd940bb0102a7ffbb547635e16e
X-GitHub-Login: bglebrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/multiviewer-for-f1/default.nix      | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/applications/video/multiviewer-for-f1/default.nix b/pkgs/applications/video/multiviewer-for-f1/default.nix
index 9078a4dc7ef9..a0c8e858b7db 100644
--- a/pkgs/applications/video/multiviewer-for-f1/default.nix
+++ b/pkgs/applications/video/multiviewer-for-f1/default.nix
@@ -20,6 +20,7 @@
 , nspr
 , nss
 , pango
+, writeScript
 , xorg
 }:
 let
@@ -90,6 +91,27 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = writeScript "update-multiviewer-for-f1" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl common-updater-scripts
+    set -eu -o pipefail
+
+    # Get latest API for packages, store so we only make one request
+    latest=$(curl -s "https://api.multiviewer.app/api/v1/releases/latest/")
+
+    # From the downloaded JSON extract the url, version and id
+    link=$(echo $latest | jq -r '.downloads[] | select(.platform=="linux_deb").url')
+    id=$(echo $latest | jq -r '.downloads[] | select(.platform=="linux_deb").id')
+    version=$(echo $latest | jq -r '.version')
+
+    # Pre-calculate package hash
+    hash=$(nix-prefetch-url --type sha256 $link)
+
+    # Update ID and version in source
+    update-source-version ${pname} "$id" --version-key=id
+    update-source-version ${pname} "$version" "$hash" --system=x86_64-linux
+  '';
+
   meta = with lib; {
     description = "Unofficial desktop client for F1 TV®";
     homepage = "https://multiviewer.app";
