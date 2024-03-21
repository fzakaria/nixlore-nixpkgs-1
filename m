From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cudaPackages.autoFixElfFiles: elfAddRunpaths shorthand: init
Date: Thu, 21 Mar 2024 00:44:51 +0000
Message-ID: <297590.patch.a725317c923e@nixpkgs.nixlore.dev>
In-Reply-To: <297590@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590/commits/a725317c923e2df6308f499eeb5ecbf9d35d9a25
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.torch-bin: fix lazy nvrtc
---
 .../auto-add-cuda-compat-runpath.sh           | 45 +++++++-----
 .../auto-add-driver-runpath-hook.sh           | 11 +--
 .../setup-hooks/auto-fix-elf-files.sh         | 72 ++++++++++++++++++-
 .../cuda-modules/setup-hooks/extension.nix    |  9 ++-
 4 files changed, 111 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath.sh b/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath.sh
index fc41024f1551..780191ea03f4 100644
--- a/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath.sh
+++ b/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath.sh
@@ -1,27 +1,36 @@
 # shellcheck shell=bash
 # Patch all dynamically linked, ELF files with the CUDA driver (libcuda.so)
 # coming from the cuda_compat package by adding it to the RUNPATH.
+
+[[ -n ${autoAddCudaCompatRunpath_Once-} ]] && return
+declare -g autoAddCudaCompatRunpath_Once=1
+
 echo "Sourcing auto-add-cuda-compat-runpath-hook"
 
-addCudaCompatRunpath() {
-  local libPath
-  local origRpath
+arrayInsertBefore() {
+    local -n arrayRef="$1" # Namerefs, bash >= 4.3:
+    local pattern="$2"
+    local item="$3"
+    shift 3
 
-  if [[ $# -eq 0 ]]; then
-    echo "addCudaCompatRunpath: no library path provided" >&2
-    exit 1
-  elif [[ $# -gt 1 ]]; then
-    echo "addCudaCompatRunpath: too many arguments" >&2
-    exit 1
-  elif [[ "$1" == "" ]]; then
-    echo "addCudaCompatRunpath: empty library path" >&2
-    exit 1
-  else
-    libPath="$1"
-  fi
+    local i
+    local foundMatch=
 
-  origRpath="$(patchelf --print-rpath "$libPath")"
-  patchelf --set-rpath "@libcudaPath@:$origRpath" "$libPath"
+    local -a newArray
+    for i in "${arrayRef[@]}" ; do
+        if [[ "$i" == "$pattern" ]] ; then
+            newArray+=( "$item" )
+            foundMatch=1
+        fi
+        newArray+=( "$i" )
+    done
+    if [[ -z "$foundMatch" ]] ; then
+        newArray+=( "$item" )
+    fi
+    arrayRef=( "${newArray[@]}" )
 }
 
-postFixupHooks+=("autoFixElfFiles addCudaCompatRunpath")
+
+if [[ -n "@libcudaPath@" ]] ; then
+    arrayInsertBefore elfPrependRunpaths "@driverLink@/lib" "@libcudaPath@"
+fi
diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-add-driver-runpath-hook.sh b/pkgs/development/cuda-modules/setup-hooks/auto-add-driver-runpath-hook.sh
index ecff2a032d64..75bff8b76bbe 100644
--- a/pkgs/development/cuda-modules/setup-hooks/auto-add-driver-runpath-hook.sh
+++ b/pkgs/development/cuda-modules/setup-hooks/auto-add-driver-runpath-hook.sh
@@ -1,8 +1,11 @@
 # shellcheck shell=bash
-# Run addDriverRunpath on all dynamically linked ELF files
-echo "Sourcing auto-add-driver-runpath-hook"
+# Equivalent to running addDriverRunpath on all dynamically linked ELF files
+
+[[ -n ${autoAddDriverRunpath_Once-} ]] && return
+declare -g autoAddDriverRunpath_Once=1
+
+echo "Sourcing auto-add-driver-runpath-hook.sh"
 
 if [ -z "${dontUseAutoAddDriverRunpath-}" ]; then
-  echo "Using autoAddDriverRunpath"
-  postFixupHooks+=("autoFixElfFiles addDriverRunpath")
+  elfPrependRunpaths+=( "@driverLink@/lib" )
 fi
diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh
index 1d57dfb17a66..8bf4e814471b 100644
--- a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh
+++ b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh
@@ -2,7 +2,11 @@
 # List all dynamically linked ELF files in the outputs and apply a generic fix
 # action provided as a parameter (currently used to add the CUDA or the
 # cuda_compat driver to the runpath of binaries)
-echo "Sourcing cuda/fix-elf-files.sh"
+
+[[ -n ${autoFixElfFiles_Once-} ]] && return
+declare -g autoFixElfFiles_Once=1
+
+echo "Sourcing auto-fix-elf-files.sh"
 
 # Returns the exit code of patchelf --print-rpath.
 # A return code of 0 (success) means the ELF file has a dynamic section, while
@@ -62,3 +66,69 @@ autoFixElfFiles() {
     fi
   done
 }
+
+inputsToArray() {
+    local inputVar="$1"
+    local outputVar="$2"
+    shift 2
+
+    local -n namerefOut="$outputVar"
+
+    if [ -z "${!inputVar+1}" ] ; then
+        # Undeclared variable
+        return
+    fi
+
+    local type="$(declare -p "$inputVar")"
+    if [[ "$type" =~ "declare -a" ]]; then
+        local -n namerefIn="$inputVar"
+        namerefOut=( "${namerefIn[@]}" )
+    else
+        read -r -a namerefOut <<< "${!inputVar}"
+    fi
+}
+
+elfBuildRunpathStrings() {
+    local path
+    local -a elfAddRunpathsArray elfPrependRunpathsArray
+
+    inputsToArray elfAddRunpaths elfAddRunpathsArray
+    inputsToArray elfPrependRunpaths elfPrependRunpathsArray
+
+    for path in "${elfPrependRunpathsArray[@]}" ; do
+        elfAddRunpathsPrefix="$elfAddRunpathsPrefix:$path"
+    done
+    elfAddRunpathsPrefix="${elfAddRunpathsPrefix##:}"
+
+    for path in "${elfAddRunpathsArray[@]}" ; do
+        elfAddRunpathsSuffix="$elfAddRunpathsSuffix:$path"
+    done
+    elfAddRunpathsSuffix="${elfAddRunpathsSuffix##:}"
+}
+
+# Expects that elfAddRunpathPrefix and elfAddRunpathSuffix are set
+elfAddRunpathsAction() {
+    local origPath="$(patchelf --print-rpath "$1")"
+    local newPath
+
+    newPath="$elfAddRunpathsPrefix"
+    newPath="${newPath}${newPath:+:}${origPath}"
+    newPath="${newPath}${elfAddRunpathsSuffix:+:}${elfAddRunpathsSuffix}"
+
+    (( "${NIX_DEBUG:-0}" >= 4 )) && echo patchelf --set-rpath "$newPath" "$1" >&2
+    patchelf --set-rpath "$newPath" "$1"
+}
+
+elfAddRunpathsHook() {
+    [[ -z "${elfAddRunpaths[@]}" ]] && [[ -z "${elfPrependRunpaths[@]}" ]] && return
+
+    echo "Executing elfAddRunpaths: ${elfAddRunpaths[@]}" >&2
+    [[ -z "${elfPrependRunpaths[@]}" ]] || echo "elfPrependRunpaths: ${elfPrependRunpaths[@]}" >&2
+
+    local elfAddRunpathsPrefix
+    local elfAddRunpathsSuffix
+    elfBuildRunpathStrings
+    autoFixElfFiles elfAddRunpathsAction
+}
+
+postFixupHooks+=(elfAddRunpathsHook)
diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
index ece70da52b02..e8b6d5eba16e 100644
--- a/pkgs/development/cuda-modules/setup-hooks/extension.nix
+++ b/pkgs/development/cuda-modules/setup-hooks/extension.nix
@@ -54,7 +54,8 @@ final: _: {
         makeSetupHook
           {
             name = "auto-add-opengl-runpath-hook";
-            propagatedBuildInputs = [addDriverRunpath autoFixElfFiles];
+            propagatedBuildInputs = [autoFixElfFiles];
+            substitutions = { inherit (addDriverRunpath) driverLink; };
           }
           ./auto-add-driver-runpath-hook.sh
       )
@@ -71,15 +72,17 @@ final: _: {
   autoAddCudaCompatRunpath =
     final.callPackage
       (
-        {makeSetupHook, autoFixElfFiles, cuda_compat ? null }:
+        {makeSetupHook, addDriverRunpath, autoFixElfFiles, cuda_compat ? null }:
         makeSetupHook
           {
             name = "auto-add-cuda-compat-runpath-hook";
             propagatedBuildInputs = [autoFixElfFiles];
 
             substitutions = {
+              inherit (addDriverRunpath) driverLink;
+
               # Hotfix Ofborg evaluation
-              libcudaPath = if final.flags.isJetsonBuild then "${cuda_compat}/compat" else null;
+              libcudaPath = if final.flags.isJetsonBuild then "${cuda_compat}/compat" else "";
             };
 
             meta.broken = !final.flags.isJetsonBuild;
