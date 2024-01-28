From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] buildGoModule: find build/test targets with `go list`
Date: Sun, 28 Jan 2024 16:39:07 +0000
Message-ID: <284568.patch.c53e728ffe17@nixpkgs.nixlore.dev>
In-Reply-To: <284568@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568/commits/c53e728ffe171c7f438fcf3cedd60653508fded0
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 49 ++++++++++++++++++++++----------
 1 file changed, 34 insertions(+), 15 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 153b675d48ae..e52f4f1bfb18 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -197,8 +197,10 @@ let
       fi
       exclude+='\)'
 
-      buildGoDir() {
-        local cmd="$1" dir="$2"
+      buildGoDirs() {
+        local cmd="$1"
+        shift
+        local dirs=("$@")
 
         . $TMPDIR/buildFlagsArray
 
@@ -214,7 +216,7 @@ let
         fi
 
         local OUT
-        if ! OUT="$(go $cmd "''${flags[@]}" $dir 2>&1)"; then
+        if ! OUT="$(go $cmd "''${flags[@]}" "''${dirs[@]}" 2>&1)"; then
           if ! echo "$OUT" | grep -qE '(no( buildable| non-test)?|build constraints exclude all) Go (source )?files'; then
             echo "$OUT" >&2
             return 1
@@ -226,13 +228,19 @@ let
         return 0
       }
 
-      getGoDirs() {
-        local type;
-        type="$1"
+      getPackagesToBuild() {
         if [ -n "$subPackages" ]; then
-          echo "$subPackages" | sed "s,\(^\| \),\1./,g"
+          local subpkgs
+          subpkgs=$(echo "$subPackages" | sed "s,\(^\| \),\1./,g")
+          go list \
+              -f '{{ if ne .Module nil }}{{ if .Module.Main }}{{ .Dir }}{{ end }}{{ end }}' \
+              -deps "$subpkgs" | \
+              xargs echo
         else
-          find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort --unique | grep -v "$exclude"
+          # Make Go recurse all packages of the module.
+          go list \
+            -f '{{ .Dir }}' ./... | \
+            xargs echo
         fi
       }
 
@@ -248,10 +256,7 @@ let
       if [ -z "$enableParallelBuilding" ]; then
           export NIX_BUILD_CORES=1
       fi
-      for pkg in $(getGoDirs ""); do
-        echo "Building subPackage $pkg"
-        buildGoDir install "$pkg"
-      done
+      buildGoDirs install $(getPackagesToBuild)"
     '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
       # normalize cross-compiled builds w.r.t. native builds
       (
@@ -273,9 +278,23 @@ let
       # We do not set trimpath for tests, in case they reference test assets
       export GOFLAGS=''${GOFLAGS//-trimpath/}
 
-      for pkg in $(getGoDirs test); do
-        buildGoDir test "$pkg"
-      done
+      getPackagesToTest() {
+        if [ -n "$subPackages" ]; then
+          # Find all packages belonging to this Go module that are dependencies
+          # of the targeted subPackages.
+          go list \
+              -f '{{ if ne .Module nil }}{{ if .Module.Main }}{{ .Dir }}{{ end }}{{ end }}' \
+              -deps "$subPackages" | \
+              xargs echo
+        else
+          # Make Go recurse all packages of the module.
+          go list \
+            -f '{{ .Dir }}' ./... | \
+            xargs echo
+        fi
+      }
+
+      buildGoDirs test $(getPackagesToTest)
 
       runHook postCheck
     '';
