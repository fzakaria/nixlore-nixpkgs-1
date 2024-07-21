From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] ngrok: use xh instead of httpie for updateScript
Date: Sun, 21 Jul 2024 12:29:47 +0000
Message-ID: <328897.patch.72545890845b@nixpkgs.nixlore.dev>
In-Reply-To: <328897@nixpkgs.nixlore.dev>
References: <328897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328897/commits/72545890845b6a5a1b5d5cd156749436aab28d39
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently httpie cannot validate HTTPS certificate due to
https://github.com/NixOS/nixpkgs/issues/94666. xh is an alternative
where this problem does not exist.
---
 pkgs/by-name/ng/ngrok/update.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ng/ngrok/update.sh b/pkgs/by-name/ng/ngrok/update.sh
index ed2d975bee2f..a65bd80c9456 100755
--- a/pkgs/by-name/ng/ngrok/update.sh
+++ b/pkgs/by-name/ng/ngrok/update.sh
@@ -1,20 +1,20 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -p httpie
+#!nix-shell -p xh
 #!nix-shell -p jq
 #!nix-shell -i bash
 
 set -eu -o pipefail
 
 get_download_info() {
-    http --body \
+    xh --json \
          https://update.equinox.io/check \
          'Accept:application/json; q=1; version=1; charset=utf-8' \
          'Content-Type:application/json; charset=utf-8' \
          app_id=app_c3U4eZcDbjV \
          channel=stable \
-         os=$1 \
+         os="$1" \
          goarm= \
-         arch=$2 \
+         arch="$2" \
     | jq --arg sys "$1-$2" '{
         sys: $sys,
         url: .download_url,
@@ -31,4 +31,4 @@ get_download_info() {
     get_download_info darwin amd64
     get_download_info darwin arm64
 ) | jq --slurp 'map ({ (.sys): . }) | add' \
-    > pkgs/tools/networking/ngrok/versions.json
+    > pkgs/by-name/ng/ngrok/versions.json
