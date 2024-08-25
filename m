From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyblu: 0.5.2 -> 1.0.0
Date: Sun, 25 Aug 2024 20:09:28 +0000
Message-ID: <337326.patch.ea59b3400b29@nixpkgs.nixlore.dev>
In-Reply-To: <337326@nixpkgs.nixlore.dev>
References: <337326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337326/commits/ea59b3400b29d9e3b88ec03338474b7f24873f04
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LouisChrist/pyblu/compare/refs/tags/v0.5.2...v1.0.0

Changelog: https://github.com/LouisChrist/pyblu/releases/tag/v1.0.0
---
 pkgs/development/python-modules/pyblu/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyblu/default.nix b/pkgs/development/python-modules/pyblu/default.nix
index 0ffb06f06e64..74526592d833 100644
--- a/pkgs/development/python-modules/pyblu/default.nix
+++ b/pkgs/development/python-modules/pyblu/default.nix
@@ -4,29 +4,31 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  lxml,
   poetry-core,
   pytest-asyncio,
   pytestCheckHook,
-  xmltodict,
 }:
 
 buildPythonPackage rec {
   pname = "pyblu";
-  version = "0.5.2";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LouisChrist";
     repo = "pyblu";
     rev = "refs/tags/v${version}";
-    hash = "sha256-2gpd7oDDmjUVm7bEED2ZK/27a8XUITxU0ylRfxeg/qU=";
+    hash = "sha256-Ue6czsgeQjqPtbKmvvU+f49gKSzXJ8Yx9EzycUTtxE0=";
   };
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [ "lxml" ];
+
   dependencies = [
     aiohttp
-    xmltodict
+    lxml
   ];
 
   pythonImportsCheck = [ "pyblu" ];
