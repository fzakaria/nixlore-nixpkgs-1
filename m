From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.tsearch_extras: remove
Date: Sun, 15 Dec 2024 13:21:31 +0000
Message-ID: <365369.patch.f5e01f2e4790@nixpkgs.nixlore.dev>
In-Reply-To: <365369@nixpkgs.nixlore.dev>
References: <365369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365369/commits/f5e01f2e479006de32ab057e2b26c1681619e80e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been added in #22166 in 2017.

Upstream has archived the repo in 2020:
https://github.com/zulip/tsearch_extras/issues/7

This dependency is unused, abandoned and r-ryantm tries to "downgrade"
it: Let's remove it!
---
 pkgs/servers/sql/postgresql/ext/default.nix   |  2 --
 .../sql/postgresql/ext/tsearch_extras.nix     | 27 -------------------
 pkgs/top-level/aliases.nix                    |  2 +-
 3 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/servers/sql/postgresql/ext/tsearch_extras.nix

diff --git a/pkgs/servers/sql/postgresql/ext/default.nix b/pkgs/servers/sql/postgresql/ext/default.nix
index 4df9052ebb9a..c9cedba780c8 100644
--- a/pkgs/servers/sql/postgresql/ext/default.nix
+++ b/pkgs/servers/sql/postgresql/ext/default.nix
@@ -89,8 +89,6 @@ in {
 
     timescaledb_toolkit = super.callPackage ./timescaledb_toolkit.nix { };
 
-    tsearch_extras = super.callPackage ./tsearch_extras.nix { };
-
     tds_fdw = super.callPackage ./tds_fdw.nix { };
 
     pgrouting = super.callPackage ./pgrouting.nix { };
diff --git a/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix b/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
deleted file mode 100644
index ddde43a983b7..000000000000
--- a/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  postgresql,
-  buildPostgresqlExtension,
-}:
-
-buildPostgresqlExtension {
-  pname = "tsearch-extras";
-  version = "0.4";
-
-  src = fetchFromGitHub {
-    owner = "zulip";
-    repo = "tsearch_extras";
-    rev = "84e78f00931c4ef261d98197d6b5d94fc141f742"; # no release tag?
-    sha256 = "18j0saqblg3jhrz38splk173xjwdf32c67ymm18m8n5y94h8d2ba";
-  };
-
-  meta = with lib; {
-    description = "Provides a few PostgreSQL functions for a lower-level data full text search";
-    homepage = "https://github.com/zulip/tsearch_extras/";
-    license = licenses.postgresql;
-    platforms = postgresql.meta.platforms;
-    maintainers = with maintainers; [ DerTim1 ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0223bf7fcff5..115ad0035cb8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1028,7 +1028,7 @@ mapAliases {
   tex-match = throw "'tex-match' has been removed due to lack of maintenance upstream. Consider using 'hieroglyphic' instead"; # Added 2024-09-24
   texinfo5 = throw "'texinfo5' has been removed from nixpkgs"; # Added 2024-09-10
   timescaledb = postgresqlPackages.timescaledb;
-  tsearch_extras = postgresqlPackages.tsearch_extras;
+  tsearch_extras = throw "'tsearch_extras' has been removed from nixpkgs"; # Added 2024-12-15
 
   postgresql_12 = throw "postgresql_12 has been removed since it reached its EOL upstream"; # Added 2024-11-14
   postgresql_12_jit = throw "postgresql_12 has been removed since it reached its EOL upstream"; # Added 2024-11-14
