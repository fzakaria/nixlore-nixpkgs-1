From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fyta-cli: 0.6.2 -> 0.6.6
Date: Mon, 19 Aug 2024 19:53:56 +0000
Message-ID: <335893.patch.a8b20c3c6d25@nixpkgs.nixlore.dev>
In-Reply-To: <335893@nixpkgs.nixlore.dev>
References: <335893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335893/commits/a8b20c3c6d250f3d3181473c99bfdb3a7cd3442a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dontinelli/fyta_cli/compare/refs/tags/v0.6.2...v0.6.6

Changelog: https://github.com/dontinelli/fyta_cli/releases/tag/v0.6.6
---
 .../python-modules/fyta-cli/default.nix       | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/fyta-cli/default.nix b/pkgs/development/python-modules/fyta-cli/default.nix
index 359cf04b5a01..e3cf900417ac 100644
--- a/pkgs/development/python-modules/fyta-cli/default.nix
+++ b/pkgs/development/python-modules/fyta-cli/default.nix
@@ -1,35 +1,49 @@
 {
   lib,
   aiohttp,
+  aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  mashumaro,
+  pytest-asyncio,
+  pytestCheckHook,
   pythonOlder,
+  syrupy,
 }:
 
 buildPythonPackage rec {
   pname = "fyta-cli";
-  version = "0.5.1";
+  version = "0.6.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "dontinelli";
     repo = "fyta_cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-V6yf5XFPPePQkRKyH6pyVFDsviYjnIs9g+PavCTDiZo=";
+    hash = "sha256-yuTfrWiGxoiEmQ1zaYM2ZrlrssZ+hCupPxar9SUP4uU=";
   };
 
   build-system = [ hatchling ];
 
-  dependencies = [ aiohttp ];
+  dependencies = [
+    aiohttp
+    mashumaro
+  ];
 
-  # Module has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+    syrupy
+  ];
 
   pythonImportsCheck = [ "fyta_cli" ];
 
+  pytestFlagsArray = [ "--snapshot-update" ];
+
   meta = with lib; {
     description = "Module to access the FYTA API";
     homepage = "https://github.com/dontinelli/fyta_cli";
