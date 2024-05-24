From: "Harrison Katz" <hkatz@ngrok.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Make ec2-metadata-fetcher ipv6 aware
Date: Fri, 24 May 2024 23:46:35 +0000
Message-ID: <314427.patch.01566e6ca06e@nixpkgs.nixlore.dev>
In-Reply-To: <314427@nixpkgs.nixlore.dev>
References: <314427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314427/commits/01566e6ca06e8a37c3634e59fcab1ff6ea3c5aa8
X-GitHub-Login: hjkatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/ec2-metadata-fetcher.sh    | 92 +++++++++++++++----
 1 file changed, 74 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
index 143b70797306..d66304345c61 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
@@ -2,20 +2,74 @@ metaDir=/etc/ec2-metadata
 mkdir -m 0755 -p "$metaDir"
 rm -f "$metaDir/*"
 
+# See: https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-metadata-v2-how-it-works.html
+imds_ipv4_addr="169.254.169.254"
+imds_ipv6_addr="[fd00:ec2::254]"
+
+# modified by get_imds_token()
+IMDS_USE_IPV6=false
+
+# formats the URL for the IMDSv2 service
+# based on connectivity to ipv4 vs ipv6
+imds_url() {
+    # replace path's leading slash with nothing
+    path=$(echo "$@" | sed 's|^/||')
+
+    if [ "$IMDS_USE_IPV6" = true ]; then
+        echo "http://${imds_ipv6_addr}/${path}"
+    else
+        echo "http://${imds_ipv4_addr}/${path}"
+    fi
+}
+
+# tests for both ipv4 and ipv6 connectivity to IMDSv2
+# then retrieves a token and configures the rest of
+# the script to use whichever address was available
 get_imds_token() {
-  # retry-delay of 1 selected to give the system a second to get going,
-  # but not add a lot to the bootup time
-  curl \
-    --silent \
-    --show-error \
-    --retry 5 \
-    --retry-delay 1 \
-    --retry-connrefused \
-    --fail \
-    -X PUT \
-    --connect-timeout 1 \
-    -H "X-aws-ec2-metadata-token-ttl-seconds: 600" \
-    http://169.254.169.254/latest/api/token
+  # use a longer retry time to test for both ipv4 and ipv6 connectivity
+  token=""
+
+  # first test ipv4
+  token=$(
+    curl \
+      --silent \
+      --globoff \
+      --show-error \
+      --retry 10 \
+      --retry-delay 1 \
+      --retry-connrefused \
+      --fail \
+      -X PUT \
+      --connect-timeout 1 \
+      -H "X-aws-ec2-metadata-token-ttl-seconds: 600" \
+      http://$imds_ipv4_addr/latest/api/token
+  )
+
+  if [ "x$token" == "x" ]; then
+    # ipv4 failed, try ipv6
+    IMDS_USE_IPV6=true
+    token=$(
+      curl \
+        --silent \
+        --globoff \
+        --show-error \
+        --retry 10 \
+        --retry-delay 1 \
+        --retry-connrefused \
+        --fail \
+        -X PUT \
+        --connect-timeout 1 \
+        -H "X-aws-ec2-metadata-token-ttl-seconds: 600" \
+        http://$imds_ipv6_addr/latest/api/token
+    )
+  fi
+
+  if [ "x$token" == "x" ]; then
+    # indicate failure
+    return 1
+  fi
+
+  echo "$token"
 }
 
 preflight_imds_token() {
@@ -23,6 +77,7 @@ preflight_imds_token() {
   # but not add a lot to the bootup time
   curl \
     --silent \
+    --globoff \
     --show-error \
     --retry 5 \
     --retry-delay 1 \
@@ -31,7 +86,7 @@ preflight_imds_token() {
     --connect-timeout 1 \
     -H "X-aws-ec2-metadata-token: $IMDS_TOKEN" \
     -o /dev/null \
-    http://169.254.169.254/1.0/meta-data/instance-id
+    $(imds_url /latest/meta-data/instance-id)
 }
 
 try=1
@@ -72,6 +127,7 @@ get_imds() {
   # || true to allow the script to continue even when encountering a 404
   curl \
       --silent \
+      --globoff \
       --show-error \
       --retry 3 \
       --retry-delay 1 \
@@ -81,7 +137,7 @@ get_imds() {
       "$@" || true
 }
 
-get_imds -o "$metaDir/ami-manifest-path" http://169.254.169.254/1.0/meta-data/ami-manifest-path
-(umask 077 && get_imds -o "$metaDir/user-data" http://169.254.169.254/1.0/user-data)
-get_imds -o "$metaDir/hostname" http://169.254.169.254/1.0/meta-data/hostname
-get_imds -o "$metaDir/public-keys-0-openssh-key" http://169.254.169.254/1.0/meta-data/public-keys/0/openssh-key
+get_imds -o "$metaDir/ami-manifest-path" $(imds_url /latest/meta-data/ami-manifest-path)
+(umask 077 && get_imds -o "$metaDir/user-data" $(imds_url /latest/user-data))
+get_imds -o "$metaDir/hostname" $(imds_url /latest/meta-data/hostname)
+get_imds -o "$metaDir/public-keys-0-openssh-key" $(imds_url /latest/meta-data/public-keys/0/openssh-key)
