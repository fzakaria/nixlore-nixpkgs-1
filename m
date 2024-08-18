From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cmake: setup-hook.sh: split parseShareDocName
Date: Sun, 18 Aug 2024 21:34:57 +0000
Message-ID: <335682.patch.ebafc197ccfb@nixpkgs.nixlore.dev>
In-Reply-To: <335682@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682/commits/ebafc197ccfb5ba4d7169a069a2b4a53e7b21bbb
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/setup-hook.sh | 44 ++++++++++++++++-------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index 94453e7118b3..ec796ca0abf2 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -14,6 +14,26 @@ fixCmakeFiles() {
         done
 }
 
+# The docdir flag needs to include PROJECT_NAME as per GNU guidelines,
+# try to extract it from CMakeLists.txt.
+parseShareDocName() {
+    local cmakeLists="$cmakeDir/CMakeLists.txt"
+    if [[ -f "$cmakeLists" ]]; then
+        local shareDocName
+        shareDocName="$(grep --only-matching --perl-regexp --ignore-case '\bproject\s*\(\s*"?\K([^[:space:]")]+)' <"$cmakeLists" | head -n1)"
+    fi
+    # The argument sometimes contains garbage or variable interpolation.
+    # When that is the case, let’s fall back to the derivation name.
+    if [[ -z "$shareDocName" ]] || echo "$shareDocName" | grep -q '[^a-zA-Z0-9_+-]'; then
+        if [[ -n "${pname-}" ]]; then
+            shareDocName="$pname"
+        else
+            shareDocName="$(echo "$name" | sed 's/-[^a-zA-Z].*//')"
+        fi
+    fi
+    echo "$shareDocName"
+}
+
 cmakeConfigurePhase() {
     runHook preConfigure
 
@@ -39,24 +59,6 @@ cmakeConfigurePhase() {
 
     declare -ga cmakeDefaultFlags=()
 
-    # The docdir flag needs to include PROJECT_NAME as per GNU guidelines,
-    # try to extract it from CMakeLists.txt.
-    if [[ -z "$shareDocName" ]]; then
-        local cmakeLists="${cmakeDir}/CMakeLists.txt"
-        if [[ -f "$cmakeLists" ]]; then
-            local shareDocName="$(grep --only-matching --perl-regexp --ignore-case '\bproject\s*\(\s*"?\K([^[:space:]")]+)' <"$cmakeLists" | head -n1)"
-        fi
-        # The argument sometimes contains garbage or variable interpolation.
-        # When that is the case, let’s fall back to the derivation name.
-        if [[ -z "$shareDocName" ]] || echo "$shareDocName" | grep -q '[^a-zA-Z0-9_+-]'; then
-            if [[ -n "${pname-}" ]]; then
-                shareDocName="$pname"
-            else
-                shareDocName="$(echo "$name" | sed 's/-[^a-zA-Z].*//')"
-            fi
-        fi
-    fi
-
     cmakeDefaultFlags+=(
         # We should set the proper `CMAKE_SYSTEM_NAME`.
         # http://www.cmake.org/Wiki/CMake_Cross_Compiling
@@ -94,7 +96,6 @@ cmakeConfigurePhase() {
         "-DCMAKE_INSTALL_INCLUDEDIR=${!outputInclude}/include"
         "-DCMAKE_INSTALL_MANDIR=${!outputMan}/share/man"
         "-DCMAKE_INSTALL_INFODIR=${!outputInfo}/share/info"
-        "-DCMAKE_INSTALL_DOCDIR=${!outputDoc}/share/doc/${shareDocName}"
         "-DCMAKE_INSTALL_LIBDIR=${!outputLib}/lib"
         "-DCMAKE_INSTALL_LIBEXECDIR=${!outputLib}/libexec"
         "-DCMAKE_INSTALL_LOCALEDIR=${!outputLib}/share/locale"
@@ -123,6 +124,11 @@ cmakeConfigurePhase() {
         cmakeDefaultFlags+=("-GNinja")
     fi
 
+    if [[ -z "${shareDocName-}" ]]; then
+        local shareDocName=$(parseShareDocName)
+    fi
+    cmakeDefaultFlags+=("-DCMAKE_INSTALL_DOCDIR=${!outputDoc}/share/doc/${shareDocName}")
+
     local flagsArray=()
     concatTo flagsArray cmakeDefaultFlags cmakeFlags cmakeFlagsArray
 
