From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.anthropic: 0.19.1 -> 0.25.6
Date: Sun, 28 Apr 2024 05:19:35 +0000
Message-ID: <307401.patch.6da08f5f1152@nixpkgs.nixlore.dev>
In-Reply-To: <307401@nixpkgs.nixlore.dev>
References: <307401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307401/commits/6da08f5f11525e9b116def10cf35d2f533735fca
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/anthropic-sdk-python/releases/tag/v0.25.6
---
 .../python-modules/anthropic/default.nix      | 27 +++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 76b852c71f6d..4d16bc9f8605 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -1,8 +1,11 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, hatch-fancy-pypi-readme
 , hatchling
 , anyio
+, boto3
+, botocore
 , distro
 , dirty-equals
 , httpx
@@ -19,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "anthropic";
-  version = "0.19.1";
+  version = "0.25.6";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,14 +31,15 @@ buildPythonPackage rec {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-D9asbwZ9puOuIK6w7cWJ2HmC3JYjamUZPOxVKWq+Va4=";
+    hash = "sha256-83TufOgu6W9UvoCEUgDiw6gXDAdwyIKEALVF0hjj6wk=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
+    hatch-fancy-pypi-readme
     hatchling
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     anyio
     distro
     httpx
@@ -45,8 +49,12 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  passthru.optional-dependencies = {
+  optional-dependencies = {
     vertex = [ google-auth ];
+    bedrock = [
+      boto3
+      botocore
+    ];
   };
 
   nativeCheckInputs = [
@@ -56,11 +64,20 @@ buildPythonPackage rec {
     respx
   ];
 
+  pytestFlagsArray = [
+    "-W ignore::DeprecationWarning"
+  ];
+
   disabledTestPaths = [
     # require network access
     "tests/api_resources"
   ];
 
+  disableTests = [
+    # require network access
+    "test_copy_build_request"
+  ];
+
   pythonImportsCheck = [
     "anthropic"
   ];
