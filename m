From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.python-socks: 2.4.4 -> 2.5.1
Date: Sat, 21 Sep 2024 20:41:52 +0000
Message-ID: <343573.patch.90adfb5a903d@nixpkgs.nixlore.dev>
In-Reply-To: <343573@nixpkgs.nixlore.dev>
References: <343573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343573/commits/90adfb5a903d93c7aa5b41064c5be40a59052ab6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/romis2012/python-socks/compare/refs/tags/v2.4.4...v2.5.1

Changelog: https://github.com/romis2012/python-socks/releases/tag/v2.5.1
---
 .../python-modules/python-socks/default.nix   | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/python-socks/default.nix b/pkgs/development/python-modules/python-socks/default.nix
index 0796ea2b3c96..1fcb24b43074 100644
--- a/pkgs/development/python-modules/python-socks/default.nix
+++ b/pkgs/development/python-modules/python-socks/default.nix
@@ -10,6 +10,7 @@
   pytest-trio,
   pythonOlder,
   pytestCheckHook,
+  setuptools,
   trio,
   trustme,
   yarl,
@@ -17,10 +18,10 @@
 
 buildPythonPackage rec {
   pname = "python-socks";
-  version = "2.4.4";
-  format = "setuptools";
+  version = "2.5.1";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6.2";
+  disabled = pythonOlder "3.7";
 
   __darwinAllowLocalNetworking = true;
 
@@ -28,16 +29,17 @@ buildPythonPackage rec {
     owner = "romis2012";
     repo = "python-socks";
     rev = "refs/tags/v${version}";
-    hash = "sha256-c1fjSHi7LvaOeZwTOTSY/ZVr27/j03CdAra1PSa9Jt0=";
+    hash = "sha256-QPA7Ge1eJa5YxpD8OLAYkV7fvwgPxA5Z+OlyKr3F5Vg=";
   };
 
-  propagatedBuildInputs = [
-    trio
-    curio
-    async-timeout
-  ];
+  build-system = [ setuptools ];
 
-  doCheck = false; # requires tiny_proxy module
+  optional-dependencies = {
+    anyio = [ anyio ];
+    asyncio = [ async-timeout ];
+    curio = [ curio ];
+    trio = [ trio ];
+  };
 
   nativeCheckInputs = [
     anyio
@@ -49,12 +51,14 @@ buildPythonPackage rec {
     yarl
   ];
 
+  doCheck = false; # requires tiny_proxy module
+
   pythonImportsCheck = [ "python_socks" ];
 
   meta = with lib; {
-    changelog = "https://github.com/romis2012/python-socks/releases/tag/v${version}";
     description = "Core proxy client (SOCKS4, SOCKS5, HTTP) functionality for Python";
     homepage = "https://github.com/romis2012/python-socks";
+    changelog = "https://github.com/romis2012/python-socks/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = [ ];
   };
