From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.sqlalchemy-i18n: refactor
Date: Mon, 13 Jan 2025 04:45:54 +0000
Message-ID: <373360.patch.0888858ec16b@nixpkgs.nixlore.dev>
In-Reply-To: <373360@nixpkgs.nixlore.dev>
References: <373360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373360/commits/0888858ec16bf75555e815fd85e0f719a73b1b38
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sqlalchemy-i18n/default.nix               | 31 +++++++++++++++----
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy-i18n/default.nix b/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
index b3540712d926..65a9d6ef1410 100644
--- a/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
@@ -2,33 +2,52 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  setuptools,
   sqlalchemy,
   sqlalchemy-utils,
   six,
+  postgresql,
+  postgresqlTestHook,
+  psycopg2,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "sqlalchemy-i18n";
   version = "1.1.0";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "SQLAlchemy-i18n";
     inherit version;
-    sha256 = "de33376483a581ca14218d8f57a114466c5f72b674a95839b6c4564a6e67796f";
+    hash = "sha256-3jM3ZIOlgcoUIY2PV6EURmxfcrZ0qVg5tsRWSm5neW8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     sqlalchemy
     sqlalchemy-utils
     six
   ];
 
-  # tests require running a postgresql server
-  doCheck = false;
+  pythonImportsCheck = [ "sqlalchemy_i18n" ];
+
+  nativeCheckInputs = [
+    postgresql
+    postgresqlTestHook
+    psycopg2
+    pytestCheckHook
+  ];
+
+  env = {
+    PGDATABASE = "sqlalchemy_i18n_test";
+    postgresqlEnableTCP = 1;
+  };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/kvesteri/sqlalchemy-i18n";
     description = "Internationalization extension for SQLAlchemy models";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
   };
 }
