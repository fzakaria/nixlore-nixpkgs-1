From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] versionCheckHook: consider `NIX_MAIN_PROGRAM` as a fallback for `versionCheckProgram`
Date: Sat, 31 May 2025 21:36:40 +0000
Message-ID: <412768.patch.1b92d2f28270@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768/commits/1b92d2f2827098a825c5e1aab0b769505eb3c15a
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should `versionCheckProgram` not be specified, the hook now first defaults to
`$outputBin/bin/$NIX_MAIN_PROGRAM` before considering `$outputBin/bin/$pname`.
Falling back to $pname will also emit a warning now, similar to that of
`lib.getExe`.
---
 pkgs/by-name/ve/versionCheckHook/hook.sh | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
index ac4605640b70..26ebf294c37f 100644
--- a/pkgs/by-name/ve/versionCheckHook/hook.sh
+++ b/pkgs/by-name/ve/versionCheckHook/hook.sh
@@ -38,18 +38,19 @@ versionCheckHook(){
     : "${versionCheckKeepEnvironment:=}"
 
     local cmdProgram cmdArg echoPrefix
-    if [[ -z "${versionCheckProgram-}" ]]; then
-        if [[ -z "${pname-}" ]]; then
-            echo "both \$pname and \$versionCheckProgram are empty, so" \
-                "we don't know which program to run the versionCheckPhase" \
-                "upon" >&2
-            exit 2
-        else
-            cmdProgram="${!outputBin}/bin/$pname"
-        fi
-    else
+    if [[ ! -z "${versionCheckProgram-}" ]]; then
         cmdProgram="$versionCheckProgram"
+    elif [[ ! -z "${NIX_MAIN_PROGRAM-}" ]]; then
+        cmdProgram="${!outputBin}/bin/${NIX_MAIN_PROGRAM}"
+    elif [[ ! -z "${pname-}" ]]; then
+        cmdProgram="${!outputBin}/bin/${pname}"
+    else
+        echo "versionCheckHook: \$NIX_MAIN_PROGRAM, \$versionCheckProgram and \$pname are all empty, so" \
+            "we don't know how to run the versionCheckPhase." \
+            "To fix this, set one of \`meta.mainProgram\` or \`versionCheckProgram\`." >&2
+        exit 2
     fi
+
     if [[ ! -x "$cmdProgram" ]]; then
         echo "versionCheckHook: $cmdProgram was not found, or is not an executable" >&2
         exit 2
