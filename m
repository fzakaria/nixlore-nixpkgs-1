From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] python312Packages.langchain-mongodb: 0.1.8 -> 0.2.0
Date: Sat, 14 Sep 2024 22:19:22 +0000
Message-ID: <341921.patch.4e835ba3b48e@nixpkgs.nixlore.dev>
In-Reply-To: <341921@nixpkgs.nixlore.dev>
References: <341921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341921/commits/4e835ba3b48e947ae72e7bc51ea285b5084a43b9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-mongodb==0.1.8...langchain-mongodb==0.2.0

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-mongodb==0.2.0
---
 .../langchain-mongodb/default.nix             | 33 ++++++++++---------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index 0b0a6b22fd63..9d8f59e3c771 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -2,37 +2,42 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  freezegun,
-  langchain,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
   langchain-core,
+  numpy,
   pymongo,
+
+  freezegun,
+  httpx,
+  langchain,
   lark,
   pandas,
-  poetry-core,
   pytest-asyncio,
+  pytestCheckHook,
   pytest-mock,
   pytest-socket,
-  pytestCheckHook,
-  pythonOlder,
   requests-mock,
   responses,
   syrupy,
   toml,
+
   nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "langchain-mongodb";
-  version = "0.1.8";
+  version = "0.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     rev = "refs/tags/langchain-mongodb==${version}";
-    hash = "sha256-fjSvn9O/CrKBexcwuILXFR7AGx/tZtGDWjA0L6XV4Hk=";
+    hash = "sha256-Jd9toXkS9dGtSIrJQ/5W+swV1z2BJOJKBtkyGzj3oSc=";
   };
 
   sourceRoot = "${src.name}/libs/partners/mongodb";
@@ -41,22 +46,18 @@ buildPythonPackage rec {
 
   dependencies = [
     langchain-core
+    numpy
     pymongo
   ];
 
   nativeCheckInputs = [
     freezegun
+    httpx
     langchain
-    lark
-    pandas
     pytest-asyncio
-    pytest-mock
-    pytest-socket
     pytestCheckHook
-    requests-mock
-    responses
+    pytest-mock
     syrupy
-    toml
   ];
 
   pytestFlagsArray = [ "tests/unit_tests" ];
