From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-celery: 0.1.0 -> 1.1.1
Date: Sat, 17 Aug 2024 09:28:40 +0000
Message-ID: <335330.patch.f9efbc90b4c8@nixpkgs.nixlore.dev>
In-Reply-To: <335330@nixpkgs.nixlore.dev>
References: <335330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335330/commits/f9efbc90b4c85e49949da97fea81ede49885d14f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: celery/pytest-celery@refs/tags/v0.1.0...v1.1.1

Changelog: https://github.com/celery/pytest-celery/blob/v1.1.1/Changelog.rst
---
 .../python-modules/pytest-celery/default.nix  | 47 +++++++++++++++----
 1 file changed, 38 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-celery/default.nix b/pkgs/development/python-modules/pytest-celery/default.nix
index 12b7c581ab38..14241ea1465b 100644
--- a/pkgs/development/python-modules/pytest-celery/default.nix
+++ b/pkgs/development/python-modules/pytest-celery/default.nix
@@ -1,37 +1,66 @@
 {
   lib,
   buildPythonPackage,
+  celery,
+  debugpy,
+  docker,
   fetchFromGitHub,
-  flit-core,
+  poetry-core,
+  psutil,
+  pytest-cov-stub,
+  pytest-docker-tools,
+  pytest,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  tenacity,
 }:
 
 buildPythonPackage rec {
   pname = "pytest-celery";
-  version = "0.1.0";
+  version = "1.1.1";
+  pyproject = true;
 
-  format = "pyproject";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "celery";
     repo = "pytest-celery";
-    rev = "v${version}";
-    hash = "sha256-vzWwkOS3BLOInaFDk+PegvEmC88ZZ1sG1CmHwhn7r9w=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-LLbT2GjKvG8RisAgsCxI3iybJLLjbESZ9tCBKub8bj8=";
   };
 
   postPatch = ''
-    # avoid infinite recursion with celery
+    # Avoid infinite recursion with celery
     substituteInPlace pyproject.toml \
-      --replace '"celery >= 4.4.0"' ""
+      --replace 'celery = { version = "*" }' ""
   '';
 
-  nativeBuildInputs = [ flit-core ];
+  pythonRelaxDeps = [
+    "debugpy"
+    "setuptools"
+  ];
 
-  # This package has nothing to test or import.
+  build-system = [ poetry-core ];
+
+  buildInput = [ pytest ];
+
+  dependencies = [
+    debugpy
+    docker
+    psutil
+    pytest-docker-tools
+    setuptools
+    tenacity
+  ];
+
+  # Infinite recursion with celery
   doCheck = false;
 
   meta = with lib; {
     description = "Pytest plugin to enable celery.contrib.pytest";
     homepage = "https://github.com/celery/pytest-celery";
+    changelog = "https://github.com/celery/pytest-celery/blob/v${version}/Changelog.rst";
     license = licenses.mit;
     maintainers = [ ];
   };
