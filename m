From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.sqlite_fdw: 2.4.0 -> 2.5.0
Date: Wed, 11 Dec 2024 19:58:43 +0000
Message-ID: <364337.patch.47b88fb0ebbf@nixpkgs.nixlore.dev>
In-Reply-To: <364337@nixpkgs.nixlore.dev>
References: <364337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364337/commits/47b88fb0ebbf7d40ca5fcd1d9ad03efe97546010
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/pgspider/sqlite_fdw/releases/tag/v2.5.0
---
 pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix b/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
index d33925a5d6bb..bb25a600ecef 100644
--- a/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
@@ -8,14 +8,13 @@
 
 buildPostgresqlExtension rec {
   pname = "sqlite_fdw";
-  # TODO: Check whether PostgreSQL 17 is still broken after next update.
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "pgspider";
     repo = "sqlite_fdw";
     rev = "v${version}";
-    hash = "sha256-u51rcKUH2nZyZbI2g3crzHt5jiacbTq4xmfP3JgqnnM=";
+    hash = "sha256-zPVIFzUv6UFFHq0Zi5MeQOcvgsfZAKGkkNIGxkTJ+oo=";
   };
 
   buildInputs = [ sqlite ];
@@ -29,6 +28,5 @@ buildPostgresqlExtension rec {
     maintainers = with lib.maintainers; [ apfelkuchen6 ];
     platforms = lib.platforms.unix;
     license = lib.licenses.postgresql;
-    broken = lib.versionAtLeast postgresql.version "17";
   };
 }
