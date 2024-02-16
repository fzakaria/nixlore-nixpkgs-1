From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mariadb: 1.1.4 -> 1.1.10
Date: Fri, 16 Feb 2024 10:55:18 +0000
Message-ID: <289256.patch.631add00abcf@nixpkgs.nixlore.dev>
In-Reply-To: <289256@nixpkgs.nixlore.dev>
References: <289256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289256/commits/631add00abcf312bbbf3892ecbd8eab38dec9aa4
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mariadb/default.nix         | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
index a2027a59f02f..0e5a30755fb5 100644
--- a/pkgs/development/python-modules/mariadb/default.nix
+++ b/pkgs/development/python-modules/mariadb/default.nix
@@ -3,24 +3,24 @@
   fetchPypi,
   libmysqlclient,
   lib,
-  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "mariadb";
-  version = "1.1.4";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
+  version = "1.1.10";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-c6CsvSrOOB7BvPxhztenmlGeZsAsJOEq5tJ7qgNxeHY=";
-    extension = "zip";
+    hash = "sha256-ozKJPj73zreXCrS9fIRLy0vWigUcpRMTVm+YCNdBHy0=";
   };
 
+  # Should be in buildInputs, but was found by its executables
   nativeBuildInputs = [ libmysqlclient ];
 
+  dependencies = [ setuptools ];
+
   # Requires a running MariaDB instance
   doCheck = false;
 
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "MariaDB Connector/Python";
     homepage = "https://github.com/mariadb-corporation/mariadb-connector-python";
-    license = licenses.lgpl21Only;
-    maintainers = with maintainers; [ vanilla ];
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ ];
   };
 }
