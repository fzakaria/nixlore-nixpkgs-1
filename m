From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mcstatus: 11.0.1 -> 11.1.1
Date: Mon, 08 Jan 2024 23:13:36 +0000
Message-ID: <279714.patch.da456d98c6ad@nixpkgs.nixlore.dev>
In-Reply-To: <279714@nixpkgs.nixlore.dev>
References: <279714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279714/commits/da456d98c6add035b3c6682cbf144bc04c2c79c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-mine/mcstatus/compare/refs/tags/v11.0.1...v11.1.1

Changelog: https://github.com/py-mine/mcstatus/releases/tag/v11.1.1
---
 .../python-modules/mcstatus/default.nix           | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mcstatus/default.nix b/pkgs/development/python-modules/mcstatus/default.nix
index cff34c84442d..0edc7c6f5c52 100644
--- a/pkgs/development/python-modules/mcstatus/default.nix
+++ b/pkgs/development/python-modules/mcstatus/default.nix
@@ -13,18 +13,20 @@
 
 buildPythonPackage rec {
   pname = "mcstatus";
-  version = "11.0.1";
-  format = "pyproject";
+  version = "11.1.1";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "py-mine";
-    repo = pname;
+    repo = "mcstatus";
     rev = "refs/tags/v${version}";
-    hash = "sha256-1jPIsFEJ17kjtCBiX4IvSf2FxYw9DkH3MrrJ85N71tc=";
+    hash = "sha256-P8Su5P/ztyoXZBVvm5uCMDn4ezeg11oRSQ0QCyIJbVw=";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace " --cov=mcstatus --cov-append --cov-branch --cov-report=term-missing -vvv --no-cov-on-fail" ""
@@ -40,8 +42,6 @@ buildPythonPackage rec {
     dnspython
   ];
 
-  __darwinAllowLocalNetworking = true;
-
   nativeCheckInputs = [
     pytest-asyncio
     pytest-rerunfailures
@@ -56,6 +56,7 @@ buildPythonPackage rec {
     # DNS features are limited in the sandbox
     "test_query"
     "test_query_retry"
+    "localhost"
   ];
 
   meta = with lib; {
