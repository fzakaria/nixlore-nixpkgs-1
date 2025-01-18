From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] python312Packages.jupyter-events: 0.10.0 -> 0.11.0
Date: Sat, 18 Jan 2025 09:01:37 +0000
Message-ID: <374760.patch.65f44ca91918@nixpkgs.nixlore.dev>
In-Reply-To: <374760@nixpkgs.nixlore.dev>
References: <374760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374760/commits/65f44ca919186dcaa1c1d18157a890714a97732b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyter/jupyter_events/compare/refs/tags/v0.10.0...v0.11.0

Changelog: https://github.com/jupyter/jupyter_events/releases/tag/v0.11.0
---
 .../python-modules/jupyter-events/default.nix | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-events/default.nix b/pkgs/development/python-modules/jupyter-events/default.nix
index 93b6129e384b..0f7caeb8b45d 100644
--- a/pkgs/development/python-modules/jupyter-events/default.nix
+++ b/pkgs/development/python-modules/jupyter-events/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   pythonOlder,
 
   # build
@@ -12,6 +13,8 @@
   python-json-logger,
   pyyaml,
   referencing,
+  rfc3339-validator,
+  rfc3986-validator,
   traitlets,
 
   # optionals
@@ -26,25 +29,34 @@
 
 buildPythonPackage rec {
   pname = "jupyter-events";
-  version = "0.10.0";
+  version = "0.11.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "jupyter";
     repo = "jupyter_events";
     tag = "v${version}";
-    hash = "sha256-8aps8aNgXw+XbDgtCvWw+Ij1Cm1N0G+wcL35ySkofOk=";
+    hash = "sha256-e+BxJc/i5lpljvv6Uwqwrog+nLJ4NOBSqd47Q7DELOE=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  patches = [
+    # https://github.com/jupyter/jupyter_events/pull/110
+    (fetchpatch2 {
+      name = "python-json-logger-compatibility.patch";
+      url = "https://github.com/jupyter/jupyter_events/commit/6704ea630522f44542d83608f750da0068e41443.patch";
+      hash = "sha256-PfmOlbXRFdQxhM3SngjjUNsiueuUfCO7xlyLDGSnzj4=";
+    })
+  ];
+
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     jsonschema
     python-json-logger
     pyyaml
     referencing
+    rfc3339-validator
+    rfc3986-validator
     traitlets
   ] ++ jsonschema.optional-dependencies.format-nongpl;
 
@@ -67,12 +79,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jupyter_events" ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/jupyter/jupyter_events/releases/tag/v${version}";
     description = "Configurable event system for Jupyter applications and extensions";
     mainProgram = "jupyter-events";
     homepage = "https://github.com/jupyter/jupyter_events";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
