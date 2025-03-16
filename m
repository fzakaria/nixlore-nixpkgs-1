From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/72] postgresqlPackages.tds_fdw: modernize
Date: Sun, 16 Mar 2025 20:38:55 +0000
Message-ID: <390487.patch.83ed279f0e73@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/83ed279f0e73ae867f2d4808b88661abbacbcf9b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/tds_fdw.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
index 56b9c164d74a..35e4a4811c6e 100644
--- a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
@@ -1,11 +1,11 @@
 {
-  lib,
-  stdenv,
+  buildPostgresqlExtension,
   fetchFromGitHub,
-  postgresql,
   freetds,
+  lib,
+  postgresql,
+  stdenv,
   unstableGitUpdater,
-  buildPostgresqlExtension,
 }:
 
 buildPostgresqlExtension rec {
@@ -17,16 +17,16 @@ buildPostgresqlExtension rec {
   src = fetchFromGitHub {
     owner = "tds-fdw";
     repo = "tds_fdw";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-ruelOHueaHx1royLPvDM8Abd1rQD62R4KXgtHY9qqTw=";
   };
 
-  meta = with lib; {
+  meta = {
     description = "PostgreSQL foreign data wrapper to connect to TDS databases (Sybase and Microsoft SQL Server)";
     homepage = "https://github.com/tds-fdw/tds_fdw";
     changelog = "https://github.com/tds-fdw/tds_fdw/releases/tag/v${version}";
-    maintainers = [ maintainers.steve-chavez ];
+    maintainers = with lib.maintainers; [ steve-chavez ];
     platforms = postgresql.meta.platforms;
-    license = licenses.postgresql;
+    license = lib.licenses.postgresql;
   };
 }
