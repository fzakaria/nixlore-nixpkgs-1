From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet/update.sh: fix error when output path contains spaces
Date: Sun, 22 Dec 2024 18:36:10 +0000
Message-ID: <367425.patch.9ddace0b092f@nixpkgs.nixlore.dev>
In-Reply-To: <367425@nixpkgs.nixlore.dev>
References: <367425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367425/commits/9ddace0b092fb7013c33f847273873f4f268ce43
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #367413
---
 pkgs/development/compilers/dotnet/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index 66520f4658fd..ce28f952cb75 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -283,7 +283,7 @@ update() {
     if [ "$patch_specified" == false ] && [ -f "$output" ]; then
         local -a versions
         IFS= readarray -d '' versions < <(
-            nix-instantiate --eval --json -E "with (import $output {
+            nix-instantiate --eval --json -E "{ output }: with (import output {
                 buildAspNetCore = { ... }: {};
                 buildNetSdk = { version, ... }: { inherit version; };
                 buildNetRuntime = { version, ... }: { inherit version; };
@@ -291,7 +291,7 @@ update() {
             }); (x: builtins.deepSeq x x) [
                 runtime_${major_minor_underscore}.version
                 sdk_${major_minor_underscore}.version
-            ]" | jq --raw-output0 .[])
+            ]" --argstr output "$output" | jq --raw-output0 .[])
         if [[ "${versions[0]}" == "$major_minor_patch" && "${versions[1]}" == "${sdk_versions[0]}" ]]; then
             echo "Nothing to update."
             return
