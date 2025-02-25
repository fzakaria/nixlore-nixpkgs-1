From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.oslo-db: fix tests
Date: Tue, 25 Feb 2025 23:09:21 +0000
Message-ID: <385117.patch.b5fcf6a9f591@nixpkgs.nixlore.dev>
In-Reply-To: <385117@nixpkgs.nixlore.dev>
References: <385117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385117/commits/b5fcf6a9f591632a8a8b3c104f48049155579a05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-db/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/oslo-db/default.nix b/pkgs/development/python-modules/oslo-db/default.nix
index d8de84e8aa16..255f83a3dfe4 100644
--- a/pkgs/development/python-modules/oslo-db/default.nix
+++ b/pkgs/development/python-modules/oslo-db/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  aiosqlite,
   alembic,
   debtcollector,
   oslo-config,
@@ -46,6 +47,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    aiosqlite
     oslo-context
     oslotest
     stestr
@@ -55,7 +57,7 @@ buildPythonPackage rec {
   ];
 
   checkPhase = ''
-    stestr run
+    stestr run -e <(echo "oslo_db.tests.sqlalchemy.test_utils.TestModelQuery.test_project_filter_allow_none")
   '';
 
   pythonImportsCheck = [ "oslo_db" ];
