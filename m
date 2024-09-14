From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] python312Packages.langchain: 0.2.16 -> 0.3.0
Date: Sat, 14 Sep 2024 22:19:13 +0000
Message-ID: <341921.patch.8100c98c67a8@nixpkgs.nixlore.dev>
In-Reply-To: <341921@nixpkgs.nixlore.dev>
References: <341921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341921/commits/8100c98c67a85b8911b27de45a1eef8fde0e5314
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain==0.2.16...langchain==0.3.0

Changelog: https://github.com/langchain-ai/langchain/releases/tag/v0.3.0
---
 pkgs/development/python-modules/langchain/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 59f0c09ec10c..c2184e84254f 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -27,6 +27,7 @@
 
   # tests
   freezegun,
+  httpx,
   lark,
   pandas,
   pytest-asyncio,
@@ -41,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "0.2.16";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     rev = "refs/tags/langchain==${version}";
-    hash = "sha256-8n5eImRXOG/3tN/59Gd2/GpoGpt7P2ABj0T4pJi6xrk=";
+    hash = "sha256-2dHsZWn1MN/gLnUdYp84gbtWkvB0j0iieij4W9tzPzY=";
   };
 
   sourceRoot = "${src.name}/libs/langchain";
@@ -75,6 +76,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     freezegun
+    httpx
     lark
     pandas
     pytest-asyncio
