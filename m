From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiortm: 0.9.45 -> 0.10.0
Date: Wed, 19 Feb 2025 09:42:16 +0000
Message-ID: <383293.patch.99a65b1c4a80@nixpkgs.nixlore.dev>
In-Reply-To: <383293@nixpkgs.nixlore.dev>
References: <383293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383293/commits/99a65b1c4a808d86ab73f1b8816ff0b91a95f0a1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MartinHjelmare/aiortm/compare/refs/tags/v0.9.45...v0.10.0

Changelog: https://github.com/MartinHjelmare/aiortm/blob/v0.10.0/CHANGELOG.md
---
 .../python-modules/aiortm/default.nix         | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/aiortm/default.nix b/pkgs/development/python-modules/aiortm/default.nix
index b41a55fc219c..15d9bee935be 100644
--- a/pkgs/development/python-modules/aiortm/default.nix
+++ b/pkgs/development/python-modules/aiortm/default.nix
@@ -4,22 +4,20 @@
   aioresponses,
   buildPythonPackage,
   ciso8601,
-  click,
   fetchFromGitHub,
   mashumaro,
-  poetry-core,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
-  rich,
+  setuptools,
   typer,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "aiortm";
-  version = "0.9.45";
+  version = "0.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -28,29 +26,30 @@ buildPythonPackage rec {
     owner = "MartinHjelmare";
     repo = "aiortm";
     tag = "v${version}";
-    hash = "sha256-5PbfadI80hIdqUh/7tenTD3buiM7tcGauDqhv2uHNDs=";
+    hash = "sha256-YclrU24eyk88eOc/nlgeWJ/Fo9SveCzRqQCKYAA9Y9s=";
   };
 
   pythonRelaxDeps = [ "typer" ];
 
-  build-system = [ poetry-core ];
+  build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
     ciso8601
-    click
     mashumaro
-    rich
-    typer
     yarl
   ];
 
+  optional-dependencies = {
+    cli = [ typer ];
+  };
+
   nativeCheckInputs = [
     aioresponses
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
-  ];
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "aiortm" ];
 
@@ -58,7 +57,7 @@ buildPythonPackage rec {
     description = "Library for the Remember the Milk API";
     homepage = "https://github.com/MartinHjelmare/aiortm";
     changelog = "https://github.com/MartinHjelmare/aiortm/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [ asl20 ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
     mainProgram = "aiortm";
   };
