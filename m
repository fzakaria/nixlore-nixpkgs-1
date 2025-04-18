From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tls-parser: 2.0.1 -> 2.0.2
Date: Fri, 18 Apr 2025 08:32:40 +0000
Message-ID: <399674.patch.1d68ad75148e@nixpkgs.nixlore.dev>
In-Reply-To: <399674@nixpkgs.nixlore.dev>
References: <399674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399674/commits/1d68ad75148efd92d8ccf5df9b05b4f176e5d173
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nabla-c0d3/tls_parser/compare/refs/tags/2.0.1...refs/tags/2.0.2

Changelog: https://github.com/nabla-c0d3/tls_parser/releases/tag/2.0.2
---
 .../python-modules/tls-parser/default.nix         | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/tls-parser/default.nix b/pkgs/development/python-modules/tls-parser/default.nix
index 9c5cc5724f19..1b1e552e93d1 100644
--- a/pkgs/development/python-modules/tls-parser/default.nix
+++ b/pkgs/development/python-modules/tls-parser/default.nix
@@ -1,25 +1,25 @@
 {
   lib,
-  pythonOlder,
   fetchFromGitHub,
   buildPythonPackage,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "tls-parser";
-  version = "2.0.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "2.0.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nabla-c0d3";
     repo = "tls_parser";
-    rev = version;
-    hash = "sha256-2XHhUDiJ1EctnYdxYFbNSVLF8dmHP9cZXjziOE9+Dew=";
+    tag = version;
+    hash = "sha256-nNQ5XLsZMUXmsTnaqiUeaaHtiVc5r4woRxeYVhO3ICY=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "tls_parser" ];
@@ -27,6 +27,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Small library to parse TLS records";
     homepage = "https://github.com/nabla-c0d3/tls_parser";
+    changelog = "https://github.com/nabla-c0d3/tls_parser/releases/tag/${src.tag}";
     platforms = with platforms; linux ++ darwin;
     license = licenses.mit;
     maintainers = with maintainers; [ veehaitch ];
