From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/72] postgresqlPackages.citus: 13.0.0 -> 13.0.2
Date: Sun, 16 Mar 2025 20:37:56 +0000
Message-ID: <390487.patch.52083ce93881@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/52083ce9388169bec5ee315843d2becb51fbdb10
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/citus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index 7877f48a7620..83e300bff8d5 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -10,13 +10,13 @@
 
 buildPostgresqlExtension rec {
   pname = "citus";
-  version = "13.0.0";
+  version = "13.0.2";
 
   src = fetchFromGitHub {
     owner = "citusdata";
     repo = "citus";
     rev = "v${version}";
-    hash = "sha256-1if/rYMQV1RG4ZkjqTFuFYu5f1JhJiMF4rCVo8gp7+8=";
+    hash = "sha256-SuJs6OCHKO7efQagsATgn/V9rgMyuXQIHGCEP9ME7tQ=";
   };
 
   buildInputs = [
@@ -29,7 +29,7 @@ buildPostgresqlExtension rec {
     # latest release with Postgres' 3 latest releases."
     # https://www.citusdata.com/updates/v12-0/#deprecated_features
     broken =
-      versionOlder postgresql.version "14"
+      versionOlder postgresql.version "15"
       ||
         # PostgreSQL 17 support issue upstream: https://github.com/citusdata/citus/issues/7708
         # Check after next package update.
