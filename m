From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python312Packages.agent-py: 0.0.23 -> 0.0.24
Date: Fri, 08 Nov 2024 20:20:34 +0000
Message-ID: <354584.patch.a2e51f878695@nixpkgs.nixlore.dev>
In-Reply-To: <354584@nixpkgs.nixlore.dev>
References: <354584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354584/commits/a2e51f8786959b5fa9dd598df781034e0cf4c618
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ispysoftware/agent-py/compare/refs/tags/agent-py.0.0.23...0.0.24
---
 .../python-modules/agent-py/default.nix       | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/agent-py/default.nix b/pkgs/development/python-modules/agent-py/default.nix
index eb1702d32709..8c9ef8be3c58 100644
--- a/pkgs/development/python-modules/agent-py/default.nix
+++ b/pkgs/development/python-modules/agent-py/default.nix
@@ -1,33 +1,33 @@
 {
   aiohttp,
   buildPythonPackage,
-  fetchPypi,
-  isPy3k,
+  fetchFromGitHub,
   lib,
-  python,
-  requests,
+  setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "agent-py";
-  version = "0.0.23";
-  format = "setuptools";
+  version = "0.0.24";
+  pyproject = true;
 
-  disabled = !isPy3k;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1hx88m8b8kfb2gm6hii5ldjv7hlvqf99cz0w2vj0d0grrxcbn5cz";
+  src = fetchFromGitHub {
+    owner = "ispysoftware";
+    repo = "agent-py";
+    rev = "refs/tags/agent-py.${version}";
+    hash = "sha256-PP4gQ3AFYLJPUt9jhhiV9HkfBhIzd+JIsGpgK6FNmaE=";
   };
 
-  propagatedBuildInputs = [
-    requests
-    aiohttp
-  ];
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  doCheck = false; # only test is outdated
+
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  checkPhase = ''
-    ${python.interpreter} tests/test_agent.py
-  '';
+  pythonImportsCheck = [ "agent" ];
 
   meta = with lib; {
     description = "Python wrapper around the Agent REST API";
