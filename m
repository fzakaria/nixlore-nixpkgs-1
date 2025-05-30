From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/74] cpm-cmake: fix <NAME>_FOUND not propagating from find_package resolution
Date: Fri, 30 May 2025 06:59:45 +0000
Message-ID: <412266.patch.3bead2af21f7@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/3bead2af21f7d761f0ef85299b8f00c2f2f0cdfb
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When CPM_USE_LOCAL_PACKAGES/CPM_LOCAL_PACKAGES_ONLY resolves a
CPMAddPackage call via find_package instead of fetching, it never
forwarded <name>_FOUND back to the calling scope (only
_SOURCE_DIR/_BINARY_DIR/_ADDED were forwarded), so projects that check
<name>_FOUND after CPMAddPackage to distinguish "found on the system"
from "built by CPM" would see it unset even though CPM did find and
use the real package.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../cp/cpm-cmake/forward-found-variable.patch | 28 +++++++++++++++++++
 pkgs/by-name/cp/cpm-cmake/package.nix         | 13 +++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/cp/cpm-cmake/forward-found-variable.patch

diff --git a/pkgs/by-name/cp/cpm-cmake/forward-found-variable.patch b/pkgs/by-name/cp/cpm-cmake/forward-found-variable.patch
new file mode 100644
index 000000000000..315dbcad5b50
--- /dev/null
+++ b/pkgs/by-name/cp/cpm-cmake/forward-found-variable.patch
@@ -0,0 +1,28 @@
+diff --git a/cmake/CPM.cmake b/cmake/CPM.cmake
+index 1111111..2222222 100644
+--- a/cmake/CPM.cmake
++++ b/cmake/CPM.cmake
+@@ -313,6 +313,10 @@
+     endif()
+     cpm_message(STATUS "${CPM_INDENT} Using local package ${CPM_ARGS_NAME}@${VERSION}")
+     CPMRegisterPackage(${CPM_ARGS_NAME} "${VERSION}")
++    set(${CPM_ARGS_NAME}_FOUND
++        YES
++        PARENT_SCOPE
++    )
+     set(CPM_PACKAGE_FOUND
+         YES
+         PARENT_SCOPE
+@@ -1041,6 +1045,12 @@
+ 
+ # export variables available to the caller to the parent scope expects ${CPM_ARGS_NAME} to be set
+ macro(cpm_export_variables name)
++  if(DEFINED ${name}_FOUND)
++    set(${name}_FOUND
++        "${${name}_FOUND}"
++        PARENT_SCOPE
++    )
++  endif()
+   set(${name}_SOURCE_DIR
+       "${${name}_SOURCE_DIR}"
+       PARENT_SCOPE
diff --git a/pkgs/by-name/cp/cpm-cmake/package.nix b/pkgs/by-name/cp/cpm-cmake/package.nix
index 7b755ee16a86..302435434380 100644
--- a/pkgs/by-name/cp/cpm-cmake/package.nix
+++ b/pkgs/by-name/cp/cpm-cmake/package.nix
@@ -19,6 +19,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-ZmGM2UziK3zB4uszfJYhYvJGSDD7aF+F32yi+1ETebU=";
   };
 
+  patches = [
+    # When CPM_USE_LOCAL_PACKAGES/CPM_LOCAL_PACKAGES_ONLY resolves a
+    # CPMAddPackage call via find_package instead of fetching, it never
+    # forwards <name>_FOUND back to the calling scope (only
+    # _SOURCE_DIR/_BINARY_DIR/_ADDED) - so any project that itself checks
+    # <name>_FOUND after CPMAddPackage (a common, documented idiom for
+    # distinguishing "found on the system" from "built by CPM") sees it as
+    # unset even though CPM did find and use the real package. Confirmed
+    # against upstream's latest release (v0.43.2); not specific to this
+    # nixpkgs packaging. TODO: Upstream.
+    ./forward-found-variable.patch
+  ];
+
   postPatch = ''
     substituteInPlace cmake/CPM.cmake \
       --replace-fail "set(CURRENT_CPM_VERSION 1.0.0-development-version)" "set(CURRENT_CPM_VERSION ${finalAttrs.version})"
