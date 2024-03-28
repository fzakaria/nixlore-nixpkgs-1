From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.botocore: refactor
Date: Thu, 28 Mar 2024 21:15:29 +0000
Message-ID: <299842.patch.24eaf7db4292@nixpkgs.nixlore.dev>
In-Reply-To: <299842@nixpkgs.nixlore.dev>
References: <299842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299842/commits/24eaf7db4292bd0ccab3b13bd56f84fcf80a9897
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/botocore/default.nix          | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index f956687016ef..d0dd60488322 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -28,17 +28,23 @@ buildPythonPackage rec {
     "urllib3"
   ];
 
-  nativeBuildInputs = [
+  build-system = [
     pythonRelaxDepsHook
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     jmespath
     python-dateutil
     urllib3
   ];
 
+  passthru.optional-dependencies = {
+    crt = [
+      awscrt
+    ];
+  };
+
   nativeCheckInputs = [
     jsonschema
     pytestCheckHook
@@ -56,12 +62,6 @@ buildPythonPackage rec {
     "botocore"
   ];
 
-  passthru.optional-dependencies = {
-    crt = [
-      awscrt
-    ];
-  };
-
   meta = with lib; {
     description = "A low-level interface to a growing number of Amazon Web Services";
     homepage = "https://github.com/boto/botocore";
