From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/72] postgresqlPackages.sqlite_fdw: modernize
Date: Sun, 16 Mar 2025 20:38:53 +0000
Message-ID: <390487.patch.7cf6a754321a@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/7cf6a754321ab98d924bfa926697e3d1cbb5c06f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix b/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
index bb25a600ecef..efac33fa7759 100644
--- a/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
@@ -1,9 +1,9 @@
 {
-  lib,
+  buildPostgresqlExtension,
   fetchFromGitHub,
-  sqlite,
+  lib,
   postgresql,
-  buildPostgresqlExtension,
+  sqlite,
 }:
 
 buildPostgresqlExtension rec {
@@ -13,7 +13,7 @@ buildPostgresqlExtension rec {
   src = fetchFromGitHub {
     owner = "pgspider";
     repo = "sqlite_fdw";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-zPVIFzUv6UFFHq0Zi5MeQOcvgsfZAKGkkNIGxkTJ+oo=";
   };
 
