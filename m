From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests/modules.sh: Report test case position
Date: Fri, 05 Jul 2024 22:59:38 +0000
Message-ID: <324917.patch.1c818e185c01@nixpkgs.nixlore.dev>
In-Reply-To: <324917@nixpkgs.nixlore.dev>
References: <324917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324917/commits/1c818e185c019f7423093e566fc48f0b6643de0f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Especially useful if your editor has a key sequence for it or
makes it clickable.
---
 lib/tests/modules.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 280d0b47d574..9bd04ebb33b7 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -37,6 +37,7 @@ reportFailure() {
 }
 
 checkConfigOutput() {
+    local callPosition="${callPosition:-${BASH_SOURCE[1]}:${BASH_LINENO[0]}}"
     local outputContains=$1
     shift
     if evalConfig "$@" 2>/dev/null | grep -E --silent "$outputContains" ; then
@@ -44,22 +45,29 @@ checkConfigOutput() {
     else
         echo 2>&1 "error: Expected result matching '$outputContains', while evaluating"
         reportFailure "$@"
+        echo 2>&1 "test case: $callPosition"
+        echo 2>&1
     fi
 }
 
 checkConfigError() {
+    local callPosition="${callPosition:-${BASH_SOURCE[1]}:${BASH_LINENO[0]}}"
     local errorContains=$1
     local err=""
     shift
     if err="$(evalConfig "$@" 2>&1 >/dev/null)"; then
         echo 2>&1 "error: Expected error code, got exit code 0, while evaluating"
         reportFailure "$@"
+        echo 2>&1 "test case: $callPosition"
+        echo 2>&1
     else
         if echo "$err" | grep -zP --silent "$errorContains" ; then
             ((++pass))
         else
             echo 2>&1 "error: Expected error matching '$errorContains', while evaluating"
             reportFailure "$@"
+            echo 2>&1 "test case: $callPosition"
+            echo 2>&1
         fi
     fi
 }
