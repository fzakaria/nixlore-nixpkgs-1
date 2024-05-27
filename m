From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] skypeforlinux: add updateScript
Date: Mon, 27 May 2024 13:27:05 +0000
Message-ID: <315088.patch.8a570d4dc9ad@nixpkgs.nixlore.dev>
In-Reply-To: <315088@nixpkgs.nixlore.dev>
References: <315088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315088/commits/8a570d4dc9adf735bfa149cb1a7157908cf0fffe
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skypeforlinux/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/by-name/sk/skypeforlinux/package.nix b/pkgs/by-name/sk/skypeforlinux/package.nix
index 698f03392d8e..1182b835cd18 100644
--- a/pkgs/by-name/sk/skypeforlinux/package.nix
+++ b/pkgs/by-name/sk/skypeforlinux/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   squashfsTools,
+  writeScript,
   alsa-lib,
   atk,
   cairo,
@@ -158,6 +159,28 @@ stdenv.mkDerivation {
       --replace-fail 'Exec=/usr/bin/skypeforlinux ' 'Exec=skypeforlinux '
   '';
 
+  passthru.updateScript = writeScript "update-skypeforlinux" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts curl jq
+
+    set -eu -o pipefail
+
+    data=$(curl -H 'X-Ubuntu-Series: 16' \
+      'https://api.snapcraft.io/api/v1/snaps/details/skype?channel=stable&fields=download_sha512,revision,version')
+
+    version=$(jq -r .version <<<"$data")
+
+    if [[ "x$UPDATE_NIX_OLD_VERSION" != "x$version" ]]; then
+
+        revision=$(jq -r .revision <<<"$data")
+        hash=$(nix hash to-sri "sha512:$(jq -r .download_sha512 <<<"$data")")
+
+        update-source-version "$UPDATE_NIX_ATTR_PATH" "$version" "$hash"
+        update-source-version --ignore-same-hash --version-key=revision "$UPDATE_NIX_ATTR_PATH" "$revision" "$hash"
+
+    fi
+  '';
+
   meta = {
     description = "Linux client for Skype";
     homepage = "https://www.skype.com";
