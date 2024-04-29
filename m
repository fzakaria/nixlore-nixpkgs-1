From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python312Packages.anthropic: 0.19.1 -> 0.25.6
Date: Mon, 29 Apr 2024 08:20:28 +0000
Message-ID: <307684.patch.2c4db3461d9e@nixpkgs.nixlore.dev>
In-Reply-To: <307684@nixpkgs.nixlore.dev>
References: <307684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307684/commits/2c4db3461d9e20e4dce4a68b44d96eda47537eb1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anthropics/anthropic-sdk-python/compare/refs/tags/v0.19.1...v0.25.6

Changelog: https://github.com/anthropics/anthropic-sdk-python/releases/tag/v0.25.6
---
 .../python-modules/anthropic/default.nix      | 36 ++++++++++++-------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 475cca59c46b..b5605dfea503 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -1,25 +1,26 @@
 { lib
+, anyio
 , buildPythonPackage
+, dirty-equals
+, distro
 , fetchFromGitHub
+, google-auth
+, hatch-fancy-pypi-readme
 , hatchling
-, anyio
-, distro
-, dirty-equals
 , httpx
-, google-auth
-, sniffio
 , pydantic
 , pytest-asyncio
+, pytestCheckHook
+, pythonOlder
 , respx
+, sniffio
 , tokenizers
 , typing-extensions
-, pytestCheckHook
-, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "anthropic";
-  version = "0.19.1";
+  version = "0.25.6";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,11 +29,12 @@ buildPythonPackage rec {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-D9asbwZ9puOuIK6w7cWJ2HmC3JYjamUZPOxVKWq+Va4=";
+    hash = "sha256-83TufOgu6W9UvoCEUgDiw6gXDAdwyIKEALVF0hjj6wk=";
   };
 
   build-system = [
     hatchling
+    hatch-fancy-pypi-readme
   ];
 
   dependencies = [
@@ -56,13 +58,23 @@ buildPythonPackage rec {
     respx
   ];
 
+  pythonImportsCheck = [
+    "anthropic"
+  ];
+
+  disabledTests = [
+    # Test require network access
+    "test_copy_build_request"
+  ];
+
   disabledTestPaths = [
-    # require network access
+    # Test require network access
     "tests/api_resources"
   ];
 
-  pythonImportsCheck = [
-    "anthropic"
+  pytestFlagsArray = [
+    "-W"
+    "ignore::DeprecationWarning"
   ];
 
   meta = with lib; {
