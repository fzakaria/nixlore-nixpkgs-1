From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python311Packages.oslo-context: 5.5.0 -> 5.6.0
Date: Sun, 25 Aug 2024 10:57:53 +0000
Message-ID: <337223.patch.5e6a1b86fccd@nixpkgs.nixlore.dev>
In-Reply-To: <337223@nixpkgs.nixlore.dev>
References: <337223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337223/commits/5e6a1b86fccdddbf3c775f2de3149d54245baae0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/oslo.context/compare/5.5.0...5.6.0
---
 .../python-modules/oslo-context/default.nix          | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-context/default.nix b/pkgs/development/python-modules/oslo-context/default.nix
index cbb8cad1bbae..41d56c34ac4b 100644
--- a/pkgs/development/python-modules/oslo-context/default.nix
+++ b/pkgs/development/python-modules/oslo-context/default.nix
@@ -6,15 +6,17 @@
   oslotest,
   stestr,
   pbr,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "oslo.context";
-  version = "5.5.0";
+  version = "5.6.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-6uAxeymSjxk030xguGD+hiUkfLKXxcxi/vjrWCexL6w=";
+    hash = "sha256-UiLDJja+BwojDfnTFBoLJ6lfCjtpePTBSFvK2kekw8s=";
   };
 
   postPatch = ''
@@ -23,7 +25,9 @@ buildPythonPackage rec {
     rm test-requirements.txt
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     debtcollector
     pbr
   ];
@@ -34,7 +38,9 @@ buildPythonPackage rec {
   ];
 
   checkPhase = ''
+    runHook preCheck
     stestr run
+    runHook postCheck
   '';
 
   pythonImportsCheck = [ "oslo_context" ];
