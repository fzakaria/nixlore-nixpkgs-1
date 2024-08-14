From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python312Packages.openai: 1.39.0 -> 1.40.8
Date: Wed, 14 Aug 2024 22:07:08 +0000
Message-ID: <334715.patch.cd077fee9632@nixpkgs.nixlore.dev>
In-Reply-To: <334715@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715/commits/cd077fee963272681ed549f3313789b9983a2690
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openai/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index 39344e65cd5d..c8dbfdf7816b 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -8,11 +8,13 @@
   fetchFromGitHub,
   hatch-fancy-pypi-readme,
   hatchling,
+  jiter,
   httpx,
   numpy,
   pandas,
   pandas-stubs,
   pydantic,
+  inline-snapshot,
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
@@ -25,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "openai";
-  version = "1.39.0";
+  version = "1.40.8";
   pyproject = true;
 
   disabled = pythonOlder "3.7.1";
@@ -34,7 +36,7 @@ buildPythonPackage rec {
     owner = "openai";
     repo = "openai-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-jOtJu5Luvwnel2GLBjZHDP3MuXTWXFZKYHQfdmyEyTs=";
+    hash = "sha256-T9TdZWPC8exIY7FoLQkz+QfzWFT5BxCBHxP9SXQeT0I=";
   };
 
   build-system = [
@@ -43,6 +45,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    jiter
     httpx
     pydantic
     typing-extensions
@@ -63,6 +66,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "openai" ];
 
   nativeCheckInputs = [
+    inline-snapshot
     pytestCheckHook
     pytest-asyncio
     pytest-mock
