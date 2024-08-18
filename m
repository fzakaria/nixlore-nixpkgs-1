From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: setup-hook.sh: unify indentation
Date: Sun, 18 Aug 2024 21:03:09 +0000
Message-ID: <335679.patch.468cfccb0cd9@nixpkgs.nixlore.dev>
In-Reply-To: <335679@nixpkgs.nixlore.dev>
References: <335679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335679/commits/468cfccb0cd92f9a48dac88cfea5c0168664a7fa
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/setup-hook.sh | 64 ++++++++++++++---------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index 7ceb24227857..0bb0426bca82 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -150,38 +150,38 @@ fi
 
 addEnvHooks "$targetOffset" addCMakeParams
 
-makeCmakeFindLibs(){
-  isystem_seen=
-  iframework_seen=
-  for flag in ${NIX_CFLAGS_COMPILE-} ${NIX_LDFLAGS-}; do
-    if test -n "$isystem_seen" && test -d "$flag"; then
-      isystem_seen=
-      addToSearchPath CMAKE_INCLUDE_PATH "${flag}"
-    elif test -n "$iframework_seen" && test -d "$flag"; then
-      iframework_seen=
-      addToSearchPath CMAKE_FRAMEWORK_PATH "${flag}"
-    else
-      isystem_seen=
-      iframework_seen=
-      case $flag in
-        -I*)
-          addToSearchPath CMAKE_INCLUDE_PATH "${flag:2}"
-          ;;
-        -L*)
-          addToSearchPath CMAKE_LIBRARY_PATH "${flag:2}"
-          ;;
-        -F*)
-          addToSearchPath CMAKE_FRAMEWORK_PATH "${flag:2}"
-          ;;
-        -isystem)
-          isystem_seen=1
-          ;;
-        -iframework)
-          iframework_seen=1
-          ;;
-      esac
-    fi
-  done
+makeCmakeFindLibs() {
+    isystem_seen=
+    iframework_seen=
+    for flag in ${NIX_CFLAGS_COMPILE-} ${NIX_LDFLAGS-}; do
+        if test -n "$isystem_seen" && test -d "$flag"; then
+            isystem_seen=
+            addToSearchPath CMAKE_INCLUDE_PATH "${flag}"
+        elif test -n "$iframework_seen" && test -d "$flag"; then
+            iframework_seen=
+            addToSearchPath CMAKE_FRAMEWORK_PATH "${flag}"
+        else
+            isystem_seen=
+            iframework_seen=
+            case $flag in
+            -I*)
+                addToSearchPath CMAKE_INCLUDE_PATH "${flag:2}"
+                ;;
+            -L*)
+                addToSearchPath CMAKE_LIBRARY_PATH "${flag:2}"
+                ;;
+            -F*)
+                addToSearchPath CMAKE_FRAMEWORK_PATH "${flag:2}"
+                ;;
+            -isystem)
+                isystem_seen=1
+                ;;
+            -iframework)
+                iframework_seen=1
+                ;;
+            esac
+        fi
+    done
 }
 
 # not using setupHook, because it could be a setupHook adding additional
