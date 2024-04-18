From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bumped version to 0.12.0 and disabled broken tests.
Date: Thu, 18 Apr 2024 05:28:32 +0000
Message-ID: <304985.patch.e7175331939e@nixpkgs.nixlore.dev>
In-Reply-To: <304985@nixpkgs.nixlore.dev>
References: <304985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304985/commits/e7175331939e1c50ff00747e7749c29dcd68f87d
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/certomancer/default.nix    | 72 +++++++++----------
 1 file changed, 35 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/certomancer/default.nix b/pkgs/development/python-modules/certomancer/default.nix
index 4adb682f6dce..ad731c3d1483 100644
--- a/pkgs/development/python-modules/certomancer/default.nix
+++ b/pkgs/development/python-modules/certomancer/default.nix
@@ -1,31 +1,32 @@
-{ lib
-, asn1crypto
-, buildPythonPackage
-, click
-, cryptography
-, fetchFromGitHub
-, freezegun
-, jinja2
-, oscrypto
-, pyhanko-certvalidator
-, pytest-aiohttp
-, pytestCheckHook
-, python-dateutil
-, python-pkcs11
-, pythonOlder
-, pytz
-, pyyaml
-, requests
-, requests-mock
-, setuptools
-, tzlocal
-, werkzeug
-, wheel
+{
+  lib,
+  asn1crypto,
+  buildPythonPackage,
+  click,
+  cryptography,
+  fetchFromGitHub,
+  freezegun,
+  jinja2,
+  oscrypto,
+  pyhanko-certvalidator,
+  pytest-aiohttp,
+  pytestCheckHook,
+  python-dateutil,
+  python-pkcs11,
+  pythonOlder,
+  pytz,
+  pyyaml,
+  requests,
+  requests-mock,
+  setuptools,
+  tzlocal,
+  werkzeug,
+  wheel,
 }:
 
 buildPythonPackage rec {
   pname = "certomancer";
-  version = "0.11.0";
+  version = "0.12.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -34,7 +35,7 @@ buildPythonPackage rec {
     owner = "MatthiasValvekens";
     repo = "certomancer";
     rev = "refs/tags/v${version}";
-    hash = "sha256-UQV0Tk4C5b5iBZ34Je59gK2dLTaJusnpxdyNicIh2Q8=";
+    hash = "sha256-c2Fq4YTHQvhxuZrpKQYZvqHIMfubbkeKV4rctELLeJU=";
   };
 
   postPatch = ''
@@ -57,19 +58,13 @@ buildPythonPackage rec {
   ];
 
   passthru.optional-dependencies = {
-    requests-mocker = [
-      requests-mock
-    ];
+    requests-mocker = [ requests-mock ];
     web-api = [
       jinja2
       werkzeug
     ];
-    pkcs12 = [
-      cryptography
-    ];
-    pkcs11 = [
-      python-pkcs11
-    ];
+    pkcs12 = [ cryptography ];
+    pkcs11 = [ python-pkcs11 ];
   };
 
   nativeCheckInputs = [
@@ -84,11 +79,14 @@ buildPythonPackage rec {
   disabledTests = [
     # pyhanko_certvalidator.errors.DisallowedAlgorithmError
     "test_validate"
+    # https://github.com/MatthiasValvekens/certomancer/issues/12
+    "test_keyset_templates_in_arch"
+    "test_crl"
+    "test_aia_ca_issuers"
+    "test_timestamp"
   ];
 
-  pythonImportsCheck = [
-    "certomancer"
-  ];
+  pythonImportsCheck = [ "certomancer" ];
 
   meta = with lib; {
     description = "Quickly construct, mock & deploy PKI test configurations using simple declarative configuration";
