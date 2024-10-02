From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python312Packages.irctokens: modernize
Date: Wed, 02 Oct 2024 14:49:03 +0000
Message-ID: <345945.patch.e9ab916f5230@nixpkgs.nixlore.dev>
In-Reply-To: <345945@nixpkgs.nixlore.dev>
References: <345945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345945/commits/e9ab916f523086de8c05ff295866763b3c87b845
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/irctokens/default.nix         | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/irctokens/default.nix b/pkgs/development/python-modules/irctokens/default.nix
index 5ad937806155..1e2b962d0f6a 100644
--- a/pkgs/development/python-modules/irctokens/default.nix
+++ b/pkgs/development/python-modules/irctokens/default.nix
@@ -3,14 +3,16 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+  setuptools,
   pyyaml,
-  python,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "irctokens";
   version = "2.0.2";
-  format = "setuptools";
+  pyproject = true;
+
   disabled = pythonOlder "3.6"; # f-strings
 
   src = fetchFromGitHub {
@@ -20,10 +22,12 @@ buildPythonPackage rec {
     hash = "sha256-Y9NBqxGUkt48hnXxsmfydHkJmWWb+sRrElV8C7l9bpw=";
   };
 
-  nativeCheckInputs = [ pyyaml ];
-  checkPhase = ''
-    ${python.interpreter} -m unittest test
-  '';
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pyyaml
+    unittestCheckHook
+  ];
 
   pythonImportsCheck = [ "irctokens" ];
 
