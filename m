From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/72] postgresqlPackages.pg_bigm: modernize
Date: Sun, 16 Mar 2025 20:38:17 +0000
Message-ID: <390487.patch.fdc0616a1719@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/fdc0616a17198f0c66715764aaefef21ad460c09
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_bigm.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
index e4c12f676d07..68daf6bcb3d0 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
@@ -1,8 +1,8 @@
 {
-  lib,
+  buildPostgresqlExtension,
   fetchFromGitHub,
+  lib,
   postgresql,
-  buildPostgresqlExtension,
 }:
 
 buildPostgresqlExtension rec {
@@ -12,17 +12,17 @@ buildPostgresqlExtension rec {
   src = fetchFromGitHub {
     owner = "pgbigm";
     repo = "pg_bigm";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-5Uy1DmGZR4WdtRUvNdZ5b9zBHJUb9idcEzW20rkreBs=";
   };
 
   makeFlags = [ "USE_PGXS=1" ];
 
-  meta = with lib; {
+  meta = {
     description = "Text similarity measurement and index searching based on bigrams";
     homepage = "https://pgbigm.osdn.jp/";
     maintainers = [ ];
     platforms = postgresql.meta.platforms;
-    license = licenses.postgresql;
+    license = lib.licenses.postgresql;
   };
 }
