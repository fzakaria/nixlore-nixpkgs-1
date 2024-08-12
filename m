From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/tests/modules.sh: Add loc <depth> optional parameter
Date: Mon, 12 Aug 2024 11:54:04 +0000
Message-ID: <334117.patch.6fa24da815b7@nixpkgs.nixlore.dev>
In-Reply-To: <334117@nixpkgs.nixlore.dev>
References: <334117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334117/commits/6fa24da815b755e7a521cd7e6808956480af3613
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 7dcfa5231cd1..e7c7f881338b 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -20,10 +20,16 @@ cd "$DIR"/modules
 pass=0
 fail=0
 
-# prints the location of the call of to the function that calls it
+# loc
+#   prints the location of the call of to the function that calls it
+# loc n
+#   prints the location n levels up the call stack
 loc() {
     local caller depth
     depth=1
+    if [[ $# -gt 0 ]]; then
+        depth=$1
+    fi
     # ( lineno fnname file ) of the caller
     caller=( $(caller $depth) )
     echo "${caller[2]}:${caller[0]}"
