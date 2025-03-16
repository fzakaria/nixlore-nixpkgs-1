From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/72] postgresqlPackages.pg-semver: modernize
Date: Sun, 16 Mar 2025 20:38:15 +0000
Message-ID: <390487.patch.13ca9125caad@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/13ca9125caad853805931795a1313a8b1c6c00c5
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg-semver.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg-semver.nix b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
index d379981cd0df..ea8d4c70a4a2 100644
--- a/pkgs/servers/sql/postgresql/ext/pg-semver.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
@@ -1,10 +1,10 @@
 {
-  lib,
+  buildPostgresqlExtension,
   fetchFromGitHub,
+  lib,
   postgresql,
   postgresqlTestExtension,
   testers,
-  buildPostgresqlExtension,
 }:
 
 buildPostgresqlExtension (finalAttrs: {
@@ -14,7 +14,7 @@ buildPostgresqlExtension (finalAttrs: {
   src = fetchFromGitHub {
     owner = "theory";
     repo = "pg-semver";
-    rev = "refs/tags/v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-9f+QuGupjTUK3cQk7DFDrL7MOIwDE9SAUyVZ9RfrdDM=";
   };
 
