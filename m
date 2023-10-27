From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/48] qt5.*: fix hooks with __structuredAttrs
Date: Fri, 27 Oct 2023 11:34:36 +0000
Message-ID: <263773.patch.c1a0395b007b@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/c1a0395b007b7b3fb6dd7db5c96edd6156e62a95
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/hooks/move-qt-dev-tools.sh | 34 ++++++++++---------
 .../libraries/qt-5/hooks/qmake-hook.sh        |  4 ++-
 .../libraries/qt-5/modules/qtbase.nix         |  8 ++---
 3 files changed, 25 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/move-qt-dev-tools.sh b/pkgs/development/libraries/qt-5/hooks/move-qt-dev-tools.sh
index 85489c85105b..e94470142ff8 100644
--- a/pkgs/development/libraries/qt-5/hooks/move-qt-dev-tools.sh
+++ b/pkgs/development/libraries/qt-5/hooks/move-qt-dev-tools.sh
@@ -10,25 +10,27 @@ updateToolPath() {
 }
 
 moveQtDevTools() {
-    if [ -n "$devTools" ]; then
-        for tool in $devTools; do
-            moveToOutput "$tool" "${!outputDev}"
-        done
+    if [ -z "$__structuredAttrs" ]; then
+        devTools=(${devTools[*]})
+    fi
+
+    for tool in "${devTools[@]}"; do
+        moveToOutput "$tool" "${!outputDev}"
+    done
 
-        if [ -d "${!outputDev}/mkspecs" ]; then
-            find "${!outputDev}/mkspecs" -name '*.pr?' | while read pr_; do
-                for tool in $devTools; do
-                    updateToolPath "$tool" "$pr_"
-                done
+    if [ -d "${!outputDev}/mkspecs" ]; then
+        find "${!outputDev}/mkspecs" -name '*.pr?' | while read pr_; do
+            for tool in "${devTools[@]}"; do
+                updateToolPath "$tool" "$pr_"
             done
-        fi
+        done
+    fi
 
-        if [ -d "${!outputDev}/lib/cmake" ]; then
-            find "${!outputDev}/lib/cmake" -name '*.cmake' | while read cmake; do
-                for tool in $devTools; do
-                    updateToolPath "$tool" "$cmake"
-                done
+    if [ -d "${!outputDev}/lib/cmake" ]; then
+        find "${!outputDev}/lib/cmake" -name '*.cmake' | while read cmake; do
+            for tool in "${devTools[@]}"; do
+                updateToolPath "$tool" "$cmake"
             done
-        fi
+        done
     fi
 }
diff --git a/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh b/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh
index 56607df6b4b9..229bebb8fc6d 100644
--- a/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh
@@ -1,6 +1,8 @@
 . @fix_qmake_libtool@
 
-qmakeFlags=( ${qmakeFlags-} )
+if [ -z "$__structuredAttrs" ]; then
+    qmakeFlags=( ${qmakeFlags-} )
+fi
 
 qmakePrePhase() {
     qmakeFlags_orig=( "${qmakeFlags[@]}" )
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 5ebdf27c0806..0e458d5dbb15 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -139,10 +139,6 @@ stdenv.mkDerivation (finalAttrs: {
     ''
   );
 
-  qtPluginPrefix = "lib/qt-${qtCompatVersion}/plugins";
-  qtQmlPrefix = "lib/qt-${qtCompatVersion}/qml";
-  qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
-
   setOutputFlags = false;
   prefixKey = "-prefix ";
 
@@ -207,6 +203,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     fix_qt_builtin_paths = ../hooks/fix-qt-builtin-paths.sh;
     fix_qt_module_paths = ../hooks/fix-qt-module-paths.sh;
+
+    qtPluginPrefix = "lib/qt-${qtCompatVersion}/plugins";
+    qtQmlPrefix = "lib/qt-${qtCompatVersion}/qml";
+    qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
   };
 
   preHook = ''
