From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] kdePackages.mkKdeDerivation: support building Python bindings
Date: Thu, 15 May 2025 17:00:15 +0000
Message-ID: <407400.patch.a91bea325e03@nixpkgs.nixlore.dev>
In-Reply-To: <407400@nixpkgs.nixlore.dev>
References: <407400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407400/commits/a91bea325e03283207a6ac50501b3b131e9adaa6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The exact incantations to appease ECM are arcane enough,
so let's abstract them somewhere nice. This should cover
most frameworks, except ones that depend on other frameworks,
which requires a Shiboken wrapper to inject the right -T flags.
---
 pkgs/kde/lib/mk-kde-derivation.nix | 39 ++++++++++++++++++++++--------
 pkgs/kde/lib/move-dev-hook.sh      | 11 ---------
 pkgs/kde/lib/move-outputs-hook.sh  | 18 ++++++++++++++
 3 files changed, 47 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/kde/lib/move-dev-hook.sh
 create mode 100644 pkgs/kde/lib/move-outputs-hook.sh

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index bba43b3bc411..63ed89d3a29b 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -6,6 +6,8 @@ self:
   cmake,
   ninja,
   qt6,
+  python3,
+  python3Packages,
 }:
 let
   dependencies = (lib.importJSON ../generated/dependencies.json).dependencies;
@@ -73,7 +75,7 @@ let
       None = null;
     };
 
-  moveDevHook = makeSetupHook { name = "kf6-move-dev-hook"; } ./move-dev-hook.sh;
+  moveOutputsHook = makeSetupHook { name = "kf6-move-outputs-hook"; } ./move-outputs-hook.sh;
 in
 {
   pname,
@@ -84,6 +86,7 @@ in
   extraPropagatedBuildInputs ? [ ],
   extraCmakeFlags ? [ ],
   excludeDependencies ? [ ],
+  hasPythonBindings ? false,
   ...
 }@args:
 let
@@ -119,15 +122,30 @@ let
       "out"
       "dev"
       "devtools"
-    ];
-
-    nativeBuildInputs = [
-      cmake
-      ninja
-      qt6.wrapQtAppsHook
-      moveDevHook
-    ] ++ extraNativeBuildInputs;
-    buildInputs = [ qt6.qtbase ] ++ extraBuildInputs;
+    ] ++ lib.optionals hasPythonBindings [ "python" ];
+
+    nativeBuildInputs =
+      [
+        cmake
+        ninja
+        qt6.wrapQtAppsHook
+        moveOutputsHook
+      ]
+      ++ lib.optionals hasPythonBindings [
+        python3Packages.shiboken6
+        (python3.withPackages (ps: [
+          ps.build
+          ps.setuptools
+        ]))
+      ]
+      ++ extraNativeBuildInputs;
+
+    buildInputs =
+      [ qt6.qtbase ]
+      ++ lib.optionals hasPythonBindings [
+        python3Packages.pyside6
+      ]
+      ++ extraBuildInputs;
 
     # FIXME: figure out what to propagate here
     propagatedBuildInputs = deps ++ extraPropagatedBuildInputs;
@@ -147,6 +165,7 @@ let
     "extraPropagatedBuildInputs"
     "extraCmakeFlags"
     "excludeDependencies"
+    "hasPythonBindings"
     "meta"
   ];
 
diff --git a/pkgs/kde/lib/move-dev-hook.sh b/pkgs/kde/lib/move-dev-hook.sh
deleted file mode 100644
index a49cb91d22f3..000000000000
--- a/pkgs/kde/lib/move-dev-hook.sh
+++ /dev/null
@@ -1,11 +0,0 @@
-# shellcheck shell=bash
-# shellcheck disable=SC2154
-
-moveKF6DevTools() {
-    if [ -n "$devtools" ]; then
-        mkdir -p "$devtools"
-        moveToOutput "${qtPluginPrefix}/designer" "$devtools"
-    fi
-}
-
-postInstallHooks+=('moveKF6DevTools')
diff --git a/pkgs/kde/lib/move-outputs-hook.sh b/pkgs/kde/lib/move-outputs-hook.sh
new file mode 100644
index 000000000000..322241da1406
--- /dev/null
+++ b/pkgs/kde/lib/move-outputs-hook.sh
@@ -0,0 +1,18 @@
+# shellcheck shell=bash
+# shellcheck disable=SC2154
+
+moveKF6Outputs() {
+    if [ -n "$devtools" ]; then
+        mkdir -p "$devtools"
+        moveToOutput "${qtPluginPrefix}/designer" "$devtools"
+    fi
+
+    if [ -n "$python" ]; then
+        mkdir -p "$python"
+        moveToOutput 'lib/python*' "$python"
+        moveToOutput 'share/PySide6' "$python"
+        moveToOutput 'include/PySide6' "$python"
+    fi
+}
+
+postInstallHooks+=('moveKF6Outputs')
