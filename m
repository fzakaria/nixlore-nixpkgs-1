From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-randomly: 3.13.0 -> 3.15.0
Date: Fri, 24 May 2024 08:32:15 +0000
Message-ID: <314225.patch.84de7aaeb6f2@nixpkgs.nixlore.dev>
In-Reply-To: <314225@nixpkgs.nixlore.dev>
References: <314225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314225/commits/84de7aaeb6f2fab663ae7b25e3680f1af77bd85b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytest-dev/pytest-randomly/compare/refs/tags/3.13.0...3.15.0

Changelog: https://github.com/pytest-dev/pytest-randomly/blob/3.15.0/CHANGELOG.rst
---
 .../pytest-randomly/default.nix               | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-randomly/default.nix b/pkgs/development/python-modules/pytest-randomly/default.nix
index b2ecfb4edb50..e2a3cb6850c6 100644
--- a/pkgs/development/python-modules/pytest-randomly/default.nix
+++ b/pkgs/development/python-modules/pytest-randomly/default.nix
@@ -5,7 +5,9 @@
   faker,
   fetchFromGitHub,
   importlib-metadata,
+  model-bakery,
   numpy,
+  pytest,
   pytest-xdist,
   pytestCheckHook,
   pythonOlder,
@@ -14,25 +16,28 @@
 
 buildPythonPackage rec {
   pname = "pytest-randomly";
-  version = "3.13.0";
-  format = "pyproject";
+  version = "3.15.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
-    repo = pname;
     owner = "pytest-dev";
-    rev = version;
-    hash = "sha256-bxbW22Nf/0hfJYSiz3xdrNCzrb7vZwuVvSIrWl0Bkv4=";
+    repo = "pytest-randomly";
+    rev = "refs/tags/${version}";
+    hash = "sha256-/5EZ5rRrk8H6YbZIfZlndc9g+5amRb3Gtw3/ZMiiRxs=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
+  build-input = [ pytest ];
+
+  dependencies = lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
 
   nativeCheckInputs = [
     factory-boy
     faker
+    model-bakery
     numpy
     pytest-xdist
     pytestCheckHook
@@ -47,9 +52,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pytest_randomly" ];
 
   meta = with lib; {
-    changelog = "https://github.com/pytest-dev/pytest-randomly/blob/${version}/CHANGELOG.rst";
     description = "Pytest plugin to randomly order tests and control random.seed";
     homepage = "https://github.com/pytest-dev/pytest-randomly";
+    changelog = "https://github.com/pytest-dev/pytest-randomly/blob/${version}/CHANGELOG.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ sternenseemann ];
   };
