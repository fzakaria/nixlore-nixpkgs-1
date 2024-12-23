From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet/update.sh: fix error when output path contains spaces
Date: Mon, 23 Dec 2024 00:15:46 +0000
Message-ID: <367500.patch.01b7b296e43e@nixpkgs.nixlore.dev>
In-Reply-To: <367500@nixpkgs.nixlore.dev>
References: <367500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367500/commits/01b7b296e43e6c96602761b0d39c7c6be4bce122
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #367413
(cherry picked from commit 9ddace0b092fb7013c33f847273873f4f268ce43)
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
