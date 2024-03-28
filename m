From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.boto3: refac tor
Date: Thu, 28 Mar 2024 21:15:31 +0000
Message-ID: <299842.patch.ad541c5b0c35@nixpkgs.nixlore.dev>
In-Reply-To: <299842@nixpkgs.nixlore.dev>
References: <299842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299842/commits/ad541c5b0c355b64af1c7c9c987d6c07a4a2fc94
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/boto3/default.nix          | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
index e8ce2d73f11b..e4995ea24473 100644
--- a/pkgs/development/python-modules/boto3/default.nix
+++ b/pkgs/development/python-modules/boto3/default.nix
@@ -25,21 +25,27 @@ buildPythonPackage rec {
     hash = "sha256-2L4pHjrDoy7dPZm0nx+NXZV/K3ZVx7FrNGYZTMrwAs4=";
   };
 
-  nativeBuildInputs = [
-    pythonRelaxDepsHook
-    setuptools
-  ];
-
   pythonRelaxDeps = [
     "s3transfer"
   ];
 
-  propagatedBuildInputs = [
+  build-system = [
+    pythonRelaxDepsHook
+    setuptools
+  ];
+
+  dependencies = [
     botocore
     jmespath
     s3transfer
   ];
 
+  passthru.optional-dependencies = {
+    crt = [
+      botocore
+    ] ++ botocore.optional-dependencies.crt;
+  };
+
   nativeCheckInputs = [
     pytest-xdist
     pytestCheckHook
@@ -54,12 +60,6 @@ buildPythonPackage rec {
     "tests/integration"
   ];
 
-  passthru.optional-dependencies = {
-    crt = [
-      botocore.optional-dependencies.crt
-    ];
-  };
-
   meta = with lib; {
     description = "AWS SDK for Python";
     homepage = "https://github.com/boto/boto3";
