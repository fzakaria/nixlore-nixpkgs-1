From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python311Packages.tempest: reorder inputs
Date: Thu, 12 Sep 2024 18:32:23 +0000
Message-ID: <341431.patch.3d218ab35939@nixpkgs.nixlore.dev>
In-Reply-To: <341431@nixpkgs.nixlore.dev>
References: <341431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341431/commits/3d218ab359393e3b03b3732191ef3658d3451842
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tempest/default.nix        | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index deca557f448e..fcae826816fb 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -1,34 +1,34 @@
 {
   lib,
+  bash,
   buildPythonPackage,
+  cliff,
+  debtcollector,
   defusedxml,
   fetchPypi,
-  pbr,
-  cliff,
+  fixtures,
+  hacking,
   jsonschema,
-  testtools,
-  paramiko,
   netaddr,
   oslo-concurrency,
   oslo-config,
   oslo-log,
-  stestr,
   oslo-serialization,
   oslo-utils,
-  fixtures,
-  pythonOlder,
-  pyyaml,
-  subunit,
-  stevedore,
-  prettytable,
-  urllib3,
-  debtcollector,
-  hacking,
   oslotest,
-  bash,
+  paramiko,
+  pbr,
+  prettytable,
   python,
+  pythonOlder,
+  pyyaml,
   setuptools,
+  stestr,
+  stevedore,
+  subunit,
   testscenarios,
+  testtools,
+  urllib3,
 }:
 
 buildPythonPackage rec {
@@ -48,33 +48,33 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    pbr
     cliff
+    debtcollector
     defusedxml
+    fixtures
     jsonschema
-    testtools
-    paramiko
     netaddr
     oslo-concurrency
     oslo-config
     oslo-log
-    stestr
     oslo-serialization
     oslo-utils
-    fixtures
+    paramiko
+    pbr
+    prettytable
     pyyaml
-    subunit
+    stestr
     stevedore
-    prettytable
-    urllib3
-    debtcollector
+    subunit
     testscenarios
+    testtools
+    urllib3
   ];
 
   nativeCheckInputs = [
-    stestr
     hacking
     oslotest
+    stestr
   ];
 
   checkPhase = ''
