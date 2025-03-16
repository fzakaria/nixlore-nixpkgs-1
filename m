From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/72] postgresqlPackages.citus: modernize
Date: Sun, 16 Mar 2025 20:38:05 +0000
Message-ID: <390487.patch.f403641247f3@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/f403641247f3e665c516770b22c3ff70276f828f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/citus.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index 83e300bff8d5..f0feef2f904b 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -1,11 +1,11 @@
 {
-  lib,
-  stdenv,
+  buildPostgresqlExtension,
   curl,
   fetchFromGitHub,
+  lib,
   lz4,
   postgresql,
-  buildPostgresqlExtension,
+  stdenv,
 }:
 
 buildPostgresqlExtension rec {
@@ -15,7 +15,7 @@ buildPostgresqlExtension rec {
   src = fetchFromGitHub {
     owner = "citusdata";
     repo = "citus";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-SuJs6OCHKO7efQagsATgn/V9rgMyuXQIHGCEP9ME7tQ=";
   };
 
@@ -24,20 +24,20 @@ buildPostgresqlExtension rec {
     lz4
   ];
 
-  meta = with lib; {
+  meta = {
     # "Our soft policy for Postgres version compatibility is to support Citus'
     # latest release with Postgres' 3 latest releases."
     # https://www.citusdata.com/updates/v12-0/#deprecated_features
     broken =
-      versionOlder postgresql.version "15"
+      lib.versionOlder postgresql.version "15"
       ||
         # PostgreSQL 17 support issue upstream: https://github.com/citusdata/citus/issues/7708
         # Check after next package update.
-        (versionAtLeast postgresql.version "17" && version == "12.1.6");
+        (lib.versionAtLeast postgresql.version "17" && version == "12.1.6");
     description = "Distributed PostgreSQL as an extension";
     homepage = "https://www.citusdata.com/";
     changelog = "https://github.com/citusdata/citus/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.agpl3Only;
+    license = lib.licenses.agpl3Only;
     maintainers = [ ];
     inherit (postgresql.meta) platforms;
   };
