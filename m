From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.jsonconversion: relax numpy
Date: Sat, 11 Jan 2025 22:36:17 +0000
Message-ID: <373057.patch.a18259add71f@nixpkgs.nixlore.dev>
In-Reply-To: <373057@nixpkgs.nixlore.dev>
References: <373057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373057/commits/a18259add71f4d79d2f414e260c10fcbeaaab039
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonconversion/default.nix    | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/jsonconversion/default.nix b/pkgs/development/python-modules/jsonconversion/default.nix
index 3dc4df890e42..0b1976b5e785 100644
--- a/pkgs/development/python-modules/jsonconversion/default.nix
+++ b/pkgs/development/python-modules/jsonconversion/default.nix
@@ -2,9 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
-  pdm-backend,
   numpy,
+  pdm-backend,
+  pytestCheckHook,
+  pythonOlder,
   setuptools,
 }:
 
@@ -13,6 +14,8 @@ buildPythonPackage rec {
   version = "1.0.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.11";
+
   src = fetchFromGitHub {
     owner = "DLR-RM";
     repo = "python-jsonconversion";
@@ -20,15 +23,15 @@ buildPythonPackage rec {
     hash = "sha256-XmAQXu9YkkMUvpf/QVk4u1p8UyNfRb0NeoLxC1evCT4=";
   };
 
-  build-system = [
-    pdm-backend
-  ];
+  build-system = [ pdm-backend ];
 
   pythonRemoveDeps = [
     "pytest-runner"
     "pytest"
   ];
 
+  pythonRelaxDeps = [ "numpy" ];
+
   dependencies = [
     numpy
     setuptools
@@ -41,7 +44,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "This python module helps converting arbitrary Python objects into JSON strings and back";
     homepage = "https://github.com/DLR-RM/python-jsonconversion";
+    changelog = "https://github.com/DLR-RM/python-jsonconversion/releases/tag/${version}";
     license = licenses.bsd2;
-    maintainers = [ maintainers.terlar ];
+    maintainers = with maintainers; [ terlar ];
   };
 }
