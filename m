From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] python312Packages.langchain-community: 0.2.16 -> 0.3.0
Date: Sat, 14 Sep 2024 22:19:14 +0000
Message-ID: <341921.patch.e512aef2101e@nixpkgs.nixlore.dev>
In-Reply-To: <341921@nixpkgs.nixlore.dev>
References: <341921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341921/commits/e512aef2101ea68ad752408a1d68b36727617af0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-community==0.2.16...langchain-community==0.3.0

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-community==0.3.0
---
 .../python-modules/langchain-community/default.nix        | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index ba7b07d1aea6..8f42413117ae 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -12,6 +12,7 @@
   langchain-core,
   langchain,
   langsmith,
+  pydantic-settings,
   pyyaml,
   requests,
   sqlalchemy,
@@ -37,26 +38,29 @@
 
 buildPythonPackage rec {
   pname = "langchain-community";
-  version = "0.2.16";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     rev = "refs/tags/langchain-community==${version}";
-    hash = "sha256-0FKbx/ZPX7sioof5pMdqpnVWc46+eOiTIseyxwYK49E=";
+    hash = "sha256-8kF7KlXcWbquRtp8EumkFYhGd0onxifVZsts0SU1dzE=";
   };
 
   sourceRoot = "${src.name}/libs/community";
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [ "pydantic-settings" ];
+
   dependencies = [
     aiohttp
     dataclasses-json
     langchain-core
     langchain
     langsmith
+    pydantic-settings
     pyyaml
     requests
     sqlalchemy
