From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-pptx: 0.6.23 -> 1.0.2
Date: Thu, 28 Nov 2024 08:23:27 +0000
Message-ID: <359781.patch.ae281b2cbafa@nixpkgs.nixlore.dev>
In-Reply-To: <359781@nixpkgs.nixlore.dev>
References: <359781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359781/commits/ae281b2cbafad5c1db36b68a62c006a9b0f42885
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-pptx/default.nix    | 45 ++++++++++---------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/python-pptx/default.nix b/pkgs/development/python-modules/python-pptx/default.nix
index 92ff6ce7857e..542ffd9f21d4 100644
--- a/pkgs/development/python-modules/python-pptx/default.nix
+++ b/pkgs/development/python-modules/python-pptx/default.nix
@@ -1,40 +1,45 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
   lxml,
-  xlsxwriter,
   pillow,
+  typing-extensions,
+  xlsxwriter,
 }:
+
 buildPythonPackage rec {
   pname = "python-pptx";
-  version = "0.6.23";
-  format = "setuptools";
+  version = "1.0.2";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-WHSX/yjneasY27B09tQFKJPIXe3JXtdd8xk2TzMf7e4=";
+  src = fetchFromGitHub {
+    owner = "scanny";
+    repo = "python-pptx";
+    rev = "v${version}";
+    hash = "sha256-KyBttTAtP8sVPjYdrY0XReB+4Xfru8GdyYWuiyNZ67w=";
   };
 
-  # postPatch = ''
-  #   substituteInPlace setup.py \
-  #     --replace "grpcio-tools>=1.47.0, <=1.48.0" "grpcio-tools>=1.47.0, <=1.52.0" \
-  #     --replace "grpcio>=1.47.0,<=1.48.0" "grpcio>=1.47.0,<=1.53.0" \
-  #     --replace "ujson>=2.0.0,<=5.4.0" "ujson>=2.0.0,<=5.7.0"
-  #   '';
+  build-system = [
+    setuptools
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     lxml
-    xlsxwriter
     pillow
+    typing-extensions
+    xlsxwriter
   ];
 
-  doCheck = false;
+  pythonImportsCheck = [
+    "pptx"
+  ];
 
-  meta = with lib; {
-    homepage = "https://github.com/scanny/python-pptx";
+  meta = {
     description = "Create Open XML PowerPoint documents in Python";
-    license = licenses.mit;
-    maintainers = with maintainers; [ happysalada ];
+    homepage = "https://github.com/scanny/python-pptx";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
   };
 }
