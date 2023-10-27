From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/48] wrapPythonPrograms: fix with __structuredAttrs
Date: Fri, 27 Oct 2023 11:34:29 +0000
Message-ID: <263773.patch.e5fe90b61741@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/e5fe90b617416994800fce0ae5aee2a71fe8c12a
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/wrap.sh | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
index f10ba003432b..6fde31079195 100644
--- a/pkgs/development/interpreters/python/wrap.sh
+++ b/pkgs/development/interpreters/python/wrap.sh
@@ -1,13 +1,18 @@
+if [ -z "$__structuredAttrs" ]; then
+    pythonPath=(${pythonPath[*]})
+fi
+
 # Wrapper around wrapPythonProgramsIn, below. The $pythonPath
 # variable is passed in from the buildPythonPackage function.
 wrapPythonPrograms() {
-    wrapPythonProgramsIn "$out/bin" "$out $pythonPath"
+    local pythonPath=("$out" "${pythonPath[@]}")
+    wrapPythonProgramsIn "$out/bin" "${pythonPath[@]}"
 }
 
 # Builds environment variables like PYTHONPATH and PATH walking through closure
 # of dependencies.
 buildPythonPath() {
-    local pythonPath="$1"
+    local pythonPath=("$@")
     local path
 
     # Create an empty table of python paths (see doc on _addToPythonPath
@@ -18,8 +23,8 @@ buildPythonPath() {
     program_PATH=
     pythonPathsSeen["@pythonHost@"]=1
     addToSearchPath program_PATH @pythonHost@/bin
-    for path in $pythonPath; do
-        _addToPythonPath $path
+    for path in "${pythonPath[@]}"; do
+        _addToPythonPath "$path"
     done
 }
 
@@ -41,10 +46,11 @@ patchPythonScript() {
 # suffix).
 wrapPythonProgramsIn() {
     local dir="$1"
-    local pythonPath="$2"
+    shift
+    local pythonPath=("$@")
     local f
 
-    buildPythonPath "$pythonPath"
+    buildPythonPath "${pythonPath[@]}"
 
     # Find all regular files in the output directory that are executable.
     if [ -d "$dir" ]; then
