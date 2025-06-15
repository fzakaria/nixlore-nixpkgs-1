From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.asdf-standard: refactor
Date: Sun, 15 Jun 2025 02:01:26 +0000
Message-ID: <416845.patch.70c470b0f40f@nixpkgs.nixlore.dev>
In-Reply-To: <416845@nixpkgs.nixlore.dev>
References: <416845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416845/commits/70c470b0f40f7149db9e102dd4252afc559f6edf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 .../python-modules/asdf-standard/default.nix          | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/asdf-standard/default.nix b/pkgs/development/python-modules/asdf-standard/default.nix
index 1f2af9ac5f11..c7355350b6e6 100644
--- a/pkgs/development/python-modules/asdf-standard/default.nix
+++ b/pkgs/development/python-modules/asdf-standard/default.nix
@@ -2,17 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  importlib-resources,
-  pythonOlder,
   setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "asdf-standard";
   version = "1.3.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "asdf_standard";
@@ -20,9 +16,7 @@ buildPythonPackage rec {
     hash = "sha256-WViWHzmd6tIACnhyTaN/Wu6wSZp4C72a5Pw+y+Pq7WQ=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = lib.optionals (pythonOlder "3.9") [ importlib-resources ];
+  build-system = [ setuptools-scm ];
 
   # Circular dependency on asdf
   doCheck = false;
@@ -32,6 +26,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Standards document describing ASDF";
     homepage = "https://github.com/asdf-format/asdf-standard";
+    changelog = "https://github.com/asdf-format/asdf-standard/releases/tag/${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
   };
