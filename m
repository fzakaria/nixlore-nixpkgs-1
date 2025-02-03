From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.langsmith: 0.1.47 -> 0.3.4
Date: Mon, 03 Feb 2025 01:13:03 +0000
Message-ID: <378987.patch.0028b0cacf2b@nixpkgs.nixlore.dev>
In-Reply-To: <378987@nixpkgs.nixlore.dev>
References: <378987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378987/commits/0028b0cacf2b1084df2ac5a6ec52a8998173e5d4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langsmith/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index 1c0676a114b3..2efbfbcb32c8 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -9,10 +9,12 @@
 
   # dependencies
   httpx,
+  langchain-core,
   orjson,
   pydantic,
   requests,
   requests-toolbelt,
+  zstandard,
 
   # tests
   anthropic,
@@ -28,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "langsmith";
-  version = "0.1.147";
+  version = "0.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langsmith-sdk";
     tag = "v${version}";
-    hash = "sha256-d0PJaC1MhVS3i4AtXUjSkkq/Yj2Pi42H/cW/XML/94o=";
+    hash = "sha256-mJS9Sdt4ESh9YRyjiUdVHC6R400SKhTeSdTjnbtY61I=";
   };
 
   sourceRoot = "${src.name}/python";
@@ -50,6 +52,7 @@ buildPythonPackage rec {
     pydantic
     requests
     requests-toolbelt
+    zstandard
   ];
 
   nativeCheckInputs = [
@@ -85,6 +88,7 @@ buildPythonPackage rec {
     "tests/integration_tests/test_client.py"
     "tests/integration_tests/test_prompts.py"
     "tests/unit_tests/test_client.py"
+    "tests/unit_tests/evaluation/test_runner.py"
     # Tests require a Langsmith API key
     "tests/evaluation/test_evaluation.py"
     "tests/external/test_instructor_evals.py"
