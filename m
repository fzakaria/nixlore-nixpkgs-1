From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lua54Packages.luarocksCheckHook: remove unused callPackage
Date: Wed, 18 Jun 2025 12:07:58 +0000
Message-ID: <417818.patch.c6918cc335cf@nixpkgs.nixlore.dev>
In-Reply-To: <417818@nixpkgs.nixlore.dev>
References: <417818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417818/commits/c6918cc335cfaae159dc5420efe32a8e42b810ad
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lua-5/hooks/default.nix            | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/hooks/default.nix b/pkgs/development/interpreters/lua-5/hooks/default.nix
index cdc44e344d62..9f7396f2a518 100644
--- a/pkgs/development/interpreters/lua-5/hooks/default.nix
+++ b/pkgs/development/interpreters/lua-5/hooks/default.nix
@@ -1,9 +1,7 @@
 # Hooks for building lua packages.
 {
   lua,
-  lib,
   makeSetupHook,
-  runCommand,
 }:
 
 let
@@ -21,11 +19,8 @@ in
 
   # luarocks installs data in a non-overridable location. Until a proper luarocks patch,
   # we move the files around ourselves
-  luarocksMoveDataFolder = callPackage (
-    { }:
-    makeSetupHook {
-      name = "luarocks-move-rock";
-      propagatedBuildInputs = [ ];
-    } ./luarocks-move-data.sh
-  ) { };
+  luarocksMoveDataFolder = makeSetupHook {
+    name = "luarocks-move-rock";
+    propagatedBuildInputs = [ ];
+  } ./luarocks-move-data.sh;
 }
