From: "Smaug123" <3138005+Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet: placate Shellcheck
Date: Fri, 12 Jul 2024 22:25:06 +0000
Message-ID: <326668.patch.b731c499a583@nixpkgs.nixlore.dev>
In-Reply-To: <326668@nixpkgs.nixlore.dev>
References: <326668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326668/commits/b731c499a583ae37336bd5782ac545eea2d43569
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hooks/dotnet-build-hook.sh                |  1 +
 .../hooks/dotnet-check-hook.sh                | 27 ++++++++++------
 .../hooks/dotnet-configure-hook.sh            | 31 ++++++++++++-------
 .../hooks/dotnet-fixup-hook.sh                | 11 ++++---
 .../hooks/dotnet-install-hook.sh              | 21 ++++++++-----
 .../create-pkg-config-for-dll.sh              |  6 ++--
 .../patch-fsharp-targets.sh                   |  6 ++--
 .../dotnetbuildhelpers/placate-nuget.sh       |  2 +-
 .../dotnetbuildhelpers/placate-paket.sh       |  2 +-
 .../remove-duplicated-dlls.sh                 |  7 ++---
 .../dotnet/nuget-to-nix/nuget-to-nix.sh       |  3 +-
 11 files changed, 69 insertions(+), 48 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
index f209861f79b1..b3b141a0fc07 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 dotnetBuildHook() {
     echo "Executing dotnetBuildHook"
 
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh
index c91251f4f180..c9d541eb377a 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 dotnetCheckHook() {
     echo "Executing dotnetCheckHook"
 
@@ -7,18 +8,24 @@ dotnetCheckHook() {
     local -r dotnetBuildType="${dotnetBuildType-Release}"
     local -r dotnetRuntimeId="${dotnetRuntimeId-$hostRuntimeId}"
 
+    local dotnetProjectFilesArray
+    local dotnetTestProjectFilesArray
+    local dotnetTestFlagsArray
+    local dotnetDisabledTestsArray
+    local dotnetRuntimeDepsArray
+
     if [[ -n $__structuredAttrs ]]; then
-        local dotnetProjectFilesArray=( "${dotnetProjectFiles[@]}" )
-        local dotnetTestProjectFilesArray=( "${dotnetTestProjectFiles[@]}" )
-        local dotnetTestFlagsArray=( "${dotnetTestFlags[@]}" )
-        local dotnetDisabledTestsArray=( "${dotnetDisabledTests[@]}" )
-        local dotnetRuntimeDepsArray=( "${dotnetRuntimeDeps[@]}" )
+        dotnetProjectFilesArray=( "${dotnetProjectFiles[@]}" )
+        dotnetTestProjectFilesArray=( "${dotnetTestProjectFiles[@]}" )
+        dotnetTestFlagsArray=( "${dotnetTestFlags[@]}" )
+        dotnetDisabledTestsArray=( "${dotnetDisabledTests[@]}" )
+        dotnetRuntimeDepsArray=( "${dotnetRuntimeDeps[@]}" )
     else
-        local dotnetProjectFilesArray=($dotnetProjectFiles)
-        local dotnetTestProjectFilesArray=($dotnetTestProjectFiles)
-        local dotnetTestFlagsArray=($dotnetTestFlags)
-        local dotnetDisabledTestsArray=($dotnetDisabledTests)
-        local dotnetRuntimeDepsArray=($dotnetRuntimeDeps)
+        mapfile -t dotnetProjectFilesArray <<< "$dotnetProjectFiles"
+        mapfile -t dotnetTestProjectFilesArray <<< "$dotnetTestProjectFiles"
+        mapfile -t dotnetTestFlagsArray <<< "$dotnetTestFlags"
+        mapfile -t dotnetDisabledTestsArray <<< "$dotnetDisabledTests"
+        mapfile -t dotnetRuntimeDepsArray <<< "$dotnetRuntimeDeps"
     fi
 
     if (( ${#dotnetDisabledTestsArray[@]} > 0 )); then
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
index 12fa34869986..298695a11c83 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 dotnetConfigureHook() {
     echo "Executing dotnetConfigureHook"
 
@@ -6,6 +7,7 @@ dotnetConfigureHook() {
     if [[ -z ${nugetSource-} ]]; then
         echo
         echo "ERROR: no dependencies were specified"
+        # shellcheck disable=SC2016
         echo 'Hint: set `nugetSource` if using these hooks individually. If this is happening with `buildDotnetModule`, please open an issue.'
         echo
 
@@ -22,16 +24,20 @@ dotnetConfigureHook() {
     local -r libPath=@libPath@
     local -r dotnetRuntimeId="${dotnetRuntimeId-$hostRuntimeId}"
 
+    local dotnetProjectFilesArray
+    local dotnetTestProjectFilesArray
+    local dotnetFlagsArray
+    local dotnetRestoreFlagsArray
     if [[ -n $__structuredAttrs ]]; then
-        local dotnetProjectFilesArray=( "${dotnetProjectFiles[@]}" )
-        local dotnetTestProjectFilesArray=( "${dotnetTestProjectFiles[@]}" )
-        local dotnetFlagsArray=( "${dotnetFlags[@]}" )
-        local dotnetRestoreFlagsArray=( "${dotnetRestoreFlags[@]}" )
+        dotnetProjectFilesArray=( "${dotnetProjectFiles[@]}" )
+        dotnetTestProjectFilesArray=( "${dotnetTestProjectFiles[@]}" )
+        dotnetFlagsArray=( "${dotnetFlags[@]}" )
+        dotnetRestoreFlagsArray=( "${dotnetRestoreFlags[@]}" )
     else
-        local dotnetProjectFilesArray=($dotnetProjectFiles)
-        local dotnetTestProjectFilesArray=($dotnetTestProjectFiles)
-        local dotnetFlagsArray=($dotnetFlags)
-        local dotnetRestoreFlagsArray=($dotnetRestoreFlags)
+        mapfile -t dotnetProjectFilesArray <<< "$dotnetProjectFiles"
+        mapfile -t dotnetTestProjectFilesArray <<< "$dotnetTestProjectFiles"
+        mapfile -t dotnetFlagsArray <<< "$dotnetFlags"
+        mapfile -t dotnetRestoreFlagsArray <<< "$dotnetRestoreFlags"
     fi
 
     if [[ -z ${enableParallelBuilding-} ]]; then
@@ -67,8 +73,8 @@ EOF
     # nugetSourceSedQuoted abomination below safely escapes nugetSource string
     # for use as a sed replacement string to avoid issues with slashes and other
     # special characters ('&', '\\' and '\n').
-    find -name paket.dependencies -exec sed -i "s/source .*/source $nugetSourceSedQuoted\/lib/g" {} \;
-    find -name paket.lock -exec sed -i "s/remote:.*/remote: $nugetSourceSedQuoted\/lib/g" {} \;
+    find . -name paket.dependencies -exec sed -i "s/source .*/source $nugetSourceSedQuoted\/lib/g" {} \;
+    find . -name paket.lock -exec sed -i "s/remote:.*/remote: $nugetSourceSedQuoted\/lib/g" {} \;
 
     dotnet tool restore --add-source "$nugetSource/lib"
 
@@ -94,7 +100,8 @@ EOF
     # Find all native binaries and nuget libraries, and fix them up,
     # by setting the proper interpreter and rpath to some commonly used libraries
     local binary
-    for binary in $(find "$HOME/.nuget/packages/" -type f -executable); do
+    while IFS= read -r -d '' binary
+    do
         if patchelf --print-interpreter "$binary" >/dev/null 2>/dev/null; then
             echo "Found binary: $binary, fixing it up..."
             patchelf --set-interpreter "$(cat "$dynamicLinker")" "$binary"
@@ -110,7 +117,7 @@ EOF
 
             patchelf --set-rpath "$libPath" "$binary"
         fi
-    done
+    done < <(find "$HOME/.nuget/packages/" -type f -executable -print0)
 
     runHook postConfigure
 
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
index a9701f2898b2..c0fa4b47d227 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
@@ -1,10 +1,12 @@
+# shellcheck shell=bash
+#
 # For compatibility, convert makeWrapperArgs to an array unless we are using
 # structured attributes. That is, we ensure that makeWrapperArgs is always an
 # array.
 # See https://github.com/NixOS/nixpkgs/blob/858f4db3048c5be3527e183470e93c1a72c5727c/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh#L1-L3
 # and https://github.com/NixOS/nixpkgs/pull/313005#issuecomment-2175482920
 if [[ -z $__structuredAttrs ]]; then
-    makeWrapperArgs=( ${makeWrapperArgs-} )
+    mapfile -d ' ' -t makeWrapperArgs "${makeWrapperArgs-}"
 fi
 
 # First argument is the executable you want to wrap,
@@ -58,7 +60,7 @@ dotnetFromEnv'
         "${gappsWrapperArgs[@]}" \
         "${makeWrapperArgs[@]}"
 
-    echo "installed wrapper to "$2""
+    echo "installed wrapper to $2"
 }
 
 dotnetFixupHook() {
@@ -73,7 +75,8 @@ dotnetFixupHook() {
         if [[ -n $__structuredAttrs ]]; then
             local dotnetExecutablesArray=( "${dotnetExecutables[@]}" )
         else
-            local dotnetExecutablesArray=($dotnetExecutables)
+            local dotnetExecutablesArray
+            mapfile -t dotnetExecutablesArray <<< "$dotnetExecutables"
         fi
         for executable in "${dotnetExecutablesArray[@]}"; do
             executableBasename=$(basename "$executable")
@@ -89,7 +92,7 @@ dotnetFixupHook() {
             fi
         done
     else
-        while IFS= read -d '' executable; do
+        while IFS= read -r -d '' executable; do
             executableBasename=$(basename "$executable")
             wrapDotnetProgram "$executable" "$out/bin/$executableBasename" \;
         done < <(find "$dotnetInstallPath" ! -name "*.dll" -executable -type f -print0)
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
index 4d9b3c502c35..30233bd44908 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 dotnetInstallHook() {
     echo "Executing dotnetInstallHook"
 
@@ -8,16 +9,20 @@ dotnetInstallHook() {
     local -r dotnetBuildType="${dotnetBuildType-Release}"
     local -r dotnetRuntimeId="${dotnetRuntimeId-$hostRuntimeId}"
 
+    local dotnetProjectFilesArray
+    local dotnetFlagsArray
+    local dotnetInstallFlagsArray
+    local dotnetPackFlagsArray
     if [[ -n $__structuredAttrs ]]; then
-        local dotnetProjectFilesArray=( "${dotnetProjectFiles[@]}" )
-        local dotnetFlagsArray=( "${dotnetFlags[@]}" )
-        local dotnetInstallFlagsArray=( "${dotnetInstallFlags[@]}" )
-        local dotnetPackFlagsArray=( "${dotnetPackFlags[@]}" )
+        dotnetProjectFilesArray=( "${dotnetProjectFiles[@]}" )
+        dotnetFlagsArray=( "${dotnetFlags[@]}" )
+        dotnetInstallFlagsArray=( "${dotnetInstallFlags[@]}" )
+        dotnetPackFlagsArray=( "${dotnetPackFlags[@]}" )
     else
-        local dotnetProjectFilesArray=($dotnetProjectFiles)
-        local dotnetFlagsArray=($dotnetFlags)
-        local dotnetInstallFlagsArray=($dotnetInstallFlags)
-        local dotnetPackFlagsArray=($dotnetPackFlags)
+        mapfile -t dotnetProjectFilesArray <<< "$dotnetProjectFiles"
+        mapfile -t dotnetFlagsArray <<< "$dotnetFlags"
+        mapfile -t dotnetInstallFlagsArray <<< "$dotnetInstallFlags"
+        mapfile -t dotnetPackFlagsArray <<< "$dotnetPackFlags"
     fi
 
     if [[ -n ${dotnetSelfContainedBuild-} ]]; then
diff --git a/pkgs/build-support/dotnet/dotnetbuildhelpers/create-pkg-config-for-dll.sh b/pkgs/build-support/dotnet/dotnetbuildhelpers/create-pkg-config-for-dll.sh
index 379141704523..b9118deee194 100644
--- a/pkgs/build-support/dotnet/dotnetbuildhelpers/create-pkg-config-for-dll.sh
+++ b/pkgs/build-support/dotnet/dotnetbuildhelpers/create-pkg-config-for-dll.sh
@@ -5,13 +5,13 @@ dllFullPath="$2"
 
 dllVersion="$(monodis --assembly "$dllFullPath" | grep ^Version: | cut -f 2 -d : | xargs)"
 [ -z "$dllVersion" ] && echo "Defaulting dllVersion to 0.0.0" && dllVersion="0.0.0"
-dllFileName="$(basename $dllFullPath)"
-dllRootName="$(basename -s .dll $dllFileName)"
+dllFileName="$(basename "$dllFullPath")"
+dllRootName="$(basename -s .dll "$dllFileName")"
 targetPcFile="$targetDir"/"$dllRootName".pc
 
 mkdir -p "$targetDir"
 
-cat > $targetPcFile << EOF
+cat > "$targetPcFile" << EOF
 Libraries=$dllFullPath
 
 Name: $dllRootName
diff --git a/pkgs/build-support/dotnet/dotnetbuildhelpers/patch-fsharp-targets.sh b/pkgs/build-support/dotnet/dotnetbuildhelpers/patch-fsharp-targets.sh
index 3f81cc73e801..982b94f42faa 100755
--- a/pkgs/build-support/dotnet/dotnetbuildhelpers/patch-fsharp-targets.sh
+++ b/pkgs/build-support/dotnet/dotnetbuildhelpers/patch-fsharp-targets.sh
@@ -5,7 +5,7 @@
 
 # export FSharpTargetsPath=$(dirname $(which fsharpc))/../lib/mono/4.0/Microsoft.FSharp.Targets
 
-# In build scripts, you would add somehting like this:
+# In build scripts, you would add something like this:
 
 # export FSharpTargetsPath="${fsharp}/lib/mono/4.0/Microsoft.FSharp.Targets"
 
@@ -14,7 +14,7 @@
 
 echo "Patching F# targets in fsproj files..."
 
-find -iname \*.fsproj -print -exec \
+find . -iname \*.fsproj -print -exec \
   sed --in-place=.bak \
-    -e 's,<FSharpTargetsPath>\([^<]*\)</FSharpTargetsPath>,<FSharpTargetsPath Condition="Exists('\'\\1\'')">\1</FSharpTargetsPath>,'g \
+    -e 's,<FSharpTargetsPath>\([^<]*\)</FSharpTargetsPath>,<FSharpTargetsPath Condition="Exists('\'\\1\'')">\1</FSharpTargetsPath>,g' \
     {} \;
diff --git a/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-nuget.sh b/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-nuget.sh
index 8a7f36522a3d..73952c6d4213 100644
--- a/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-nuget.sh
+++ b/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-nuget.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env bash
 
 echo Placating Nuget in nuget.targets
-find -iname nuget.targets -print -exec sed --in-place=bak -e 's,mono --runtime[^<]*,true NUGET PLACATED BY buildDotnetPackage,g' {} \;
+find . -iname nuget.targets -print -exec sed --in-place=bak -e 's,mono --runtime[^<]*,true NUGET PLACATED BY buildDotnetPackage,g' {} \;
 
 echo Just to be sure, replacing Nuget executables by empty files.
 find . -iname nuget.exe \! -size 0 -exec mv -v {} {}.bak \; -exec touch {} \;
diff --git a/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-paket.sh b/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-paket.sh
index 0dbf1eecbad8..6a9fd2b2b621 100644
--- a/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-paket.sh
+++ b/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-paket.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env bash
 
 echo Placating Paket in paket.targets
-find -iname paket.targets -print -exec sed --in-place=bak -e 's,mono --runtime[^<]*,true PAKET PLACATED BY buildDotnetPackage,g' {} \;
+find . -iname paket.targets -print -exec sed --in-place=bak -e 's,mono --runtime[^<]*,true PAKET PLACATED BY buildDotnetPackage,g' {} \;
 
 echo Just to be sure, replacing Paket executables by empty files.
 find . -iname paket\*.exe \! -size 0 -exec mv -v {} {}.bak \; -exec touch {} \;
diff --git a/pkgs/build-support/dotnet/dotnetbuildhelpers/remove-duplicated-dlls.sh b/pkgs/build-support/dotnet/dotnetbuildhelpers/remove-duplicated-dlls.sh
index d8d29912c8fa..13a9845972b6 100644
--- a/pkgs/build-support/dotnet/dotnetbuildhelpers/remove-duplicated-dlls.sh
+++ b/pkgs/build-support/dotnet/dotnetbuildhelpers/remove-duplicated-dlls.sh
@@ -1,9 +1,6 @@
 #!/usr/bin/env bash
 
-IFS="
-"
-
-for dll in $(find -iname \*.dll)
+while IFS= read -r -d '' dll
 do
     baseName="$(basename "$dll" | sed "s/.dll$//i")"
     if pkg-config "$baseName"
@@ -19,4 +16,4 @@ do
             echo "$dll and $candidateDll share the same name but have different contents, leaving alone."
         fi
     fi
-done
+done <   <(find . -iname '*.dll' -print0)
diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
index 92b0200ec034..25d54d800e6a 100755
--- a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -1,4 +1,5 @@
 #!@runtimeShell@
+# shellcheck shell=bash
 
 set -euo pipefail
 shopt -s nullglob
@@ -31,7 +32,7 @@ for index in "${sources[@]}"; do
         continue
     fi
 
-    remote_sources+=($index)
+    remote_sources+=("$index")
 
     base_address=$(
     curl --compressed --netrc -fsL "$index" | \
