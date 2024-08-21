From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.langchain-*: add langchain-standard-tests to nativeCheckInputs
Date: Wed, 21 Aug 2024 01:54:59 +0000
Message-ID: <336215.patch.eda964068a0a@nixpkgs.nixlore.dev>
In-Reply-To: <336215@nixpkgs.nixlore.dev>
References: <336215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336215/commits/eda964068a0a97699c931937e5c714ab1b7e62e7
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/langchain-aws/default.nix | 5 ++---
 .../python-modules/langchain-community/default.nix       | 9 ++-------
 .../python-modules/langchain-openai/default.nix          | 6 ++----
 3 files changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
index 29f0c2d5d644..04c27360ca35 100644
--- a/pkgs/development/python-modules/langchain-aws/default.nix
+++ b/pkgs/development/python-modules/langchain-aws/default.nix
@@ -8,7 +8,7 @@
   poetry-core,
   pytestCheckHook,
   pytest-asyncio,
-  nix-update-script,
+  langchain-standard-tests,
 }:
 
 buildPythonPackage rec {
@@ -27,8 +27,6 @@ buildPythonPackage rec {
     substituteInPlace pyproject.toml \
       --replace-fail "--snapshot-warn-unused" "" \
       --replace-fail "--cov=langchain_aws" ""
-
-    ln -s ${langchain-core.src}/libs/standard-tests/langchain_standard_tests ./langchain_standard_tests
   '';
 
   sourceRoot = "${src.name}/libs/aws";
@@ -42,6 +40,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    langchain-standard-tests
     pytest-asyncio
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index 9bb38f66f7b4..aa6e68471fa5 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -8,6 +8,7 @@
   dataclasses-json,
   langchain,
   langchain-core,
+  langchain-standard-tests,
   langsmith,
   httpx,
   lark,
@@ -43,13 +44,6 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/libs/community";
 
-  preConfigure = ''
-    ln -s ${src}/libs/standard-tests/langchain_standard_tests ./langchain_standard_tests
-
-    substituteInPlace pyproject.toml \
-      --replace-fail "path = \"../standard-tests\"" "path = \"./langchain_standard_tests\""
-  '';
-
   build-system = [ poetry-core ];
 
   dependencies = [
@@ -73,6 +67,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     httpx
+    langchain-standard-tests
     lark
     pandas
     pytest-asyncio
diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index 8f09f326ece8..c6720a676892 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -3,8 +3,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
-  langchain,
   langchain-core,
+  langchain-standard-tests,
   openai,
   tiktoken,
   lark,
@@ -38,10 +38,7 @@ buildPythonPackage rec {
   sourceRoot = "${src.name}/libs/partners/openai";
 
   preConfigure = ''
-    ln -s ${src}/libs/standard-tests/langchain_standard_tests ./langchain_standard_tests
-
     substituteInPlace pyproject.toml \
-      --replace-fail "path = \"../../standard-tests\"" "path = \"./langchain_standard_tests\"" \
       --replace-fail "--cov=langchain_openai" ""
   '';
 
@@ -55,6 +52,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     freezegun
+    langchain-standard-tests
     lark
     pandas
     pytest-asyncio
