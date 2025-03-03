From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pysigma-backend-opensearch: refactor
Date: Mon, 03 Mar 2025 15:57:59 +0000
Message-ID: <386764.patch.385662341c23@nixpkgs.nixlore.dev>
In-Reply-To: <386764@nixpkgs.nixlore.dev>
References: <386764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386764/commits/385662341c2318dcf5c1b48e3dbf7d4fef50c96c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pysigma-backend-opensearch/default.nix               | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix b/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix
index a1c1c61fa108..3acceaeaef5d 100644
--- a/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix
@@ -5,6 +5,7 @@
   poetry-core,
   pysigma,
   pysigma-backend-elasticsearch,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
   requests,
@@ -24,11 +25,6 @@ buildPythonPackage rec {
     hash = "sha256-VKDyXTvh0T/MKqsZo9lAlHyfhtiXzP5P+d0DSiLqS1o=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail " --cov=sigma --cov-report term --cov-report xml:cov.xml" ""
-  '';
-
   pythonRelaxDeps = [ "pysigma" ];
 
   build-system = [ poetry-core ];
@@ -39,6 +35,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    pytest-cov-stub
     pytestCheckHook
     requests
   ];
@@ -54,7 +51,7 @@ buildPythonPackage rec {
     description = "Library to support OpenSearch for pySigma";
     homepage = "https://github.com/SigmaHQ/pySigma-backend-opensearch";
     changelog = "https://github.com/SigmaHQ/pySigma-backend-opensearch/releases/tag/v${version}";
-    license = with licenses; [ lgpl21Only ];
+    license = licenses.lgpl21Only;
     maintainers = with maintainers; [ fab ];
   };
 }
