From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.pymorphy3: refactor
Date: Mon, 13 Jan 2025 06:01:36 +0000
Message-ID: <373369.patch.0cccde8a94b7@nixpkgs.nixlore.dev>
In-Reply-To: <373369@nixpkgs.nixlore.dev>
References: <373369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373369/commits/0cccde8a94b75b3460a7251d44cd1a61db2467f1
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymorphy3/default.nix      | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pymorphy3/default.nix b/pkgs/development/python-modules/pymorphy3/default.nix
index 3e7a31f6989b..d52bb98b3cc7 100644
--- a/pkgs/development/python-modules/pymorphy3/default.nix
+++ b/pkgs/development/python-modules/pymorphy3/default.nix
@@ -4,29 +4,28 @@
   buildPythonPackage,
   click,
   dawg-python,
-  docopt,
   pytestCheckHook,
   pymorphy3-dicts-ru,
-  pymorphy3-dicts-uk,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pymorphy3";
   version = "2.0.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "no-plagiarism";
-    repo = pname;
+    repo = "pymorphy3";
     tag = version;
     hash = "sha256-qYZm88wNOyZBb2Qhdpw83Oh679/dkWmrL/hQYsgEsaM=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     dawg-python
-    docopt
     pymorphy3-dicts-ru
-    pymorphy3-dicts-uk
   ];
 
   optional-dependencies.CLI = [ click ];
@@ -35,11 +34,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pymorphy3" ];
 
-  meta = with lib; {
+  meta = {
     description = "Morphological analyzer/inflection engine for Russian and Ukrainian";
     mainProgram = "pymorphy";
     homepage = "https://github.com/no-plagiarism/pymorphy3";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jboy ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jboy ];
   };
 }
