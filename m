From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] python311Packages.openstacksdk: 3.3.0 -> 4.0.0
Date: Fri, 30 Aug 2024 21:20:25 +0000
Message-ID: <338474.patch.de188ad0d237@nixpkgs.nixlore.dev>
In-Reply-To: <338474@nixpkgs.nixlore.dev>
References: <338474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338474/commits/de188ad0d237d85b48bab990e195981e0779bf74
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/openstacksdk/compare/3.3.0...4.0.0
---
 .../python-modules/openstacksdk/default.nix           | 11 ++++++-----
 .../development/python-modules/openstacksdk/tests.nix |  1 +
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/openstacksdk/default.nix b/pkgs/development/python-modules/openstacksdk/default.nix
index 5bf0f23accba..121f64dd535b 100644
--- a/pkgs/development/python-modules/openstacksdk/default.nix
+++ b/pkgs/development/python-modules/openstacksdk/default.nix
@@ -23,10 +23,10 @@
 
 buildPythonPackage rec {
   pname = "openstacksdk";
-  version = "3.3.0";
+  version = "4.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-BghpDKN8pzMnsPo3YdF+ZTlb43/yALhzXY8kJ3tPSYA=";
+    hash = "sha256-54YN2WtwUxMJI8EdVx0lgCuWjx4xOIRct8rHxrMzv0s=";
   };
 
   postPatch = ''
@@ -44,14 +44,15 @@ buildPythonPackage rec {
       --replace-fail "'sphinxcontrib.rsvgconverter'," "#'sphinxcontrib.rsvgconverter',"
   '';
 
-  build-system = [
+  nativeBuildInputs = [
     openstackdocstheme
-    setuptools
     sphinxHook
   ];
 
   sphinxBuilders = [ "man" ];
 
+  build-system = [ setuptools ];
+
   dependencies = [
     platformdirs
     cryptography
diff --git a/pkgs/development/python-modules/openstacksdk/tests.nix b/pkgs/development/python-modules/openstacksdk/tests.nix
index 43633f98a038..be333be87665 100644
--- a/pkgs/development/python-modules/openstacksdk/tests.nix
+++ b/pkgs/development/python-modules/openstacksdk/tests.nix
@@ -56,6 +56,7 @@ buildPythonPackage {
       openstack.tests.unit.image.v2.test_proxy.TestImageProxy.test_wait_for_task_wait
       openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_error_396
       openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_wait
+      openstack.tests.unit.test_resource.TestWaitForDelete.test_callback
       openstack.tests.unit.test_resource.TestWaitForDelete.test_callback_without_progress
       openstack.tests.unit.test_resource.TestWaitForDelete.test_status
       openstack.tests.unit.test_resource.TestWaitForDelete.test_success_not_found
