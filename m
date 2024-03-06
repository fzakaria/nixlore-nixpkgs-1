From: "Dmitry Shachnev" <mitya57@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiosql: Enable PostgreSQL tests with three backends
Date: Wed, 06 Mar 2024 10:06:12 +0000
Message-ID: <293718.patch.c11de9894cc5@nixpkgs.nixlore.dev>
In-Reply-To: <293718@nixpkgs.nixlore.dev>
References: <293718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293718/commits/c11de9894cc51c75becdc29c652caaf4e9c43431
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, move pg8000 from propagatedBuildInputs to nativeCheckInputs. It is
just one of many supported backends, so it is an optional dependency.
---
 pkgs/development/python-modules/aiosql/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosql/default.nix b/pkgs/development/python-modules/aiosql/default.nix
index 1ffaae51334c..dd9a5a3761de 100644
--- a/pkgs/development/python-modules/aiosql/default.nix
+++ b/pkgs/development/python-modules/aiosql/default.nix
@@ -3,7 +3,10 @@
   buildPythonPackage,
   fetchFromGitHub,
   pg8000,
+  psycopg,
+  psycopg2,
   pytest-asyncio,
+  pytest-postgresql,
   pytestCheckHook,
   pythonOlder,
   setuptools,
@@ -40,10 +43,12 @@ buildPythonPackage rec {
     sphinxHook
   ];
 
-  propagatedBuildInputs = [ pg8000 ];
-
   nativeCheckInputs = [
+    pg8000
+    psycopg
+    psycopg2
     pytest-asyncio
+    pytest-postgresql
     pytestCheckHook
   ];
 
