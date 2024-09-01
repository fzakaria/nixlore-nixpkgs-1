From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.langchain-community: 0.2.12 -> 0.2.15
Date: Sun, 01 Sep 2024 04:50:04 +0000
Message-ID: <338742.patch.4d95c6f48416@nixpkgs.nixlore.dev>
In-Reply-To: <338742@nixpkgs.nixlore.dev>
References: <338742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338742/commits/4d95c6f484162ea932e53dc66fa7cc9cca5107fe
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-community==0.2.12...langchain-community==0.2.15

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-community==0.2.15
---
 .../python-modules/langchain-community/default.nix           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index aa6e68471fa5..6bbcd117e480 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -30,7 +30,7 @@
 
 buildPythonPackage rec {
   pname = "langchain-community";
-  version = "0.2.12";
+  version = "0.2.15";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     owner = "langchain-ai";
     repo = "langchain";
     rev = "refs/tags/langchain-community==${version}";
-    hash = "sha256-HsKWGiWA6uKmRQOMw3efXkjwbBuvDHhf5waNvnvBdG4=";
+    hash = "sha256-R1C+tEXCLqYHzQ2zrYaYa6cqJn/UWZEHBMC+WjbdQaQ=";
   };
 
   sourceRoot = "${src.name}/libs/community";
@@ -90,6 +90,7 @@ buildPythonPackage rec {
   disabledTests = [
     # Test require network access
     "test_ovhcloud_embed_documents"
+    "test_yandex"
     # duckdb-engine needs python-wasmer which is not yet available in Python 3.12
     # See https://github.com/NixOS/nixpkgs/pull/326337 and https://github.com/wasmerio/wasmer-python/issues/778
     "test_table_info"
