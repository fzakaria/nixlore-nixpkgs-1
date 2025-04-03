From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python313Packages.osc-lib: 3.1.0 -> 3.2.0
Date: Thu, 03 Apr 2025 21:34:39 +0000
Message-ID: <395862.patch.149216437b23@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/149216437b2371192d3d34b8bf1117e0913ea21f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osc-lib/default.nix        | 27 ++++++++-----------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
index db1ecc6d51d2..f46fe8a76c1f 100644
--- a/pkgs/development/python-modules/osc-lib/default.nix
+++ b/pkgs/development/python-modules/osc-lib/default.nix
@@ -1,31 +1,30 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
   cliff,
+  fetchFromGitHub,
+  keystoneauth1,
+  openstacksdk,
   oslo-i18n,
   oslo-utils,
-  openstacksdk,
   pbr,
-  pythonOlder,
+  requests,
   requests-mock,
   setuptools,
-  requests,
   stestr,
+  stevedore,
 }:
 
 buildPythonPackage rec {
   pname = "osc-lib";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "osc-lib";
-    rev = version;
-    hash = "sha256-DDjWM4hjHPXYDeAJ6FDZZPzi65DG1rJ3efs8MouX1WY=";
+    tag = version;
+    hash = "sha256-P1f0wwtOo0LKbc3ay0Vh8GGi/2nRXcTr9JOByc2nlZY=";
   };
 
   # fake version to make pbr.packaging happy and not reject it...
@@ -38,10 +37,12 @@ buildPythonPackage rec {
 
   dependencies = [
     cliff
+    keystoneauth1
     openstacksdk
     oslo-i18n
     oslo-utils
     requests
+    stevedore
   ];
 
   nativeCheckInputs = [
@@ -50,13 +51,7 @@ buildPythonPackage rec {
   ];
 
   checkPhase = ''
-    # tests parse cli output which slightly changed
-    stestr run -e <(echo "
-      osc_lib.tests.utils.test_tags.TestTagHelps.test_add_tag_filtering_option_to_parser
-      osc_lib.tests.utils.test_tags.TestTagHelps.test_add_tag_option_to_parser_for_create
-      osc_lib.tests.utils.test_tags.TestTagHelps.test_add_tag_option_to_parser_for_set
-      osc_lib.tests.utils.test_tags.TestTagHelps.test_add_tag_option_to_parser_for_unset
-    ")
+    stestr run
   '';
 
   pythonImportsCheck = [ "osc_lib" ];
