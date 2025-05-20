From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maigret: refactor
Date: Tue, 20 May 2025 06:38:33 +0000
Message-ID: <408958.patch.1c1564de0f9e@nixpkgs.nixlore.dev>
In-Reply-To: <408958@nixpkgs.nixlore.dev>
References: <408958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408958/commits/1c1564de0f9e0ff05dd95b074fcec82f52bd4c69
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 676d2f074ed297c46db1aded226d8e91517020cb)
---
 pkgs/by-name/ma/maigret/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ma/maigret/package.nix b/pkgs/by-name/ma/maigret/package.nix
index ec4f2103295b..02783588293e 100644
--- a/pkgs/by-name/ma/maigret/package.nix
+++ b/pkgs/by-name/ma/maigret/package.nix
@@ -9,11 +9,11 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "maigret";
   version = "0.4.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "soxoj";
-    repo = pname;
+    repo = "maigret";
     tag = "v${version}";
     hash = "sha256-Z8SnA7Z5+oKW0AOaNf+c/zR30lrPFmXaxxKkbnDXNNs=";
   };
@@ -27,7 +27,9 @@ python3.pkgs.buildPythonApplication rec {
     })
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
     aiodns
     aiohttp
     aiohttp-socks
@@ -68,8 +70,6 @@ python3.pkgs.buildPythonApplication rec {
     yarl
   ];
 
-  __darwinAllowLocalNetworking = true;
-
   nativeCheckInputs = with python3.pkgs; [
     pytest-httpserver
     pytest-asyncio
@@ -77,6 +77,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = true;
+
   pythonRemoveDeps = [ "future-annotations" ];
 
   pytestFlagsArray = [
@@ -100,14 +101,12 @@ python3.pkgs.buildPythonApplication rec {
       "test_asyncio_progressbar_executor"
     ];
 
-  pythonImportsCheck = [
-    "maigret"
-  ];
+  pythonImportsCheck = [ "maigret" ];
 
   meta = with lib; {
     description = "Tool to collect details about an username";
     homepage = "https://maigret.readthedocs.io";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
