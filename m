From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] dotnet: improve jq error handling in update scripts
Date: Wed, 26 Mar 2025 21:09:08 +0000
Message-ID: <393510.patch.a260d14c7f06@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/a260d14c7f06f67567d0a4a935218de0b94a46ab
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b1684d7d97f9794cf8ca1ab6a40e4c888acb757)
---
 pkgs/development/compilers/dotnet/update.nix |  4 ++--
 pkgs/development/compilers/dotnet/update.sh  | 24 ++++++++++----------
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
index 1a8112c3da2c..fc939045c0f6 100644
--- a/pkgs/development/compilers/dotnet/update.nix
+++ b/pkgs/development/compilers/dotnet/update.nix
@@ -91,7 +91,7 @@ writeScript "update-dotnet-vmr.sh" ''
 
   (
       curl -fsSL https://api.github.com/repos/dotnet/dotnet/releases | \
-      jq -r "$query" \
+      jq -er "$query" \
   ) | (
       read tagName
       read releaseUrl
@@ -140,7 +140,7 @@ writeScript "update-dotnet-vmr.sh" ''
 
       artifactsHash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$artifactsUrl")")
 
-      sdkVersion=$(jq -r .tools.dotnet global.json)
+      sdkVersion=$(jq -er .tools.dotnet global.json)
 
       # below needs to be run in nixpkgs because toOutputPath uses relative paths
       cd -
diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index 415efcd13598..be3e5c6f9086 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -10,14 +10,14 @@ release () {
     local content="$1"
     local version="$2"
 
-    jq -r '.releases[] | select(."release-version" == "'"$version"'")' <<< "$content"
+    jq -er '.releases[] | select(."release-version" == "'"$version"'")' <<< "$content"
 }
 
 release_files () {
     local release="$1"
     local expr="$2"
 
-    jq -r '[('"$expr"').files[] | select(.name | test("^.*.tar.gz$"))]' <<< "$release"
+    jq -er '[('"$expr"').files[] | select(.name | test("^.*.tar.gz$"))]' <<< "$release"
 }
 
 release_platform_attr () {
@@ -25,7 +25,7 @@ release_platform_attr () {
     local platform="$2"
     local attr="$3"
 
-    jq -r '.[] | select((.rid == "'"$platform"'") and (.name | contains("composite") | not)) | ."'"$attr"'"' <<< "$release_files"
+    jq -er '.[] | select((.rid == "'"$platform"'") and (.name | contains("composite") | not)) | ."'"$attr"'"' <<< "$release_files"
 }
 
 platform_sources () {
@@ -53,7 +53,7 @@ platform_sources () {
 nuget_index="$(curl -fsSL "https://api.nuget.org/v3/index.json")"
 
 get_nuget_resource() {
-    jq -r '.resources[] | select(."@type" == "'"$1"'")."@id"' <<<"$nuget_index"
+    jq -er '.resources[] | select(."@type" == "'"$1"'")."@id"' <<<"$nuget_index"
 }
 
 nuget_package_base_url="$(get_nuget_resource "PackageBaseAddress/3.0.0")"
@@ -256,12 +256,12 @@ update() {
     content=$(curl -fsSL https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/"$major_minor"/releases.json)
     if [[ -n $sdk ]]; then
         major_minor_patch=$(
-            jq -r --arg version "$sem_version" '
+            jq -er --arg version "$sem_version" '
                 .releases[] |
                 select(.sdks[].version == $version) |
                 ."release-version"' <<< "$content")
     else
-        major_minor_patch=$([ "$patch_specified" == true ] && echo "$sem_version" || jq -r '."latest-release"' <<< "$content")
+        major_minor_patch=$([ "$patch_specified" == true ] && echo "$sem_version" || jq -er '."latest-release"' <<< "$content")
     fi
     local major_minor_underscore=${major_minor/./_}
 
@@ -269,13 +269,13 @@ update() {
     local -a sdk_versions
 
     release_content=$(release "$content" "$major_minor_patch")
-    aspnetcore_version=$(jq -r '."aspnetcore-runtime".version' <<< "$release_content")
-    runtime_version=$(jq -r '.runtime.version' <<< "$release_content")
+    aspnetcore_version=$(jq -er '."aspnetcore-runtime".version' <<< "$release_content")
+    runtime_version=$(jq -er '.runtime.version' <<< "$release_content")
 
     if [[ -n $sdk ]]; then
         sdk_versions=("$sem_version")
     else
-        mapfile -t sdk_versions < <(jq -r '.sdks[] | .version' <<< "$release_content" | sort -rn)
+        mapfile -t sdk_versions < <(jq -er '.sdks[] | .version' <<< "$release_content" | sort -rn)
     fi
 
     # If patch was not specified, check if the package is already the latest version
@@ -291,7 +291,7 @@ update() {
             }); (x: builtins.deepSeq x x) [
                 runtime_${major_minor_underscore}.version
                 sdk_${major_minor_underscore}.version
-            ]" --argstr output "$output" | jq --raw-output0 .[])
+            ]" --argstr output "$output" | jq -e --raw-output0 .[])
         if [[ "${versions[0]}" == "$major_minor_patch" && "${versions[1]}" == "${sdk_versions[0]}" ]]; then
             echo "Nothing to update."
             return
@@ -303,8 +303,8 @@ update() {
     runtime_files="$(release_files "$release_content" .runtime)"
 
     local channel_version support_phase
-    channel_version=$(jq -r '."channel-version"' <<< "$content")
-    support_phase=$(jq -r '."support-phase"' <<< "$content")
+    channel_version=$(jq -er '."channel-version"' <<< "$content")
+    support_phase=$(jq -er '."support-phase"' <<< "$content")
 
     local aspnetcore_sources runtime_sources
     aspnetcore_sources="$(platform_sources "$aspnetcore_files")"
