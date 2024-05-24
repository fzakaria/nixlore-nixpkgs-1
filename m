From: "Harrison Katz" <hkatz@ngrok.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Error if IMDS is unavailable
Date: Fri, 24 May 2024 23:46:34 +0000
Message-ID: <314427.patch.6ad77d5271cc@nixpkgs.nixlore.dev>
In-Reply-To: <314427@nixpkgs.nixlore.dev>
References: <314427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314427/commits/6ad77d5271cc5b7993ffab32d71fc3c2540d809d
X-GitHub-Login: hjkatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/virtualisation/ec2-metadata-fetcher.sh  | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
index a8ca6a520acb..143b70797306 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
@@ -44,16 +44,27 @@ done
 
 if [ "x$IMDS_TOKEN" == "x" ]; then
   echo "failed to fetch an IMDS2v token."
+  exit 1
 fi
 
 try=1
+last_exit_code=""
 while [ $try -le 10 ]; do
   echo "(attempt $try/10) validating the EC2 instance metadata service v2 token..."
-  preflight_imds_token && break
+  preflight_imds_token
+  last_exit_code="$?"
+  if [ "$last_exit_code" -eq 0 ]; then
+    break
+  fi
   try=$((try + 1))
   sleep 1
 done
 
+if [ "$last_exit_code" -ne 0 ]; then
+  echo "failed to validate the IMDS2v token."
+  exit 1
+fi
+
 echo "getting EC2 instance metadata..."
 
 get_imds() {
