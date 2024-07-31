From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] stdenv: only log hooks if $NIX_DEBUG >= 1
Date: Wed, 31 Jul 2024 21:47:58 +0000
Message-ID: <331383.patch.2c4a89c74de2@nixpkgs.nixlore.dev>
In-Reply-To: <331383@nixpkgs.nixlore.dev>
References: <331383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331383/commits/2c4a89c74de2b05b368efac8893dca025327a941
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index c1de5b97d2d6..9ca24341e523 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -55,12 +55,18 @@ nixLog() {
     echo "$@" >&"$NIX_LOG_FD"
 }
 
+# Call `nixLog` if $NIX_DEBUG is set to 1 or more.
+nixLogDebug() {
+    if (( "${NIX_DEBUG:-0}" == 0 )); then return; fi
+    nixLog "$@"
+}
+
 # Log a hook, to be run before the hook is actually called.
 # logging for "implicit" hooks -- the ones specified directly
 # in derivation's arguments -- is done in _callImplicitHook instead.
 _logHook() {
-    # Fast path in case nixLog is no-op.
-    if [[ -z ${NIX_LOG_FD-} ]]; then
+    # Fast path in case nixLog is no-op or NIX_DEBUG is 0 or unset.
+    if [[ -z ${NIX_LOG_FD-} ]] || (( "${NIX_DEBUG:-0}" == 0 )); then
         return
     fi
 
@@ -153,13 +159,13 @@ _callImplicitHook() {
     local def="$1"
     local hookName="$2"
     if declare -F "$hookName" > /dev/null; then
-        nixLog "calling implicit '$hookName' function hook"
+        nixLogDebug "calling implicit '$hookName' function hook"
         "$hookName"
     elif type -p "$hookName" > /dev/null; then
-        nixLog "sourcing implicit '$hookName' script hook"
+        nixLogDebug "sourcing implicit '$hookName' script hook"
         source "$hookName"
     elif [ -n "${!hookName:-}" ]; then
-        nixLog "evaling implicit '$hookName' string hook"
+        nixLogDebug "evaling implicit '$hookName' string hook"
         eval "${!hookName}"
     else
         return "$def"
@@ -705,7 +711,7 @@ activatePackage() {
     (( hostOffset <= targetOffset )) || exit 1
 
     if [ -f "$pkg" ]; then
-        nixLog "sourcing setup hook '$pkg'"
+        nixLogDebug "sourcing setup hook '$pkg'"
         source "$pkg"
     fi
 
@@ -729,7 +735,7 @@ activatePackage() {
     fi
 
     if [[ -f "$pkg/nix-support/setup-hook" ]]; then
-        nixLog "sourcing setup hook '$pkg/nix-support/setup-hook'"
+        nixLogDebug "sourcing setup hook '$pkg/nix-support/setup-hook'"
         source "$pkg/nix-support/setup-hook"
     fi
 }
