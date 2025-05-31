From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] versionCheckHook: `versionCheckProgram` defaults to `$outputBin/bin/$mainProgram`
Date: Sat, 31 May 2025 21:53:40 +0000
Message-ID: <412771.patch.e348bb66d6af@nixpkgs.nixlore.dev>
In-Reply-To: <412771@nixpkgs.nixlore.dev>
References: <412771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412771/commits/e348bb66d6afe1187a76bcd4843421a5099cf03e
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/versionCheckHook/hook.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
index 88a046b552ee..f8b102f66688 100644
--- a/pkgs/by-name/ve/versionCheckHook/hook.sh
+++ b/pkgs/by-name/ve/versionCheckHook/hook.sh
@@ -26,13 +26,13 @@ versionCheckHook(){
 
     local cmdProgram cmdArg echoPrefix
     if [[ -z "${versionCheckProgram-}" ]]; then
-        if [[ -z "${pname-}" ]]; then
-            echo "both \$pname and \$versionCheckProgram are empty, so" \
+        if [[ -z "${mainProgram-}" ]]; then
+            echo "both \$mainProgram and \$versionCheckProgram are empty, so" \
                 "we don't know which program to run the versionCheckPhase" \
                 "upon" >&2
             exit 2
         else
-            cmdProgram="${!outputBin}/bin/$pname"
+            cmdProgram="${!outputBin}/bin/${mainProgram}"
         fi
     else
         cmdProgram="$versionCheckProgram"
