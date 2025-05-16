From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.bitstruct: fetch from GitHub
Date: Fri, 16 May 2025 02:38:27 +0000
Message-ID: <407511.patch.5f41abaa04fb@nixpkgs.nixlore.dev>
In-Reply-To: <407511@nixpkgs.nixlore.dev>
References: <407511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407511/commits/5f41abaa04fb6633324ecdeecc8250193933dc73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bitstruct/default.nix           | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/bitstruct/default.nix b/pkgs/development/python-modules/bitstruct/default.nix
index 6a75c9c9acb2..03cb7c8ad807 100644
--- a/pkgs/development/python-modules/bitstruct/default.nix
+++ b/pkgs/development/python-modules/bitstruct/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pytestCheckHook,
   setuptools,
 }:
@@ -11,15 +11,17 @@ buildPythonPackage rec {
   version = "8.21.0";
   pyproject = true;
 
+  src = fetchFromGitHub {
+    owner = "eerimoq";
+    repo = "bitstruct";
+    tag = version;
+    hash = "sha256-r2FPfSoW1Za7kglwpPXnWvWwzhAB8fQXiLPmbsi/8Ps=";
+  };
+
   build-system = [
     setuptools
   ];
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-/wvklopFyvhojgdfVcyno/6SErBpumflsnsJJqEZSKw=";
-  };
-
   pythonImportsCheck = [ "bitstruct" ];
 
   nativeCheckInputs = [
