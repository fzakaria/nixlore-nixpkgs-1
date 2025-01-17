From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.skorch: 1.0.0 -> 1.1.0
Date: Fri, 17 Jan 2025 16:58:05 +0000
Message-ID: <374590.patch.bc1c63369293@nixpkgs.nixlore.dev>
In-Reply-To: <374590@nixpkgs.nixlore.dev>
References: <374590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374590/commits/bc1c633692936cadfd9ac232756e06fec8892012
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skorch/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
index 3e139d4714a8..a5ad7782882b 100644
--- a/pkgs/development/python-modules/skorch/default.nix
+++ b/pkgs/development/python-modules/skorch/default.nix
@@ -11,6 +11,7 @@
   torch,
   tqdm,
   flaky,
+  llvmPackages,
   pandas,
   pytestCheckHook,
   safetensors,
@@ -19,15 +20,15 @@
 
 buildPythonPackage rec {
   pname = "skorch";
-  version = "1.0.0";
+  version = "1.1.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-JcplwaeYlGRAJXRNac1Ya/hgWoHE+NWjZhCU9eaSyRQ=";
+    hash = "sha256-AguMhI/MO4DNexe5azVEXOw7laTRBN0ecFW81qqh0rY=";
   };
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   propagatedBuildInputs = [
     numpy
@@ -53,6 +54,8 @@ buildPythonPackage rec {
       --replace "--cov-config .coveragerc" ""
   '';
 
+  checkInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
+
   disabledTests =
     [
       # on CPU, these expect artifacts from previous GPU run
