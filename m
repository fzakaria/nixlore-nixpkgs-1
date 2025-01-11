From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.auditwheel: refactor
Date: Sat, 11 Jan 2025 19:34:59 +0000
Message-ID: <373013.patch.71e486cd10cc@nixpkgs.nixlore.dev>
In-Reply-To: <373013@nixpkgs.nixlore.dev>
References: <373013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373013/commits/71e486cd10cc5d78490e25551c2d975a9a5ea9d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/auditwheel/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/auditwheel/default.nix b/pkgs/development/python-modules/auditwheel/default.nix
index c010fd7dce1d..831d9eeef95e 100644
--- a/pkgs/development/python-modules/auditwheel/default.nix
+++ b/pkgs/development/python-modules/auditwheel/default.nix
@@ -5,7 +5,7 @@
   fetchPypi,
   setuptools-scm,
   pyelftools,
-  importlib-metadata,
+  packaging,
   pretend,
   pytestCheckHook,
   # non-python dependencies
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   version = "6.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
@@ -29,7 +29,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools-scm ];
 
-  dependencies = [ pyelftools ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  dependencies = [
+    packaging
+    pyelftools
+  ];
 
   nativeCheckInputs = [
     pretend
