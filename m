From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/39] python312Packages.testing-common-database: modernize
Date: Sat, 24 Aug 2024 00:37:39 +0000
Message-ID: <336899.patch.42c5dd113b39@nixpkgs.nixlore.dev>
In-Reply-To: <336899@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899/commits/42c5dd113b39a5aaf6a54ca5ee01ea421e87ea49
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/testing-common-database/default.nix      | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/testing-common-database/default.nix b/pkgs/development/python-modules/testing-common-database/default.nix
index 021b3e7ef7e2..0555bd8ee025 100644
--- a/pkgs/development/python-modules/testing-common-database/default.nix
+++ b/pkgs/development/python-modules/testing-common-database/default.nix
@@ -2,11 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "testing.common.database";
   version = "2.0.3";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -15,9 +17,11 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace src/testing/common/database.py \
-      --replace "collections.Callable" "collections.abc.Callable"
+      --replace-fail "collections.Callable" "collections.abc.Callable"
   '';
 
+  build-system = [ setuptools ];
+
   # There are no unit tests
   doCheck = false;
 
