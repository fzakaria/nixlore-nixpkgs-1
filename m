From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.restructuredtext-lint: refactor
Date: Fri, 03 Nov 2023 16:42:38 +0000
Message-ID: <265269.patch.b46372d72575@nixpkgs.nixlore.dev>
In-Reply-To: <265269@nixpkgs.nixlore.dev>
References: <265269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265269/commits/b46372d72575986011ec6be11779d12df4c4ee88
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../restructuredtext-lint/default.nix         | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/restructuredtext-lint/default.nix b/pkgs/development/python-modules/restructuredtext-lint/default.nix
index 6ee3ae697fa1..3b7f4dfd57f1 100644
--- a/pkgs/development/python-modules/restructuredtext-lint/default.nix
+++ b/pkgs/development/python-modules/restructuredtext-lint/default.nix
@@ -1,14 +1,15 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptools
 , docutils
-, nose
-, testtools
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "restructuredtext-lint";
   version = "1.4.0";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "restructuredtext_lint";
@@ -16,16 +17,29 @@ buildPythonPackage rec {
     hash = "sha256-GyNcDJIjQatsUwOQiS656S+QubdQRgY+BHys+w8FDEU=";
   };
 
-  nativeCheckInputs = [ nose testtools ];
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [ docutils ];
 
-  checkPhase = ''
-    nosetests --nocapture
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "restructuredtext_lint/test/test.py"
+  ];
+
+  pythonImportsCheck = [
+    "restructuredtext_lint"
+  ];
 
   meta = {
     description = "reStructuredText linter";
     homepage = "https://github.com/twolfson/restructuredtext-lint";
+    changelog = "https://github.com/twolfson/restructuredtext-lint/blob/${version}/CHANGELOG.rst";
     license = lib.licenses.unlicense;
+    mainProgram = "rst-lint";
   };
 }
