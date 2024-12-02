From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ejabberd: with* use proper acronym/initialism casing
Date: Mon, 02 Dec 2024 19:00:57 +0000
Message-ID: <361174.patch.c3d2007d02e4@nixpkgs.nixlore.dev>
In-Reply-To: <361174@nixpkgs.nixlore.dev>
References: <361174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361174/commits/c3d2007d02e474273f4cb7f570405bc5d290c2a0
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix | 36 ++++++++++++++--------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index dee0cad6572c..d22d8c866e61 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -22,19 +22,19 @@
   fetchpatch2,
   beamPackages,
   nixosTests,
-  withMysql ? false,
-  withPgsql ? false,
-  withSqlite ? false,
+  withMySQL ? false,
+  withPostgreSQL ? false,
+  withSQLite ? false,
   sqlite,
-  withPam ? false,
+  withPAM ? false,
   pam,
   withZlib ? true,
   zlib,
-  withSip ? false,
+  withSIP ? false,
   withLua ? false,
   withTools ? false,
   withRedis ? false,
-  withImagemagick ? false,
+  withImageMagick ? false,
   imagemagick,
 }:
 
@@ -157,12 +157,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [ beamPackages.erlang ]
     ++ builtins.attrValues beamDeps
-    ++ lib.optional withMysql allBeamDeps.p1_mysql
-    ++ lib.optional withPgsql allBeamDeps.p1_pgsql
-    ++ lib.optional withSqlite allBeamDeps.sqlite3
-    ++ lib.optional withPam allBeamDeps.epam
+    ++ lib.optional withMySQL allBeamDeps.p1_mysql
+    ++ lib.optional withPostgreSQL allBeamDeps.p1_pgsql
+    ++ lib.optional withSQLite allBeamDeps.sqlite3
+    ++ lib.optional withPAM allBeamDeps.epam
     ++ lib.optional withZlib allBeamDeps.ezlib
-    ++ lib.optional withSip allBeamDeps.esip
+    ++ lib.optional withSIP allBeamDeps.esip
     ++ lib.optional withLua allBeamDeps.luerl
     ++ lib.optional withRedis allBeamDeps.eredis;
 
@@ -178,16 +178,16 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   configureFlags = [
-    (lib.enableFeature withMysql "mysql")
-    (lib.enableFeature withPgsql "pgsql")
-    (lib.enableFeature withSqlite "sqlite")
-    (lib.enableFeature withPam "pam")
+    (lib.enableFeature withMySQL "mysql")
+    (lib.enableFeature withPostgreSQL "pgsql")
+    (lib.enableFeature withSQLite "sqlite")
+    (lib.enableFeature withPAM "pam")
     (lib.enableFeature withZlib "zlib")
-    (lib.enableFeature withSip "sip")
+    (lib.enableFeature withSIP "sip")
     (lib.enableFeature withLua "lua")
     (lib.enableFeature withTools "tools")
     (lib.enableFeature withRedis "redis")
-  ] ++ lib.optional withSqlite "--with-sqlite3=${sqlite.dev}";
+  ] ++ lib.optional withSQLite "--with-sqlite3=${sqlite.dev}";
 
   enableParallelBuilding = true;
 
@@ -205,7 +205,7 @@ stdenv.mkDerivation (finalAttrs: {
       -e '2iexport PATH=${ctlpath}:$PATH' \
       -e "s,\(^ *ERL_LIBS=.*\),\1:$ERL_LIBS," \
       $out/sbin/ejabberdctl
-    ${lib.optionalString withImagemagick ''wrapProgram $out/lib/ejabberd-*/priv/bin/captcha.sh --prefix PATH : "${
+    ${lib.optionalString withImageMagick ''wrapProgram $out/lib/ejabberd-*/priv/bin/captcha.sh --prefix PATH : "${
       lib.makeBinPath [ imagemagick ]
     }"''}
   '';
