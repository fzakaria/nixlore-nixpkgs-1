From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] psqlodbc: 16.00.0000 -> 17.00.0002
Date: Wed, 27 Nov 2024 20:16:57 +0000
Message-ID: <359659.patch.e9da71e08695@nixpkgs.nixlore.dev>
In-Reply-To: <359659@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659/commits/e9da71e086951afc23af61cf86fd642d07ddf5ed
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version is not available from odbc/versions.old/.., thus move
to fetchFromGitHub.

No changelog found anywhere.
---
 pkgs/by-name/ps/psqlodbc/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
index 1f9e3ab13666..7562771762f6 100644
--- a/pkgs/by-name/ps/psqlodbc/package.nix
+++ b/pkgs/by-name/ps/psqlodbc/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   postgresql,
   openssl,
   withLibiodbc ? false,
@@ -14,11 +15,13 @@ assert lib.xor withLibiodbc withUnixODBC;
 
 stdenv.mkDerivation rec {
   pname = "psqlodbc";
-  version = "16.00.0000";
+  version = "${builtins.replaceStrings [ "_" ] [ "." ] (lib.strings.removePrefix "REL-" src.tag)}";
 
-  src = fetchurl {
-    url = "mirror://postgresql/odbc/versions.old/src/${pname}-${version}.tar.gz";
-    hash = "sha256-r9iS+J0uzujT87IxTxvVvy0CIBhyxuNDHlwxCW7KTIs=";
+  src = fetchFromGitHub {
+    owner = "postgresql-interfaces";
+    repo = "psqlodbc";
+    tag = "REL-17_00_0002";
+    hash = "sha256-zCjoX+Ew8sS5TWkFSgoqUN5ukEF38kq+MdfgCQQGv9w=";
   };
 
   buildInputs =
@@ -29,6 +32,10 @@ stdenv.mkDerivation rec {
     ++ lib.optional withLibiodbc libiodbc
     ++ lib.optional withUnixODBC unixODBC;
 
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
   passthru = lib.optionalAttrs withUnixODBC {
     fancyName = "PostgreSQL";
     driver = "lib/psqlodbcw.so";
