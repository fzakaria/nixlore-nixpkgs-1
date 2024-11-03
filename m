From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiohttp-remotes: 1.2.0 -> 1.3.0
Date: Sun, 03 Nov 2024 00:15:16 +0000
Message-ID: <353248.patch.ae8884563bae@nixpkgs.nixlore.dev>
In-Reply-To: <353248@nixpkgs.nixlore.dev>
References: <353248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353248/commits/ae8884563baeab5a4c3f757e3c7ae306919e4e72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aiohttp-remotes/default.nix               | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-remotes/default.nix b/pkgs/development/python-modules/aiohttp-remotes/default.nix
index eb275e0af22e..43ffc4d3c249 100644
--- a/pkgs/development/python-modules/aiohttp-remotes/default.nix
+++ b/pkgs/development/python-modules/aiohttp-remotes/default.nix
@@ -2,8 +2,8 @@
   lib,
   aiohttp,
   buildPythonPackage,
-  fetchPypi,
-  flit,
+  fetchFromGitHub,
+  flit-core,
   pytest-aiohttp,
   pytest-cov-stub,
   pytestCheckHook,
@@ -13,20 +13,26 @@
 
 buildPythonPackage rec {
   pname = "aiohttp-remotes";
-  version = "1.2.0";
-  format = "pyproject";
+  version = "1.3.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.9";
 
-  src = fetchPypi {
-    pname = "aiohttp_remotes";
-    inherit version;
-    sha256 = "f95c3a6be5e2de746a85ce9af49ec548da6db8378d7e81bb171ec77b13562a6c";
+  src = fetchFromGitHub {
+    owner = "aio-libs";
+    repo = "aiohttp-remotes";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/bcYrpZfO/sXc0Tcpr67GBqCu4ZSAVmUj9kzupIHHnM=";
   };
 
-  nativeBuildInputs = [ flit ];
+  build-system = [
+    flit-core
+  ];
 
-  propagatedBuildInputs = [ aiohttp ] ++ lib.optionals (pythonOlder "3.7") [ typing-extensions ];
+  dependencies = [
+    aiohttp
+    typing-extensions
+  ];
 
   nativeCheckInputs = [
     pytest-aiohttp
@@ -36,12 +42,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aiohttp_remotes" ];
 
-  pytestFlagsArray = [
-    "-W"
-    "ignore::DeprecationWarning"
-    "--asyncio-mode=auto"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   meta = with lib; {
