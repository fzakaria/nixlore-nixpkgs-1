From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.qtdeclarative: qmllint & qmllsp do not find the QML module
Date: Tue, 27 Aug 2024 03:27:14 +0000
Message-ID: <337502.c2311496132@nixpkgs.nixlore.dev>
In-Reply-To: <337502@nixpkgs.nixlore.dev>
References: <337502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337502#issuecomment-2311496132
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Second thought on this, maybe make it part of qtbase setup hook, and then we only need to make sure `qmllint` and `qmllsp` understands the `NIXPKGS_QT6_QML_IMPORT_PATH` variable. 

```diff
diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
index 5006d6b65530..a2c80b523411 100644
--- a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
@@ -18,36 +18,35 @@ else # Only set up Qt once.
     # Build tools are often confused if QMAKE is unset.
     export QMAKE=@out@/bin/qmake
 
-    export QMAKEPATH=
-
-    export QMAKEMODULES=
-
-    declare -Ag qmakePathSeen=()
-    qmakePathHook() {
-        # Skip this path if we have seen it before.
-        # MUST use 'if' because 'qmakePathSeen[$]' may be unset.
-        if [ -n "${qmakePathSeen[$1]-}" ]; then return; fi
-        qmakePathSeen[$1]=1
-        if [ -d "$1/mkspecs" ]; then
-            QMAKEMODULES="${QMAKEMODULES}${QMAKEMODULES:+:}/mkspecs"
-            QMAKEPATH="${QMAKEPATH}${QMAKEPATH:+:}$1"
+    declare -Ag qtHostPathSeen=()
+    qtHostPathHook() {
+        if [ -n "${qtHostPathSeen[$1]-}" ]; then return; fi
+        qtHostPathSeen[$1]=1
+
+        addToSearchPath QT_ADDITIONAL_PACKAGES_PREFIX_PATH "$1"
+
+        local pluginDir="$1/@qtPluginPrefix@"
+        if [ -d "$pluginDir" ]; then
+            addToSearchPath QT_PLUGIN_PATH "$pluginDir"
         fi
-    }
-    envBuildHostHooks+=(qmakePathHook)
-
-    export QTTOOLSPATH=
-
-    declare -Ag qttoolsPathSeen=()
-    qtToolsHook() {
-        # Skip this path if we have seen it before.
-        # MUST use 'if' because 'qttoolsPathSeen[$]' may be unset.
-        if [ -n "${qttoolsPathSeen[$1]-}" ]; then return; fi
-        qttoolsPathSeen[$1]=1
-        if [ -d "$1/libexec" ]; then
-            QTTOOLSPATH="${QTTOOLSPATH}${QTTOOLSPATH:+:}$1/libexec"
+
+        local qmlDir="$1/@qtQmlPrefix@"
+        if [ -d "$qmlDir" ]; then
+            addToSearchPath NIXPKGS_QT6_QML_IMPORT_PATH "$qmlDir"
+        fi
+
+        local mkspecsDir="$1/mkspecs"
+        if [ -d "$mkspecsDir" ]; then
+            addToSearchPath QMAKEMODULES "$mkspecsDir"
+            addToSearchPath QMAKEPATH "$1"
+        fi
+
+        local libexecDir="$1/libexec"
+        if [ -d "$libexecDir" ]; then
+            addToSearchPath QTTOOLSPATH "$libexecDir"
         fi
     }
-    addEnvHooks "$hostOffset" qtToolsHook
+    addEnvHooks "$hostOffset" qtHostPathHook
 
     postPatchMkspecs() {
         # Prevent this hook from running multiple times
@@ -82,10 +81,4 @@ else # Only set up Qt once.
         fi
     }
     prePhases+=" qtPreHook"
-
-    addQtModulePrefix() {
-        addToSearchPath QT_ADDITIONAL_PACKAGES_PREFIX_PATH $1
-    }
-    addEnvHooks "$hostOffset" addQtModulePrefix
-
 fi
diff --git a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
index 2d858055693c..3b86a9b0d4ec 100644
--- a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
@@ -4,37 +4,13 @@ if [[ -z "${__nix_wrapQtAppsHook-}" ]]; then
     # Inherit arguments given in mkDerivation
     qtWrapperArgs=(${qtWrapperArgs-})
 
-    qtHostPathSeen=()
+    if [ -n "$QT_PLUGIN_PATH" ]; then
+        qtWrapperArgs+=(--prefix QT_PLUGIN_PATH : "$QT_PLUGIN_PATH")
+    fi
 
-    qtUnseenHostPath() {
-        for pkg in "${qtHostPathSeen[@]}"; do
-            if [ "${pkg:?}" == "$1" ]; then
-                return 1
-            fi
-        done
-
-        qtHostPathSeen+=("$1")
-        return 0
-    }
-
-    qtHostPathHook() {
-        qtUnseenHostPath "$1" || return 0
-
-        if ! [ -v qtPluginPrefix ]; then
-            echo "wrapQtAppsHook qtHostPathHook: qtPluginPrefix is unset. hint: add qt6.qtbase to buildInputs"
-        fi
-
-        local pluginDir="$1/${qtPluginPrefix:?}"
-        if [ -d "$pluginDir" ]; then
-            qtWrapperArgs+=(--prefix QT_PLUGIN_PATH : "$pluginDir")
-        fi
-
-        local qmlDir="$1/${qtQmlPrefix:?}"
-        if [ -d "$qmlDir" ]; then
-            qtWrapperArgs+=(--prefix NIXPKGS_QT6_QML_IMPORT_PATH : "$qmlDir")
-        fi
-    }
-    addEnvHooks "$targetOffset" qtHostPathHook
+    if [ -n "$NIXPKGS_QT6_QML_IMPORT_PATH" ]; then
+        qtWrapperArgs+=(--prefix NIXPKGS_QT6_QML_IMPORT_PATH : "$NIXPKGS_QT6_QML_IMPORT_PATH")
+    fi
 
     makeQtWrapper() {
         local original="$1"
```
