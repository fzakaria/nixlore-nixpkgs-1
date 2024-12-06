From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dotnet/update.sh: check sdk version when updating
Date: Fri, 06 Dec 2024 16:49:29 +0000
Message-ID: <362489.patch.cec889cb5efd@nixpkgs.nixlore.dev>
In-Reply-To: <362489@nixpkgs.nixlore.dev>
References: <362489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362489/commits/cec889cb5efdb3b6ad4c43ccec7056aa07033351
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ba028e8856a32c10eded2e94785b62454fba032)
---
 pkgs/development/compilers/dotnet/update.sh | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index 7e8e6bfc880f..66520f4658fd 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -281,15 +281,18 @@ update() {
     # If patch was not specified, check if the package is already the latest version
     # If it is, exit early
     if [ "$patch_specified" == false ] && [ -f "$output" ]; then
-        local current_version
-        current_version=$(nix-instantiate --eval -E "(import $output { \
-        buildAspNetCore = { ... }: {}; \
-        buildNetSdk = { ... }: {}; \
-        buildNetRuntime = { ... }: {}; \
-        fetchNupkg = { ... }: {}; \
-        }).release_${major_minor_underscore}" | jq -r)
-
-        if [[ "$current_version" == "$major_minor_patch" ]]; then
+        local -a versions
+        IFS= readarray -d '' versions < <(
+            nix-instantiate --eval --json -E "with (import $output {
+                buildAspNetCore = { ... }: {};
+                buildNetSdk = { version, ... }: { inherit version; };
+                buildNetRuntime = { version, ... }: { inherit version; };
+                fetchNupkg = { ... }: {};
+            }); (x: builtins.deepSeq x x) [
+                runtime_${major_minor_underscore}.version
+                sdk_${major_minor_underscore}.version
+            ]" | jq --raw-output0 .[])
+        if [[ "${versions[0]}" == "$major_minor_patch" && "${versions[1]}" == "${sdk_versions[0]}" ]]; then
             echo "Nothing to update."
             return
         fi
