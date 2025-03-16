From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/72] postgresqlPackages.pg_repack: fix update script
Date: Sun, 16 Mar 2025 20:37:58 +0000
Message-ID: <390487.patch.74b4466fe99e@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/74b4466fe99eff242fb73a130f93dc98a885599a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_repack.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_repack.nix b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
index f7cb29c40ad5..388a82cb29cb 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_repack.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
@@ -6,6 +6,7 @@
   postgresqlTestExtension,
   testers,
   buildPostgresqlExtension,
+  gitUpdater,
 }:
 
 buildPostgresqlExtension (finalAttrs: {
@@ -21,6 +22,10 @@ buildPostgresqlExtension (finalAttrs: {
     sha256 = "sha256-wfjiLkx+S3zVrAynisX1GdazueVJ3EOwQEPcgUQt7eA=";
   };
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "ver_";
+  };
+
   passthru.tests = {
     version = testers.testVersion {
       package = finalAttrs.finalPackage;
