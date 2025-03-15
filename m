From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tests/lua-5: format tweak
Date: Sat, 15 Mar 2025 14:13:13 +0000
Message-ID: <390140.patch.25e5402a4964@nixpkgs.nixlore.dev>
In-Reply-To: <390140@nixpkgs.nixlore.dev>
References: <390140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390140/commits/25e5402a49642b302eefda7e1eda4f3848be5de4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lua-5/tests/default.nix      | 36 ++++++++-----------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/tests/default.nix b/pkgs/development/interpreters/lua-5/tests/default.nix
index 19146fdeb06e..69cd8532d738 100644
--- a/pkgs/development/interpreters/lua-5/tests/default.nix
+++ b/pkgs/development/interpreters/lua-5/tests/default.nix
@@ -73,14 +73,10 @@ pkgs.recurseIntoAttrs {
       '';
     };
 
-  checkWrapping =
-    pkgs.runCommandLocal "test-${lua.name}-wrapping"
-      {
-      }
-      ''
-        grep -- 'LUA_PATH=' ${wrappedHello}/bin/hello
-        touch $out
-      '';
+  checkWrapping = pkgs.runCommandLocal "test-${lua.name}-wrapping" { } ''
+    grep -- 'LUA_PATH=' ${wrappedHello}/bin/hello
+    touch $out
+  '';
 
   # checks that lua's setup-hook adds dependencies to LUA_PATH
   # Prevents the following regressions
@@ -100,24 +96,20 @@ pkgs.recurseIntoAttrs {
         touch $out
       '';
 
-  checkRelativeImports =
-    pkgs.runCommandLocal "test-${lua.name}-relative-imports"
-      {
-      }
-      ''
-        source ${./assert.sh}
+  checkRelativeImports = pkgs.runCommandLocal "test-${lua.name}-relative-imports" { } ''
+    source ${./assert.sh}
 
-        lua_vanilla_package_path="$(${lua}/bin/lua -e "print(package.path)")"
-        lua_with_module_package_path="$(${luaWithModule}/bin/lua -e "print(package.path)")"
+    lua_vanilla_package_path="$(${lua}/bin/lua -e "print(package.path)")"
+    lua_with_module_package_path="$(${luaWithModule}/bin/lua -e "print(package.path)")"
 
-        assertStringContains "$lua_vanilla_package_path" "./?.lua"
-        assertStringContains "$lua_vanilla_package_path" "./?/init.lua"
+    assertStringContains "$lua_vanilla_package_path" "./?.lua"
+    assertStringContains "$lua_vanilla_package_path" "./?/init.lua"
 
-        assertStringContains "$lua_with_module_package_path" "./?.lua"
-        assertStringContains "$lua_with_module_package_path" "./?/init.lua"
+    assertStringContains "$lua_with_module_package_path" "./?.lua"
+    assertStringContains "$lua_with_module_package_path" "./?/init.lua"
 
-        touch $out
-      '';
+    touch $out
+  '';
 
   # Check that a lua package's propagatedBuildInputs end up in LUA_PATH
   checkPropagatedBuildInputs =
