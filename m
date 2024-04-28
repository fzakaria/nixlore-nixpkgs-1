From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.elastic-transport: refactor
Date: Sun, 28 Apr 2024 08:30:27 +0000
Message-ID: <307423.patch.3e7ccaef0025@nixpkgs.nixlore.dev>
In-Reply-To: <307423@nixpkgs.nixlore.dev>
References: <307423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307423/commits/3e7ccaef0025b5135a51e2e2a92d236a525df9ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elastic-transport/default.nix    | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/elastic-transport/default.nix b/pkgs/development/python-modules/elastic-transport/default.nix
index ac2acebc6f7f..2b5095286b7a 100644
--- a/pkgs/development/python-modules/elastic-transport/default.nix
+++ b/pkgs/development/python-modules/elastic-transport/default.nix
@@ -9,6 +9,7 @@
 , pytestCheckHook
 , pythonOlder
 , requests
+, setuptools
 , trustme
 , urllib3
 }:
@@ -16,9 +17,9 @@
 buildPythonPackage rec {
   pname = "elastic-transport";
   version = "8.12.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "elastic";
@@ -29,10 +30,14 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.cfg \
-      --replace " --cov-report=term-missing --cov=elastic_transport" ""
+      --replace-fail " --cov-report=term-missing --cov=elastic_transport" ""
   '';
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     urllib3
     certifi
   ];
