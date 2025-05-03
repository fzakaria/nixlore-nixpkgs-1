From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] versionCheckHook: add `versionCheckDontIgnoreEnvironment` parameter
Date: Sat, 03 May 2025 17:30:14 +0000
Message-ID: <403971.patch.a4b5a2ce4a5c@nixpkgs.nixlore.dev>
In-Reply-To: <403971@nixpkgs.nixlore.dev>
References: <403971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403971/commits/a4b5a2ce4a5c6b88cabe1b2d444a5b06d4664ebb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This parameter is set to `true` by default to make sure that the current behaviour of the hook is not altered.
When explicitly set to `false`, the flag `--ignore-environment` will not be added to the `env` command.
---
 pkgs/by-name/ve/versionCheckHook/hook.sh | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
index 88a046b552ee..436032b0a97d 100644
--- a/pkgs/by-name/ve/versionCheckHook/hook.sh
+++ b/pkgs/by-name/ve/versionCheckHook/hook.sh
@@ -1,10 +1,11 @@
 _handleCmdOutput(){
+    local command=("$1" "$2")
     local versionOutput
     versionOutput="$(env \
         --chdir=/ \
-        --argv0="$(basename "$1")" \
-        --ignore-environment \
-        "$@" 2>&1 \
+        --argv0="$(basename "${command[0]}")" \
+        $( [[ -z "$3" || "$3" = "0" ]] && echo --ignore-environment ) \
+        "${command[@]}" 2>&1 \
         | sed -e 's|@storeDir@/[^/ ]*/|{{storeDir}}/|g' \
         || true)"
     if [[ "$versionOutput" =~ "$version" ]]; then
@@ -17,13 +18,16 @@ _handleCmdOutput(){
     # And in anycase we want these to be printed in the build log, useful for
     # debugging, so we print these to stderr.
     echo "$echoPrefix" find version "$version" in the output of the command \
-        "$@" >&2
+        "${command[@]}" >&2
     echo "$versionOutput" >&2
 }
 versionCheckHook(){
     runHook preVersionCheck
     echo Executing versionCheckPhase
 
+    # Enable --ignore-environment by default unless explicitly disabled
+    : "${versionCheckDontIgnoreEnvironment:=0}"
+
     local cmdProgram cmdArg echoPrefix
     if [[ -z "${versionCheckProgram-}" ]]; then
         if [[ -z "${pname-}" ]]; then
@@ -43,14 +47,14 @@ versionCheckHook(){
     fi
     if [[ -z "${versionCheckProgramArg}" ]]; then
         for cmdArg in "--help" "--version"; do
-            echoPrefix="$(_handleCmdOutput "$cmdProgram" "$cmdArg")"
+            echoPrefix="$(_handleCmdOutput "$cmdProgram" "$cmdArg" "$versionCheckDontIgnoreEnvironment")"
             if [[ "$echoPrefix" == "Successfully managed to" ]]; then
                 break
             fi
         done
     else
         cmdArg="$versionCheckProgramArg"
-        echoPrefix="$(_handleCmdOutput "$cmdProgram" "$cmdArg")"
+        echoPrefix="$(_handleCmdOutput "$cmdProgram" "$cmdArg" "$versionCheckDontIgnoreEnvironment")"
     fi
     if [[ "$echoPrefix" == "Did not" ]]; then
         exit 2
