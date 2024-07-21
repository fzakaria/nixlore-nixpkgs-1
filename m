From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] ngrok: format update.sh
Date: Sun, 21 Jul 2024 12:29:49 +0000
Message-ID: <328897.patch.c761fba97464@nixpkgs.nixlore.dev>
In-Reply-To: <328897@nixpkgs.nixlore.dev>
References: <328897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328897/commits/c761fba97464efcd7bcff02020a71f2893938f55
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/update.sh | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ng/ngrok/update.sh b/pkgs/by-name/ng/ngrok/update.sh
index a65bd80c9456..c45bb1d3bdc4 100755
--- a/pkgs/by-name/ng/ngrok/update.sh
+++ b/pkgs/by-name/ng/ngrok/update.sh
@@ -1,21 +1,19 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -p xh
-#!nix-shell -p jq
-#!nix-shell -i bash
+#!nix-shell -i bash -p jq xh
 
 set -eu -o pipefail
 
 get_download_info() {
     xh --json \
-         https://update.equinox.io/check \
-         'Accept:application/json; q=1; version=1; charset=utf-8' \
-         'Content-Type:application/json; charset=utf-8' \
-         app_id=app_c3U4eZcDbjV \
-         channel=stable \
-         os="$1" \
-         goarm= \
-         arch="$2" \
-    | jq --arg sys "$1-$2" '{
+        https://update.equinox.io/check \
+        'Accept:application/json; q=1; version=1; charset=utf-8' \
+        'Content-Type:application/json; charset=utf-8' \
+        app_id=app_c3U4eZcDbjV \
+        channel=stable \
+        os="$1" \
+        goarm= \
+        arch="$2" |
+        jq --arg sys "$1-$2" '{
         sys: $sys,
         url: .download_url,
         sha256: .checksum,
@@ -31,4 +29,4 @@ get_download_info() {
     get_download_info darwin amd64
     get_download_info darwin arm64
 ) | jq --slurp 'map ({ (.sys): . }) | add' \
-    > pkgs/by-name/ng/ngrok/versions.json
+    >pkgs/by-name/ng/ngrok/versions.json
