From: "Harrison Katz" <hkatz@ngrok.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Improve the retry attempts
Date: Fri, 24 May 2024 23:46:33 +0000
Message-ID: <314427.patch.4da799e08eeb@nixpkgs.nixlore.dev>
In-Reply-To: <314427@nixpkgs.nixlore.dev>
References: <314427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314427/commits/4da799e08eeba5222d3f5dfaa648104565ba8a2f
X-GitHub-Login: hjkatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/ec2-metadata-fetcher.sh       | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
index 716aff7c22fb..a8ca6a520acb 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
@@ -8,8 +8,9 @@ get_imds_token() {
   curl \
     --silent \
     --show-error \
-    --retry 3 \
+    --retry 5 \
     --retry-delay 1 \
+    --retry-connrefused \
     --fail \
     -X PUT \
     --connect-timeout 1 \
@@ -23,8 +24,9 @@ preflight_imds_token() {
   curl \
     --silent \
     --show-error \
-    --retry 3 \
+    --retry 5 \
     --retry-delay 1 \
+    --retry-connrefused \
     --fail \
     --connect-timeout 1 \
     -H "X-aws-ec2-metadata-token: $IMDS_TOKEN" \
@@ -57,7 +59,15 @@ echo "getting EC2 instance metadata..."
 get_imds() {
   # --fail to avoid populating missing files with 404 HTML response body
   # || true to allow the script to continue even when encountering a 404
-  curl --silent --show-error --fail --header "X-aws-ec2-metadata-token: $IMDS_TOKEN" "$@" || true
+  curl \
+      --silent \
+      --show-error \
+      --retry 3 \
+      --retry-delay 1 \
+      --retry-connrefused \
+      --fail \
+      --header "X-aws-ec2-metadata-token: $IMDS_TOKEN" \
+      "$@" || true
 }
 
 get_imds -o "$metaDir/ami-manifest-path" http://169.254.169.254/1.0/meta-data/ami-manifest-path
