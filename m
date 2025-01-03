From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv: rename nixLogWithLevel to _nixLogWithLevel to indicate it is meant to be private
Date: Fri, 03 Jan 2025 23:09:37 +0000
Message-ID: <370742.patch.60749f9cdc92@nixpkgs.nixlore.dev>
In-Reply-To: <370742@nixpkgs.nixlore.dev>
References: <370742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370742/commits/60749f9cdc9204dbecaa7ea56ff1fa584baee566
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 19a836b80b05..3b99861009f6 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -72,7 +72,7 @@ nixLog() {
 
 # Identical to nixLog, but additionally prefixed by the logLevel.
 # NOTE: This function is only every meant to be called from the nix*Log family of functions.
-nixLogWithLevel() {
+_nixLogWithLevel() {
   # Return a value explicitly instead of the implicit return of the last command (result of the test).
   [[ -z ${NIX_LOG_FD-} || ${NIX_DEBUG:-0} -lt ${1:?} ]] && return 0
 
@@ -87,7 +87,7 @@ nixLogWithLevel() {
   6) logLevel=DEBUG ;;
   7) logLevel=VOMIT ;;
   *)
-    echo "nixLogWithLevel: called with invalid log level: ${1:?}" >&"$NIX_LOG_FD"
+    echo "_nixLogWithLevel: called with invalid log level: ${1:?}" >&"$NIX_LOG_FD"
     return 1
     ;;
   esac
@@ -107,49 +107,49 @@ nixLogWithLevel() {
 # All provided arguments are joined with a space then directed to $NIX_LOG_FD, if it's set.
 # Corresponds to `Verbosity::lvlError` in the Nix source.
 nixErrorLog() {
-  nixLogWithLevel 0 "$*"
+  _nixLogWithLevel 0 "$*"
 }
 
 # All provided arguments are joined with a space then directed to $NIX_LOG_FD, if it's set.
 # Corresponds to `Verbosity::lvlWarn` in the Nix source.
 nixWarnLog() {
-  nixLogWithLevel 1 "$*"
+  _nixLogWithLevel 1 "$*"
 }
 
 # All provided arguments are joined with a space then directed to $NIX_LOG_FD, if it's set.
 # Corresponds to `Verbosity::lvlNotice` in the Nix source.
 nixNoticeLog() {
-  nixLogWithLevel 2 "$*"
+  _nixLogWithLevel 2 "$*"
 }
 
 # All provided arguments are joined with a space then directed to $NIX_LOG_FD, if it's set.
 # Corresponds to `Verbosity::lvlInfo` in the Nix source.
 nixInfoLog() {
-  nixLogWithLevel 3 "$*"
+  _nixLogWithLevel 3 "$*"
 }
 
 # All provided arguments are joined with a space then directed to $NIX_LOG_FD, if it's set.
 # Corresponds to `Verbosity::lvlTalkative` in the Nix source.
 nixTalkativeLog() {
-  nixLogWithLevel 4 "$*"
+  _nixLogWithLevel 4 "$*"
 }
 
 # All provided arguments are joined with a space then directed to $NIX_LOG_FD, if it's set.
 # Corresponds to `Verbosity::lvlChatty` in the Nix source.
 nixChattyLog() {
-  nixLogWithLevel 5 "$*"
+  _nixLogWithLevel 5 "$*"
 }
 
 # All provided arguments are joined with a space then directed to $NIX_LOG_FD, if it's set.
 # Corresponds to `Verbosity::lvlDebug` in the Nix source.
 nixDebugLog() {
-  nixLogWithLevel 6 "$*"
+  _nixLogWithLevel 6 "$*"
 }
 
 # All provided arguments are joined with a space then directed to $NIX_LOG_FD, if it's set.
 # Corresponds to `Verbosity::lvlVomit` in the Nix source.
 nixVomitLog() {
-  nixLogWithLevel 7 "$*"
+  _nixLogWithLevel 7 "$*"
 }
 
 # Log a hook, to be run before the hook is actually called.
