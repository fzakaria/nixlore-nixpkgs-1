From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pywinrm: 0.4.3 -> 0.5.0
Date: Sat, 10 Aug 2024 07:21:08 +0000
Message-ID: <333625.patch.fab94924e8da@nixpkgs.nixlore.dev>
In-Reply-To: <333625@nixpkgs.nixlore.dev>
References: <333625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333625/commits/fab94924e8da214a4a70d105110cb0336b1926f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/diyan/pywinrm/blob/v0.5.0/CHANGELOG.md
---
 .../python-modules/pywinrm/default.nix        | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pywinrm/default.nix b/pkgs/development/python-modules/pywinrm/default.nix
index f35c2757e4e6..6350402a7739 100644
--- a/pkgs/development/python-modules/pywinrm/default.nix
+++ b/pkgs/development/python-modules/pywinrm/default.nix
@@ -2,38 +2,46 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   mock,
+  pykerberos,
   pytestCheckHook,
-  requests,
+  pythonOlder,
+  requests-credssp,
   requests-ntlm,
-  six,
+  requests,
+  setuptools,
   xmltodict,
 }:
 
 buildPythonPackage rec {
   pname = "pywinrm";
-  version = "0.4.3";
-  format = "setuptools";
+  version = "0.5.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mVZ0v1rGSyViycVlQEcxCeUw02veEMJi1aUpYSGtVWU=";
+    hash = "sha256-VCjrHklK95VFRs1P8Vye8aMKdeBbJaOf1gbO8iIB6fE=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     requests
     requests-ntlm
-    six
     xmltodict
   ];
 
+  optional-dependencies = {
+    credssp = [ requests-credssp ];
+    kerberos = [ pykerberos ];
+  };
+
   nativeCheckInputs = [
     mock
     pytestCheckHook
-  ];
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "winrm" ];
 
@@ -42,6 +50,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library for Windows Remote Management";
     homepage = "https://github.com/diyan/pywinrm";
+    changelog = "https://github.com/diyan/pywinrm/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [
       elasticdog
