From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/72] postgresqlPackages.pgrouting: modernize
Date: Sun, 16 Mar 2025 20:38:42 +0000
Message-ID: <390487.patch.e05060a735ba@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/e05060a735ba5760448d2587110efe6c3952b872
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgrouting.nix | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
index 4aef42af2579..47aadc39a81f 100644
--- a/pkgs/servers/sql/postgresql/ext/pgrouting.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
@@ -1,12 +1,12 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  postgresql,
-  perl,
-  cmake,
   boost,
   buildPostgresqlExtension,
+  cmake,
+  fetchFromGitHub,
+  lib,
+  perl,
+  postgresql,
+  stdenv,
 }:
 
 buildPostgresqlExtension rec {
@@ -22,16 +22,16 @@ buildPostgresqlExtension rec {
   src = fetchFromGitHub {
     owner = "pgRouting";
     repo = "pgrouting";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-jaevnDCJ6hRQeDhdAkvMTvnnFWElMNvo9gZRW53proQ=";
   };
 
-  meta = with lib; {
+  meta = {
     description = "PostgreSQL/PostGIS extension that provides geospatial routing functionality";
     homepage = "https://pgrouting.org/";
     changelog = "https://github.com/pgRouting/pgrouting/releases/tag/v${version}";
-    maintainers = with maintainers; teams.geospatial.members ++ [ steve-chavez ];
+    maintainers = with lib.maintainers; lib.teams.geospatial.members ++ [ steve-chavez ];
     platforms = postgresql.meta.platforms;
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
   };
 }
