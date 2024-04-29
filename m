From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.weaviate-client: refactor
Date: Mon, 29 Apr 2024 10:54:29 +0000
Message-ID: <307728.patch.edac3666df54@nixpkgs.nixlore.dev>
In-Reply-To: <307728@nixpkgs.nixlore.dev>
References: <307728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307728/commits/edac3666df541a1af3504d94f40276e0a377b117
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../weaviate-client/default.nix               | 32 +++++++++++++------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
index 5db198141293..6b632cc6682c 100644
--- a/pkgs/development/python-modules/weaviate-client/default.nix
+++ b/pkgs/development/python-modules/weaviate-client/default.nix
@@ -2,7 +2,13 @@
 , authlib
 , buildPythonPackage
 , fetchPypi
+, grpcio
+, grpcio-health-checking
+, grpcio-tools
+, httpx
+, pydantic
 , pythonOlder
+, pythonRelaxDepsHook
 , setuptools-scm
 , tqdm
 , validators
@@ -11,27 +17,35 @@
 buildPythonPackage rec {
   pname = "weaviate-client";
   version = "4.5.1";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-gElboFIwEMiwN6HhpPPT+tcmh0pMiDjq7R8TG2eMMKI=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "validators>=0.18.2,<=0.21.0" "validators>=0.18.2" \
-      --replace "requests>=2.28.0,<2.29.0" "requests>=2.28.0"
-  '';
+  pythonRelaxDeps = [
+    "httpx"
+    "validators"
+  ];
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  dependencies = [
     authlib
+    grpcio
+    grpcio-health-checking
+    grpcio-tools
+    httpx
+    pydantic
     tqdm
     validators
   ];
