From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.json5: 0.9.14 -> 0.9.25
Date: Thu, 05 Sep 2024 10:10:29 +0000
Message-ID: <339763.patch.bb8b78b7e6f5@nixpkgs.nixlore.dev>
In-Reply-To: <339763@nixpkgs.nixlore.dev>
References: <339763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339763/commits/bb8b78b7e6f57652a223f2a14294ed747acbf717
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dpranke/pyjson5/compare/refs/tags/v0.9.14...v0.9.25
---
 .../python-modules/json5/default.nix          | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/json5/default.nix b/pkgs/development/python-modules/json5/default.nix
index fd8fb22ac0ea..b5ac94fb0009 100644
--- a/pkgs/development/python-modules/json5/default.nix
+++ b/pkgs/development/python-modules/json5/default.nix
@@ -1,31 +1,37 @@
 {
+  lib,
   buildPythonPackage,
   fetchFromGitHub,
-  lib,
   pytestCheckHook,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "json5";
-  version = "0.9.14";
-  format = "setuptools";
+  version = "0.9.25";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "dpranke";
     repo = "pyjson5";
-    rev = "v${version}";
-    hash = "sha256-cshP1kraLENqWuQTlm4HPAP/0ywRRLFOJI8mteWcjR4=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-2JAZHayPyi2RI4apODQ9QDXSUI8n54SwQAxZiBhuJrE=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "json5" ];
 
   meta = with lib; {
-    homepage = "https://github.com/dpranke/pyjson5";
     description = "Python implementation of the JSON5 data format";
-    mainProgram = "pyjson5";
+    homepage = "https://github.com/dpranke/pyjson5";
     license = licenses.asl20;
     maintainers = with maintainers; [ veehaitch ];
+    mainProgram = "pyjson5";
   };
 }
