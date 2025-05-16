From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pgvector: 0.3.6 -> 0.4.1
Date: Fri, 16 May 2025 15:49:19 +0000
Message-ID: <407658.patch.0a6fd89773f2@nixpkgs.nixlore.dev>
In-Reply-To: <407658@nixpkgs.nixlore.dev>
References: <407658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407658/commits/0a6fd89773f218219453e56bd552f88c44f1f071
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pgvector/pgvector-python/blob/refs/tags/v0.4.1/CHANGELOG.md
---
 .../python-modules/pgvector/default.nix            | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
index 48381cea69c0..3e7d1ab27804 100644
--- a/pkgs/development/python-modules/pgvector/default.nix
+++ b/pkgs/development/python-modules/pgvector/default.nix
@@ -13,8 +13,10 @@
   asyncpg,
   django,
   peewee,
+  pg8000,
   postgresql,
   postgresqlTestHook,
+  psycopg-pool,
   psycopg,
   psycopg2,
   pytest-asyncio,
@@ -26,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "pgvector";
-  version = "0.3.6";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pgvector";
     repo = "pgvector-python";
     tag = "v${version}";
-    hash = "sha256-ho0UgamZxsN+pv7QkpsDnN7f+I+SrexA2gVtmJF8/3Q=";
+    hash = "sha256-QbNzEQctKgxdH1cpMmf2Yg05Q3KOT9tGtK4YSr9GiC4=";
   };
 
   build-system = [ setuptools ];
@@ -44,8 +46,10 @@ buildPythonPackage rec {
     asyncpg
     django
     peewee
+    pg8000
     psycopg
     psycopg2
+    psycopg-pool
     (postgresql.withPackages (p: with p; [ pgvector ]))
     postgresqlTestHook
     pytest-asyncio
@@ -61,6 +65,12 @@ buildPythonPackage rec {
     postgresqlTestUserOptions = "LOGIN SUPERUSER";
   };
 
+  disabledTestPaths = [
+    # DB error
+    "tests/test_pg8000.py"
+    "tests/test_sqlalchemy.py"
+  ];
+
   pythonImportsCheck = [ "pgvector" ];
 
   __darwinAllowLocalNetworking = true;
