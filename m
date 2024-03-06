From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lua: fix whitespace
Date: Wed, 06 Mar 2024 21:52:43 +0000
Message-ID: <293865.patch.a1c48698e6a7@nixpkgs.nixlore.dev>
In-Reply-To: <293865@nixpkgs.nixlore.dev>
References: <293865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293865/commits/a1c48698e6a73ff3a9f3908555c5404df4bc269e
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/interpreter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index ec9da0cb11b5..6ff672c8d466 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs:
 
   # we can't pass flags to the lua makefile because for portability, everything is hardcoded
   postPatch = ''
-    sed -e '/#define LUA_ROOT/c #define LUA_ROOT "${placeholder "out"}/"' -i src/luaconf.h  
+    sed -e '/#define LUA_ROOT/c #define LUA_ROOT "${placeholder "out"}/"' -i src/luaconf.h
   '' + lib.optionalString (!stdenv.isDarwin && !staticOnly) ''
     # Add a target for a shared library to the Makefile.
     sed -e '1s/^/LUA_SO = liblua.so/' \
