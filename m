From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python311Packages.pinecone-client: refactor
Date: Thu, 04 Apr 2024 06:40:34 +0000
Message-ID: <301456.patch.82c7d29a2f4f@nixpkgs.nixlore.dev>
In-Reply-To: <301456@nixpkgs.nixlore.dev>
References: <301456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301456/commits/82c7d29a2f4f4640fd577fb33bd98451b1af4e9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pinecone-client/default.nix               | 47 +++++++++++--------
 1 file changed, 28 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/pinecone-client/default.nix b/pkgs/development/python-modules/pinecone-client/default.nix
index 83ff294afab6..b5c37e37ef58 100644
--- a/pkgs/development/python-modules/pinecone-client/default.nix
+++ b/pkgs/development/python-modules/pinecone-client/default.nix
@@ -1,52 +1,60 @@
 { lib
 , buildPythonPackage
+, dnspython
 , fetchPypi
-, setuptools
+, loguru
+, numpy
 , poetry-core
+, python-dateutil
+, pythonOlder
 , pythonRelaxDepsHook
-, numpy
 , pyyaml
-, python-dateutil
-, urllib3
-, tqdm
-, dnspython
 , requests
+, setuptools
+, tqdm
 , typing-extensions
-, loguru
+, urllib3
 }:
+
 buildPythonPackage rec {
   pname = "pinecone-client";
   version = "3.2.2";
   pyproject = true;
 
+  disabled = pythonOlder "3.8";
+
   src = fetchPypi {
     pname = "pinecone_client";
     inherit version;
     hash = "sha256-iHoSQF+QrBHDlkkPYF/EefMc8oI2EDTRrg/MwCrHW+4=";
   };
 
+  pythonRelaxDeps = [
+    "urllib3"
+  ];
+
   nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  build-system = [
     setuptools
     poetry-core
-    pythonRelaxDepsHook
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    dnspython
+    loguru
     numpy
-    pyyaml
     python-dateutil
-    urllib3
-    tqdm
-    dnspython
+    pyyaml
     requests
+    tqdm
     typing-extensions
-    loguru
-  ];
-
-  pythonRelaxDeps = [
-    "urllib3"
+    urllib3
   ];
 
+  # Tests require network access
   doCheck = false;
 
   pythonImportsCheck = [
@@ -54,8 +62,9 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    homepage = "https://www.pinecone.io/";
     description = "The Pinecone python client";
+    homepage = "https://www.pinecone.io/";
+    changelog = "https://github.com/pinecone-io/pinecone-python-client/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ happysalada ];
   };
