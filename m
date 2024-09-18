From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] grass: drop clang integer patch
Date: Wed, 18 Sep 2024 13:18:53 +0000
Message-ID: <342796.patch.160e8ad6140d@nixpkgs.nixlore.dev>
In-Reply-To: <342796@nixpkgs.nixlore.dev>
References: <342796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342796/commits/160e8ad6140dcadfeb478a6cebf064e6c86a9ab1
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is fixed in
https://github.com/OSGeo/grass/pull/3325

Closes #340475
---
 .../gis/grass/clang-integer-conversion.patch  | 21 -------------------
 pkgs/applications/gis/grass/default.nix       |  5 -----
 2 files changed, 26 deletions(-)
 delete mode 100644 pkgs/applications/gis/grass/clang-integer-conversion.patch

diff --git a/pkgs/applications/gis/grass/clang-integer-conversion.patch b/pkgs/applications/gis/grass/clang-integer-conversion.patch
deleted file mode 100644
index 85145f45c37d..000000000000
--- a/pkgs/applications/gis/grass/clang-integer-conversion.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff -ur a/db/drivers/mysql/db.c b/db/drivers/mysql/db.c
---- a/db/drivers/mysql/db.c	1969-12-31 19:00:01.000000000 -0500
-+++ b/db/drivers/mysql/db.c	2023-11-09 23:26:25.329700495 -0500
-@@ -52,9 +52,16 @@
- 
-         db_get_login2("mysql", name, &user, &password, &host, &port);
- 
-+        const char* errstr;
-+        unsigned int port_number = (unsigned int)strtonum(port, 0, 65536, &errstr);
-+        if (errstr != NULL) {
-+            db_d_append_error("%s", errstr);
-+            return DB_FAILED;
-+        }
-+
-         connection = mysql_init(NULL);
-         res = mysql_real_connect(connection, host, user, password,
--                                 connpar.dbname, port, NULL, 0);
-+                                 connpar.dbname, port_number, NULL, 0);
- 
-         if (res == NULL) {
-             db_d_append_error("%s\n%s", _("Connection failed."),
diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
index fd26e49fdbd8..e112a3629ba5 100644
--- a/pkgs/applications/gis/grass/default.nix
+++ b/pkgs/applications/gis/grass/default.nix
@@ -90,11 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  patches = lib.optionals stdenv.isDarwin [
-    # Fix conversion of const char* to unsigned int.
-    ./clang-integer-conversion.patch
-  ];
-
   configureFlags = [
     "--with-blas"
     "--with-cairo-ldflags=-lfontconfig"
