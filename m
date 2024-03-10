From: "a-n-n-a-l-e-e" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "stdenv: log build hooks as they run"
Date: Sun, 10 Mar 2024 01:36:49 +0000
Message-ID: <294625.patch.cf1a3325008c@nixpkgs.nixlore.dev>
In-Reply-To: <294625@nixpkgs.nixlore.dev>
References: <294625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294625/commits/cf1a3325008cbb8a550d76a763760795cbebf4a1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md |  2 +-
 pkgs/stdenv/generic/setup.sh | 43 ------------------------------------
 2 files changed, 1 insertion(+), 44 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index b7f360639225..a948c6757c4a 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -432,7 +432,7 @@ The propagated equivalent of `depsTargetTarget`. This is prefixed for the same r
 
 #### `NIX_DEBUG` {#var-stdenv-NIX_DEBUG}
 
-A number between 0 and 7 indicating how much information to log. If set to 1 or higher, `stdenv` will print moderate debugging information during the build. In particular, the `gcc` and `ld` wrapper scripts will print out the complete command line passed to the wrapped tools. If set to 2 or higher, multiline build hooks will be printed literally. If set to 6 or higher, the `stdenv` setup script will be run with `set -x` tracing. If set to 7 or higher, the `gcc` and `ld` wrapper scripts will also be run with `set -x` tracing.
+A number between 0 and 7 indicating how much information to log. If set to 1 or higher, `stdenv` will print moderate debugging information during the build. In particular, the `gcc` and `ld` wrapper scripts will print out the complete command line passed to the wrapped tools. If set to 6 or higher, the `stdenv` setup script will be run with `set -x` tracing. If set to 7 or higher, the `gcc` and `ld` wrapper scripts will also be run with `set -x` tracing.
 
 ### Attributes affecting build properties {#attributes-affecting-build-properties}
 
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 35928e08107f..9c918b12f96e 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -50,42 +50,6 @@ getAllOutputNames() {
 ######################################################################
 # Hook handling.
 
-# Log a hook, to be run before the hook is actually called.
-# This only logs explicit hooks; "implicit" hooks, those specified directly
-# in a derivation's arguments, are logged in `_callImplicitHook` instead.
-_logHook() {
-    local hookKind="$1"
-    local hookExpr="$2"
-    shift 2
-
-    if declare -F "$hookExpr" > /dev/null 2>&1; then
-        echo "calling '$hookKind' function hook '$hookExpr'" "$@"
-    elif type -p "$hookExpr" > /dev/null; then
-        echo "sourcing '$hookKind' script hook '$hookExpr'"
-    elif [[ "$hookExpr" != "_callImplicitHook"* ]]; then
-        # Here we have a string hook to eval.
-        # Join lines onto one with literal \n characters unless NIX_DEBUG >= 2.
-        local exprToOutput
-        if (( "${NIX_DEBUG:-0}" >= 2 )); then
-            exprToOutput="$hookExpr"
-        else
-            while IFS= read -r hookExprLine; do
-                # These lines often have indentation,
-                # so let's remove leading whitespace.
-                hookExprLine="${hookExprLine#"${hookExprLine%%[![:space:]]*}"}"
-                # If this line wasn't entirely whitespace,
-                # then add it to our output.
-                if [[ -n "$hookExprLine" ]]; then
-                    exprToOutput+="$hookExprLine\\n "
-                fi
-            done <<< "$hookExpr"
-
-            # And then remove the final, unnecessary, \n
-            exprToOutput="${exprToOutput%%\\n }"
-        fi
-        echo "evaling '$hookKind' string hook '$exprToOutput'"
-    fi
-}
 
 # Run all hooks with the specified name in the order in which they
 # were added, stopping if any fails (returns a non-zero exit
@@ -100,7 +64,6 @@ runHook() {
     # Hack around old bash being bad and thinking empty arrays are
     # undefined.
     for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}; do
-        _logHook "$hookName" "$hook" "$@"
         _eval "$hook" "$@"
     done
 
@@ -118,7 +81,6 @@ runOneHook() {
     local hook ret=1
     # Hack around old bash like above
     for hook in "_callImplicitHook 1 $hookName" ${!hooksSlice+"${!hooksSlice}"}; do
-        _logHook "$hookName" "$hook" "$@"
         if _eval "$hook" "$@"; then
             ret=0
             break
@@ -138,13 +100,10 @@ _callImplicitHook() {
     local def="$1"
     local hookName="$2"
     if declare -F "$hookName" > /dev/null; then
-        echo "calling implicit '$hookName' function hook"
         "$hookName"
     elif type -p "$hookName" > /dev/null; then
-        echo "sourcing implicit '$hookName' script hook"
         source "$hookName"
     elif [ -n "${!hookName:-}" ]; then
-        echo "evaling implicit '$hookName' string hook"
         eval "${!hookName}"
     else
         return "$def"
@@ -685,7 +644,6 @@ activatePackage() {
     (( hostOffset <= targetOffset )) || exit 1
 
     if [ -f "$pkg" ]; then
-        echo "sourcing setup hook '$pkg'"
         source "$pkg"
     fi
 
@@ -709,7 +667,6 @@ activatePackage() {
     fi
 
     if [[ -f "$pkg/nix-support/setup-hook" ]]; then
-        echo "sourcing setup hook '$pkg/nix-support/setuphook'"
         source "$pkg/nix-support/setup-hook"
     fi
 }
