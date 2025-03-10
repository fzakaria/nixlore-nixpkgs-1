From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv setup: Ensure each pkg's deps are processed first This would be changing from a "preorder traversal" to a "postorder traversal".
Date: Mon, 10 Mar 2025 18:02:38 +0000
Message-ID: <388767.patch.493c32e53b80@nixpkgs.nixlore.dev>
In-Reply-To: <388767@nixpkgs.nixlore.dev>
References: <388767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388767/commits/493c32e53b805044b02df28e8b7e9dc93102da93
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to *prepend* to `_PATH` now so that shallower entries take
priority. Other appends that should be prepends will be fixed in the
following commits.

Co-authored-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/stdenv/generic/setup.sh | 46 +++++++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 16 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 89a905448d42..d22438f4c040 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -340,6 +340,24 @@ trap "exitHandler" EXIT
 # Helper functions.
 
 
+prependToSearchPathWithCustomDelimiter() {
+    if (($# != 3)); then
+        nixErrorLog "wrong number of arguments (expected 3 but got $#)"
+        exit 1
+    fi
+    local -r delimiter="$1"
+    local -nr varName="$2"
+    local -r dir="$3"
+    if [[ -d "$dir" && "${varName:+${delimiter}${varName}${delimiter}}" \
+          != *"${delimiter}${dir}${delimiter}"* ]]; then
+        export "${!varName}=${dir}${varName:+${delimiter}${varName}}"
+    fi
+}
+
+prependToSearchPath() {
+    prependToSearchPathWithCustomDelimiter ":" "$@"
+}
+
 appendToSearchPathWithCustomDelimiter() {
     if (($# != 3)); then
         nixErrorLog "wrong number of arguments (expected 3 but got $#)"
@@ -736,8 +754,6 @@ findInputs() {
     esac
     unset -v varSlice
 
-    eval "$var"'+=("$pkg")'
-
     if ! [ -e "$pkg" ]; then
         echo "build input $pkg does not exist" >&2
         exit 1
@@ -800,6 +816,8 @@ findInputs() {
             done
         done
     done
+
+    eval "$var"'+=("$pkg")'
 }
 
 # The way we handle deps* and *Inputs works with structured attrs
@@ -808,16 +826,19 @@ findInputs() {
 
 # Make sure all are at least defined as empty
 : "${depsBuildBuild=}" "${depsBuildBuildPropagated=}"
-: "${nativeBuildInputs=}" "${propagatedNativeBuildInputs=}" "${defaultNativeBuildInputs=}"
+: "${defaultNativeBuildInputs=}" "${nativeBuildInputs=}" "${propagatedNativeBuildInputs=}"
 : "${depsBuildTarget=}" "${depsBuildTargetPropagated=}"
 : "${depsHostHost=}" "${depsHostHostPropagated=}"
-: "${buildInputs=}" "${propagatedBuildInputs=}" "${defaultBuildInputs=}"
+: "${defaultBuildInputs=}" "${buildInputs=}" "${propagatedBuildInputs=}"
 : "${depsTargetTarget=}" "${depsTargetTargetPropagated=}"
 
+# N.B. In both cases, default dependencies must be processed first, so
+# they are overriden by explicit ones.
+
 for pkg in ${depsBuildBuild[@]} ${depsBuildBuildPropagated[@]}; do
     findInputs "$pkg" -1 -1
 done
-for pkg in ${nativeBuildInputs[@]} ${propagatedNativeBuildInputs[@]}; do
+for pkg in ${defaultNativeBuildInputs[@]} ${nativeBuildInputs[@]} ${propagatedNativeBuildInputs[@]}; do
     findInputs "$pkg" -1  0
 done
 for pkg in ${depsBuildTarget[@]} ${depsBuildTargetPropagated[@]}; do
@@ -826,19 +847,12 @@ done
 for pkg in ${depsHostHost[@]} ${depsHostHostPropagated[@]}; do
     findInputs "$pkg"  0  0
 done
-for pkg in ${buildInputs[@]} ${propagatedBuildInputs[@]} ; do
+for pkg in ${defaultBuildInputs[@]} ${buildInputs[@]} ${propagatedBuildInputs[@]} ; do
     findInputs "$pkg"  0  1
 done
 for pkg in ${depsTargetTarget[@]} ${depsTargetTargetPropagated[@]}; do
     findInputs "$pkg"  1  1
 done
-# Default inputs must be processed last
-for pkg in ${defaultNativeBuildInputs[@]}; do
-    findInputs "$pkg" -1  0
-done
-for pkg in ${defaultBuildInputs[@]}; do
-    findInputs "$pkg"  0  1
-done
 
 # Add package to the future PATH and run setup hooks
 activatePackage() {
@@ -862,15 +876,15 @@ activatePackage() {
     #
     # TODO(@Ericson2314): Don't special-case native compilation
     if [[ -z "${strictDeps-}" || "$hostOffset" -le -1 ]]; then
-        appendToSearchPath _PATH "$pkg/bin"
+        prependToSearchPath _PATH "$pkg/bin"
     fi
 
     if (( hostOffset <= -1 )); then
-        appendToSearchPath _XDG_DATA_DIRS "$pkg/share"
+        prependToSearchPath _XDG_DATA_DIRS "$pkg/share"
     fi
 
     if [[ "$hostOffset" -eq 0 && -d "$pkg/bin" ]]; then
-        appendToSearchPath _HOST_PATH "$pkg/bin"
+        prependToSearchPath _HOST_PATH "$pkg/bin"
     fi
 
     if [[ -f "$pkg/nix-support/setup-hook" ]]; then
