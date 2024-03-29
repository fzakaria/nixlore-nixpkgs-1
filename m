From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: accept structured luarocks config
Date: Fri, 29 Mar 2024 23:42:51 +0000
Message-ID: <288669.c2027825041@nixpkgs.nixlore.dev>
In-Reply-To: <288669@nixpkgs.nixlore.dev>
References: <288669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288669#issuecomment-2027825041
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the override was erasing the existing value, best to do a recursiveUpdate. As a quickfix you can do
```
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 722c3d4940f0..7062fcbe404c 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -353,11 +353,13 @@ in
   });
 
   luadbi-mysql = prev.luadbi-mysql.overrideAttrs (oa: {
-    luarocksConfig.variables = {
-      # Can't just be /include and /lib, unfortunately needs the trailing 'mysql'
-      MYSQL_INCDIR = "${libmysqlclient.dev}/include/mysql";
-      MYSQL_LIBDIR = "${libmysqlclient}/lib/mysql";
-    };
+    luarocksConfig = oa.luarocksConfig // {
+        variables = {
+          # Can't just be /include and /lib, unfortunately needs the trailing 'mysql'
+          MYSQL_INCDIR = "${libmysqlclient.dev}/include/mysql";
+          MYSQL_LIBDIR = "${libmysqlclient}/lib/mysql";
+        };
+      };
     buildInputs = oa.buildInputs ++ [
       mariadb.client
       libmysqlclient
```
