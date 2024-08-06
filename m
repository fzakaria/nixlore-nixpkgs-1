From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.openai: 1.40.8 -> 1.42.0
Date: Tue, 06 Aug 2024 19:07:49 +0000
Message-ID: <332797.patch.b1fc96bb2b33@nixpkgs.nixlore.dev>
In-Reply-To: <332797@nixpkgs.nixlore.dev>
References: <332797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332797/commits/b1fc96bb2b33bd8b994ed19fea3a0a9a1bc50697
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openai/default.nix         | 51 ++++++++++---------
 1 file changed, 28 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index c8dbfdf7816b..9c6b66fdd20d 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -1,33 +1,41 @@
 {
   lib,
-  anyio,
   buildPythonPackage,
-  cached-property,
-  dirty-equals,
-  distro,
   fetchFromGitHub,
-  hatch-fancy-pypi-readme,
+  pythonOlder,
+
+  # build-system
   hatchling,
-  jiter,
+  hatch-fancy-pypi-readme,
+
+  # dependencies
+  anyio,
+  cached-property,
+  distro,
   httpx,
+  jiter,
+  pydantic,
+  sniffio,
+  tqdm,
+  typing-extensions,
+
   numpy,
   pandas,
   pandas-stubs,
-  pydantic,
+
+  # check deps
+  pytestCheckHook,
+  dirty-equals,
   inline-snapshot,
   pytest-asyncio,
   pytest-mock,
-  pytestCheckHook,
-  pythonOlder,
   respx,
-  sniffio,
-  tqdm,
-  typing-extensions,
+
 }:
 
 buildPythonPackage rec {
   pname = "openai";
-  version = "1.40.8";
+  version = "1.42.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7.1";
@@ -36,7 +44,7 @@ buildPythonPackage rec {
     owner = "openai";
     repo = "openai-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-T9TdZWPC8exIY7FoLQkz+QfzWFT5BxCBHxP9SXQeT0I=";
+    hash = "sha256-Pj4MmylUB6JGTlueOgtAd9RgOxn3QoPe2Xf1hYnOZ9c=";
   };
 
   build-system = [
@@ -45,14 +53,14 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    jiter
-    httpx
-    pydantic
-    typing-extensions
     anyio
     distro
+    httpx
+    jiter
+    pydantic
     sniffio
     tqdm
+    typing-extensions
   ] ++ lib.optionals (pythonOlder "3.8") [ cached-property ];
 
   passthru.optional-dependencies = {
@@ -66,12 +74,12 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "openai" ];
 
   nativeCheckInputs = [
-    inline-snapshot
     pytestCheckHook
+    dirty-equals
+    inline-snapshot
     pytest-asyncio
     pytest-mock
     respx
-    dirty-equals
   ];
 
   pytestFlagsArray = [
@@ -81,10 +89,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     # Tests make network requests
-    "test_streaming_response"
     "test_copy_build_request"
-
-    # Test fails with pytest>=8
     "test_basic_attribute_access_works"
   ];
 
