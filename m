From: "arne" <noreply@null.arnes.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Allow relative lua modules at runtime
Date: Sun, 10 Dec 2023 13:30:29 +0000
Message-ID: <273342.patch.1ede414a4d08@nixpkgs.nixlore.dev>
In-Reply-To: <273342@nixpkgs.nixlore.dev>
References: <273342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273342/commits/1ede414a4d08d2ec0e2fd3fb2d0a4fc2c1f888a3
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lua-5/hooks/setup-hook.sh         | 14 ++++++++++++--
 .../development/interpreters/lua-5/interpreter.nix |  4 ++--
 pkgs/development/interpreters/luajit/default.nix   |  6 +++---
 3 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh b/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh
index 1c445b82afde..fb9285676090 100644
--- a/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh
+++ b/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh
@@ -34,12 +34,22 @@ addToLuaPath() {
   fi
   cd "$dir"
   for pattern in @luapathsearchpaths@; do
-    addToLuaSearchPathWithCustomDelimiter LUA_PATH "$PWD/$pattern"
+    # handle relative paths at runtime
+    if [[ "$pattern" =~ ^\./ ]]; then
+        addToLuaSearchPathWithCustomDelimiter LUA_PATH "$pattern"
+    else
+        addToLuaSearchPathWithCustomDelimiter LUA_PATH "$PWD/$pattern"
+    fi
   done
 
   # LUA_CPATH
   for pattern in @luacpathsearchpaths@; do
-    addToLuaSearchPathWithCustomDelimiter LUA_CPATH "$PWD/$pattern"
+    # handle relative paths at runtime
+    if [[ "$pattern" =~ ^\./ ]]; then
+        addToLuaSearchPathWithCustomDelimiter LUA_CPATH "$pattern"
+    else
+        addToLuaSearchPathWithCustomDelimiter LUA_CPATH "$PWD/$pattern"
+    fi
   done
   cd - >/dev/null
 }
diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index c26275299142..c8dbf90d7ff7 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -48,8 +48,8 @@ stdenv.mkDerivation (finalAttrs:
     sha256 = hash;
   };
 
-  LuaPathSearchPaths  = luaPackages.luaLib.luaPathList;
-  LuaCPathSearchPaths = luaPackages.luaLib.luaCPathList;
+  LuaPathSearchPaths  = [ "./?.lua" "./?/init.lua" ] ++ luaPackages.luaLib.luaPathList;
+  LuaCPathSearchPaths = [ "./?.so" ] ++ luaPackages.luaLib.luaCPathList;
   setupHook = luaPackages.lua-setup-hook
     finalAttrs.LuaPathSearchPaths
     finalAttrs.LuaCPathSearchPaths;
diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index 211fa56e9119..bb682fd00bf9 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -111,10 +111,10 @@ stdenv.mkDerivation rec {
     fi
   '';
 
-  LuaPathSearchPaths    = luaPackages.luaLib.luaPathList;
-  LuaCPathSearchPaths   = luaPackages.luaLib.luaCPathList;
+  LuaPathSearchPaths    = [ "./?.lua" "./?/init.lua" ] ++ luaPackages.luaLib.luaPathList;
+  LuaCPathSearchPaths   = [ "./?.so" ] ++ luaPackages.luaLib.luaCPathList;
 
-  setupHook = luaPackages.lua-setup-hook luaPackages.luaLib.luaPathList luaPackages.luaLib.luaCPathList;
+  setupHook = luaPackages.lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
 
   # copied from python
   passthru = let
