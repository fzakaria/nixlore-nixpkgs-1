From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python312Packages.boltons: 24.1.0 -> 25.0.0
Date: Tue, 04 Mar 2025 01:46:56 +0000
Message-ID: <386892.patch.380945f6e7cc@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892/commits/380945f6e7cc033b3cfccbac107748fb9f1d46bc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mahmoud/boltons/blob/25.0.0/CHANGELOG.md
---
 pkgs/development/python-modules/boltons/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/boltons/default.nix b/pkgs/development/python-modules/boltons/default.nix
index d0ef10d178b9..0f19424445c9 100644
--- a/pkgs/development/python-modules/boltons/default.nix
+++ b/pkgs/development/python-modules/boltons/default.nix
@@ -2,14 +2,15 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  flit-core,
   pytestCheckHook,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "boltons";
-  version = "24.1.0";
-  format = "setuptools";
+  version = "25.0.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -17,9 +18,11 @@ buildPythonPackage rec {
     owner = "mahmoud";
     repo = "boltons";
     tag = version;
-    hash = "sha256-rKBuqJ4EAm0OH97oeGOgcTcMWsloyU2u/PaBEKhm8dA=";
+    hash = "sha256-kBOU17/jRRAGb4MGawY0PY31OJf5arVz+J7xGBoMBkg=";
   };
 
+  build-system = [ flit-core ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   # Tests bind to localhost
