From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kinparse: unstable-2019-12-18 -> 1.2.3
Date: Sun, 25 May 2025 17:45:28 +0000
Message-ID: <410868.patch.88a78211ca14@nixpkgs.nixlore.dev>
In-Reply-To: <410868@nixpkgs.nixlore.dev>
References: <410868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410868/commits/88a78211ca1497080c2c2597d6d04b589431cdb3
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kinparse/default.nix       | 44 ++++++++++++-------
 1 file changed, 28 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/kinparse/default.nix b/pkgs/development/python-modules/kinparse/default.nix
index 8ddde08f68d8..7dc864b5b834 100644
--- a/pkgs/development/python-modules/kinparse/default.nix
+++ b/pkgs/development/python-modules/kinparse/default.nix
@@ -2,37 +2,49 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytest,
-  future,
   pyparsing,
+  pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "kinparse";
-  version = "unstable-2019-12-18";
-  format = "setuptools";
+  version = "1.2.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xesscorp";
     repo = "kinparse";
-    rev = "eeb3f346d57a67a471bdf111f39bef8932644481";
-    sha256 = "1nrjnybwzy93c79yylcwmb4lvkx7hixavnjwffslz0zwn32l0kx3";
+    tag = version;
+    hash = "sha256-170e2uhqpk6u/hahivWYubr3Ptb8ijymJSxhxrAfuyI=";
   };
 
-  pythonImportsCheck = [ "kinparse" ];
+  # Remove python2 build support as it breaks python >= 3.13
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace-fail "universal = 1" "universal = 0"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pyparsing ];
 
-  nativeCheckInputs = [ pytest ];
+  pythonRemoveDeps = [ "future" ];
 
-  propagatedBuildInputs = [
-    future
-    pyparsing
-  ];
+  preCheck = ''
+    substituteInPlace tests/test_kinparse.py \
+      --replace-fail "data/" "$src/tests/data/"
+  '';
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "kinparse" ];
 
-  meta = with lib; {
+  meta = {
     description = "Parser for KiCad EESCHEMA netlists";
     mainProgram = "kinparse";
     homepage = "https://github.com/xesscorp/kinparse";
-    license = licenses.mit;
-    maintainers = with maintainers; [ matthuszagh ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthuszagh ];
   };
 }
