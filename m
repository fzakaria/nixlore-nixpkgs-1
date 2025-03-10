From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages.pg-semver: remove useless passthru test
Date: Mon, 10 Mar 2025 21:13:20 +0000
Message-ID: <388809.patch.5a268f93659e@nixpkgs.nixlore.dev>
In-Reply-To: <388809@nixpkgs.nixlore.dev>
References: <388809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388809/commits/5a268f93659e408d44089e6846b3cbbfe46ad2f1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no binary for the pg-semver extension, so a version tester
passthru test will always fail.
---
 pkgs/servers/sql/postgresql/ext/pg-semver.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg-semver.nix b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
index 50f48fb3172d..d379981cd0df 100644
--- a/pkgs/servers/sql/postgresql/ext/pg-semver.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
@@ -19,7 +19,6 @@ buildPostgresqlExtension (finalAttrs: {
   };
 
   passthru.tests = {
-    version = testers.testVersion { package = finalAttrs.finalPackage; };
     extension = postgresqlTestExtension {
       inherit (finalAttrs) finalPackage;
       sql = "CREATE EXTENSION semver;";
