From: "YoshiRulz" <OSSYoshiRulz+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua: Don't flood stdout when included in `mkShell`
Date: Tue, 31 Dec 2024 06:17:16 +0000
Message-ID: <369577.patch.09388f4eb330@nixpkgs.nixlore.dev>
In-Reply-To: <369577@nixpkgs.nixlore.dev>
References: <369577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369577/commits/09388f4eb330d3ff0718c046e59959ad54f152e3
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes 665f3f694
---
 pkgs/development/interpreters/lua-5/utils.sh | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/utils.sh b/pkgs/development/interpreters/lua-5/utils.sh
index 2365af08dc9c..04d614fc0430 100644
--- a/pkgs/development/interpreters/lua-5/utils.sh
+++ b/pkgs/development/interpreters/lua-5/utils.sh
@@ -66,7 +66,7 @@ addToLuaPath() {
 _addToLuaPath() {
   local dir="$1"
 
-  echo "_addToLuaPath called for dir $dir"
+  nix_debug "_addToLuaPath called for dir $dir"
 
   if [[ ! -d "$dir" ]]; then
     nix_debug "$dir not a directory abort"
@@ -77,7 +77,7 @@ _addToLuaPath() {
   # if [ -n "${pythonPathsSeen[$dir]}" ]; then return; fi
   if [[ -n "${luaPathsSeen[$dir]:-}" ]]; then
   # if [ -n "${luaPathsSeen[$dir]}" ]; then
-    echo "$dir already parsed"
+    nix_debug "$dir already parsed"
     return
   fi
 
@@ -103,7 +103,7 @@ _addToLuaPath() {
   if [ -e "$prop" ]; then
     local new_path
     for new_path in $(cat $prop); do
-        echo "newpath: $new_path"
+        nix_debug "newpath: $new_path"
         _addToLuaPath "$new_path"
     done
   fi
@@ -116,7 +116,7 @@ buildLuaPath() {
   local luaPath="$1"
   local path
 
-  echo "BUILD_LUA_PATH"
+  nix_debug "BUILD_LUA_PATH"
 
 #   # set -x
 #   # Create an empty table of paths (see doc on loadFromPropagatedInputs
