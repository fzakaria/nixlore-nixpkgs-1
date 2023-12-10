From: "arne" <noreply@null.arnes.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Handle LUA_PATH / LUA_CPATH in one place only
Date: Sun, 10 Dec 2023 13:30:31 +0000
Message-ID: <273342.patch.aba22dfe5e45@nixpkgs.nixlore.dev>
In-Reply-To: <273342@nixpkgs.nixlore.dev>
References: <273342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273342/commits/aba22dfe5e45d5f20b02b8594b9d5fb7d5be64d2
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lua-5/hooks/setup-hook.sh        |  2 +-
 .../interpreters/lua-5/interpreter.nix            | 15 +++------------
 .../interpreters/lua-5/tests/assert.sh            |  4 ++--
 .../interpreters/lua-5/tests/default.nix          |  6 +++---
 pkgs/development/interpreters/luajit/default.nix  | 13 ++-----------
 5 files changed, 11 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh b/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh
index fb9285676090..b622db752578 100644
--- a/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh
+++ b/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh
@@ -17,7 +17,7 @@ addToLuaSearchPathWithCustomDelimiter() {
   local topDir="${absPattern%%\?*}"
 
   # export only if the folder exists else LUA_PATH/LUA_CPATH grow too large
-  if [[ ! -d "$topDir" ]]; then return; fi
+  if [[ ! -d "$topDir" ]] && [[ ! "$absPattern" =~ ^\./ ]]; then return; fi
 
   # export only if we haven't already got this dir in the search path
   if [[ ${!varName-} == *"$absPattern"* ]]; then return; fi
diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index c8dbf90d7ff7..7805bf28aee4 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -48,8 +48,8 @@ stdenv.mkDerivation (finalAttrs:
     sha256 = hash;
   };
 
-  LuaPathSearchPaths  = [ "./?.lua" "./?/init.lua" ] ++ luaPackages.luaLib.luaPathList;
-  LuaCPathSearchPaths = [ "./?.so" ] ++ luaPackages.luaLib.luaCPathList;
+  LuaPathSearchPaths  = [ "./share/lua/${self.luaversion}/?.lua" "./?.lua" "./?/init.lua" ] ++ luaPackages.luaLib.luaPathList;
+  LuaCPathSearchPaths = [ "./lib/lua/${self.luaversion}/?.so" "./?.so" "./lib/lua/${self.luaversion}/loadall.so" ] ++ luaPackages.luaLib.luaCPathList;
   setupHook = luaPackages.lua-setup-hook
     finalAttrs.LuaPathSearchPaths
     finalAttrs.LuaCPathSearchPaths;
@@ -60,16 +60,7 @@ stdenv.mkDerivation (finalAttrs:
   inherit patches;
 
   # we can't pass flags to the lua makefile because for portability, everything is hardcoded
-  postPatch = ''
-    {
-      echo -e '
-        #undef  LUA_PATH_DEFAULT
-        #define LUA_PATH_DEFAULT "./share/lua/${luaversion}/?.lua;./?.lua;./?/init.lua"
-        #undef  LUA_CPATH_DEFAULT
-        #define LUA_CPATH_DEFAULT "./lib/lua/${luaversion}/?.so;./?.so;./lib/lua/${luaversion}/loadall.so"
-      '
-    } >> src/luaconf.h
-  '' + lib.optionalString (!stdenv.isDarwin && !staticOnly) ''
+  postPatch = lib.optionalString (!stdenv.isDarwin && !staticOnly) ''
     # Add a target for a shared library to the Makefile.
     sed -e '1s/^/LUA_SO = liblua.so/' \
         -e 's/ALL_T *= */&$(LUA_SO) /' \
diff --git a/pkgs/development/interpreters/lua-5/tests/assert.sh b/pkgs/development/interpreters/lua-5/tests/assert.sh
index 6f16c0de52bd..c5783a24b2d7 100644
--- a/pkgs/development/interpreters/lua-5/tests/assert.sh
+++ b/pkgs/development/interpreters/lua-5/tests/assert.sh
@@ -10,12 +10,12 @@ function fail() {
 
 function assertStringEqual() {
     if ! diff <(echo "$1") <(echo "$2") ; then
-        fail "Strings differ"
+        fail "expected \"$1\" to be equal to \"$2\""
     fi
 }
 
 function assertStringContains() {
     if ! echo "$1" | grep -q "$2" ; then
-        fail "\"$1\" does not contain \"$2\""
+        fail "expected \"$1\" to contain \"$2\""
     fi
 }
diff --git a/pkgs/development/interpreters/lua-5/tests/default.nix b/pkgs/development/interpreters/lua-5/tests/default.nix
index bc0c8024de6b..a40b233297a6 100644
--- a/pkgs/development/interpreters/lua-5/tests/default.nix
+++ b/pkgs/development/interpreters/lua-5/tests/default.nix
@@ -8,7 +8,7 @@
 let
 
   runTest = lua: { name, command }:
-    pkgs.runCommandLocal "test-${lua.name}" ({
+    pkgs.runCommandLocal "test-${lua.name}-${name}" ({
       nativeBuildInputs = [lua];
       meta.platforms = lua.meta.platforms;
     }) (''
@@ -54,8 +54,8 @@ in
     }) (''
       source ${./assert.sh}
 
-      lua_vanilla_package_path=$(${lua}/bin/lua -e "print(package.path)")
-      lua_with_module_package_path=$(${luaWithModule}/bin/lua -e "print(package.path)")
+      lua_vanilla_package_path="$(${lua}/bin/lua -e "print(package.path)")"
+      lua_with_module_package_path="$(${luaWithModule}/bin/lua -e "print(package.path)")"
 
       assertStringContains "$lua_vanilla_package_path" "./?.lua"
       assertStringContains "$lua_vanilla_package_path" "./?/init.lua"
diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index bb682fd00bf9..477af583cbf8 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -75,15 +75,6 @@ stdenv.mkDerivation rec {
       # passed by nixpkgs CC wrapper is insufficient on its own
       substituteInPlace src/Makefile --replace "#CCDEBUG= -g" "CCDEBUG= -g"
     fi
-
-    {
-      echo -e '
-        #undef  LUA_PATH_DEFAULT
-        #define LUA_PATH_DEFAULT "./share/lua/${luaversion}/?.lua;./?.lua;./?/init.lua"
-        #undef  LUA_CPATH_DEFAULT
-        #define LUA_CPATH_DEFAULT "./lib/lua/${luaversion}/?.so;./?.so;./lib/lua/${luaversion}/loadall.so"
-      '
-    } >> src/luaconf.h
   '';
 
   dontConfigure = true;
@@ -111,8 +102,8 @@ stdenv.mkDerivation rec {
     fi
   '';
 
-  LuaPathSearchPaths    = [ "./?.lua" "./?/init.lua" ] ++ luaPackages.luaLib.luaPathList;
-  LuaCPathSearchPaths   = [ "./?.so" ] ++ luaPackages.luaLib.luaCPathList;
+  LuaPathSearchPaths    = [ "./share/lua/${luaversion}/?.lua" "./?.lua" "./?/init.lua" ] ++ luaPackages.luaLib.luaPathList;
+  LuaCPathSearchPaths   = [ "./lib/lua/${luaversion}/?.so" "./?.so" "./lib/lua/${luaversion}/loadall.so" ] ++ luaPackages.luaLib.luaCPathList;
 
   setupHook = luaPackages.lua-setup-hook LuaPathSearchPaths LuaCPathSearchPaths;
 
