From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/72] postgresqlPackages.pg_libversion: modernize
Date: Sun, 16 Mar 2025 20:38:24 +0000
Message-ID: <390487.patch.329750763e3d@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/329750763e3d9e599e0cc94580ca8cc154f384c4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/sql/postgresql/ext/pg_libversion.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_libversion.nix b/pkgs/servers/sql/postgresql/ext/pg_libversion.nix
index 2360944e555d..979a48128bb1 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_libversion.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_libversion.nix
@@ -1,12 +1,12 @@
 {
-  lib,
-  stdenv,
+  buildPostgresqlExtension,
   fetchFromGitHub,
   gitUpdater,
+  lib,
+  libversion,
   pkg-config,
   postgresql,
-  libversion,
-  buildPostgresqlExtension,
+  stdenv,
 }:
 
 buildPostgresqlExtension (finalAttrs: {
@@ -16,7 +16,7 @@ buildPostgresqlExtension (finalAttrs: {
   src = fetchFromGitHub {
     owner = "repology";
     repo = "postgresql-libversion";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-3nqXaBwPRUSo6wUY5YMjJ/nFFKmhgP1zFKapD+RqSDw=";
   };
 
@@ -30,11 +30,11 @@ buildPostgresqlExtension (finalAttrs: {
 
   passthru.updateScript = gitUpdater { };
 
-  meta = with lib; {
+  meta = {
     description = "PostgreSQL extension with support for version string comparison";
     homepage = "https://github.com/repology/postgresql-libversion";
-    license = licenses.mit;
-    maintainers = [ maintainers.jopejoe1 ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jopejoe1 ];
     platforms = postgresql.meta.platforms;
   };
 })
