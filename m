From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/tests/modules.sh: Report failure source location
Date: Mon, 12 Aug 2024 11:54:02 +0000
Message-ID: <334117.patch.8a6c85d88678@nixpkgs.nixlore.dev>
In-Reply-To: <334117@nixpkgs.nixlore.dev>
References: <334117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334117/commits/8a6c85d88678f53143e63542649e7836d699e9ac
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 280d0b47d574..06713ec3ef67 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -20,6 +20,15 @@ cd "$DIR"/modules
 pass=0
 fail=0
 
+# prints the location of the call of to the function that calls it
+loc() {
+    local caller depth
+    depth=1
+    # ( lineno fnname file ) of the caller
+    caller=( $(caller $depth) )
+    echo "${caller[2]}:${caller[0]}"
+}
+
 evalConfig() {
     local attr=$1
     shift
@@ -42,6 +51,7 @@ checkConfigOutput() {
     if evalConfig "$@" 2>/dev/null | grep -E --silent "$outputContains" ; then
         ((++pass))
     else
+        echo "test failure at $(loc):"
         echo 2>&1 "error: Expected result matching '$outputContains', while evaluating"
         reportFailure "$@"
     fi
@@ -52,12 +62,14 @@ checkConfigError() {
     local err=""
     shift
     if err="$(evalConfig "$@" 2>&1 >/dev/null)"; then
+        echo "test failure at $(loc):"
         echo 2>&1 "error: Expected error code, got exit code 0, while evaluating"
         reportFailure "$@"
     else
         if echo "$err" | grep -zP --silent "$errorContains" ; then
             ((++pass))
         else
+            echo "test failure at $(loc):"
             echo 2>&1 "error: Expected error matching '$errorContains', while evaluating"
             reportFailure "$@"
         fi
