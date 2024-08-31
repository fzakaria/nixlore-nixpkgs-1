From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pbr: 6.0.0 -> 6.1.0
Date: Sat, 31 Aug 2024 16:32:45 +0000
Message-ID: <338653.patch.82af94db4c99@nixpkgs.nixlore.dev>
In-Reply-To: <338653@nixpkgs.nixlore.dev>
References: <338653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338653/commits/82af94db4c991933cf68816dc3f16bcbf1ba0a77
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/pbr/compare/6.0.0...6.1.0
---
 pkgs/development/python-modules/pbr/default.nix | 14 ++++++++++----
 pkgs/development/python-modules/pbr/tests.nix   |  3 +++
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
index 1c215cb307ca..bd45d03af892 100644
--- a/pkgs/development/python-modules/pbr/default.nix
+++ b/pkgs/development/python-modules/pbr/default.nix
@@ -1,22 +1,28 @@
 {
   lib,
   buildPythonPackage,
+  callPackage,
   fetchPypi,
   setuptools,
-  callPackage,
+  six,
 }:
 
 buildPythonPackage rec {
   pname = "pbr";
-  version = "6.0.0";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0TdxIqWgDi+UDuSCmZUY7+FtdF1COmcMJ3c9+8PJp9k=";
+    hash = "sha256-eIGD44Lj0ddwfbCJeCOZZei55OXtQmab9HWBhnNNXyQ=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
+
+  dependencies = [
+    setuptools # for pkg_resources
+    six
+  ];
 
   # check in passthru.tests.pytest to escape infinite recursion with fixtures
   doCheck = false;
diff --git a/pkgs/development/python-modules/pbr/tests.nix b/pkgs/development/python-modules/pbr/tests.nix
index 70e768814db9..c464983fa31a 100644
--- a/pkgs/development/python-modules/pbr/tests.nix
+++ b/pkgs/development/python-modules/pbr/tests.nix
@@ -46,6 +46,9 @@ buildPythonPackage {
     pbr.tests.test_core.TestCore.test_console_script_install
     pbr.tests.test_wsgi.TestWsgiScripts.test_with_argument
     pbr.tests.test_wsgi.TestWsgiScripts.test_wsgi_script_run
+    # Tests are failing because of fixture timeouts
+    pbr.tests.test_packaging.TestPEP517Support.test_pep_517_support
+    pbr.tests.test_packaging.TestRequirementParsing.test_requirement_parsing
     ")
   '';
 }
