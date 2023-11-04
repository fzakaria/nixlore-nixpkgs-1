From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.vega-datasets: refactor
Date: Sat, 04 Nov 2023 05:08:43 +0000
Message-ID: <265390.patch.9d3c9da4d510@nixpkgs.nixlore.dev>
In-Reply-To: <265390@nixpkgs.nixlore.dev>
References: <265390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265390/commits/9d3c9da4d5106adb53dee077f046d3b955465ec4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vega-datasets/default.nix  | 32 +++++++++++++++----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/vega-datasets/default.nix b/pkgs/development/python-modules/vega-datasets/default.nix
index f92cde6a6592..e0c9133767fc 100644
--- a/pkgs/development/python-modules/vega-datasets/default.nix
+++ b/pkgs/development/python-modules/vega-datasets/default.nix
@@ -1,26 +1,44 @@
-{ lib, buildPythonPackage, fetchPypi, pandas, pytest }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, pandas
+, pytestCheckHook
+}:
 
 buildPythonPackage rec {
   pname = "vega-datasets";
   version = "0.9.0";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "vega_datasets";
     inherit version;
-    sha256 = "9dbe9834208e8ec32ab44970df315de9102861e4cda13d8e143aab7a80d93fc0";
+    hash = "sha256-nb6YNCCOjsMqtElw3zFd6RAoYeTNoT2OFDqreoDZP8A=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [ pandas ];
 
-  nativeCheckInputs = [ pytest ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [
+    "--doctest-modules"
+  ];
 
-  checkPhase = ''
-    py.test vega_datasets --doctest-modules -k 'not column_names'
-  '';
+  pythonImportsCheck = [
+    "vega_datasets"
+  ];
 
-  meta = with lib; {
+  meta = with lib; let
+    tag = removeSuffix ".0" "v${version}";
+  in {
     description = "A Python package for offline access to vega datasets";
     homepage = "https://github.com/altair-viz/vega_datasets";
+    changelog = "https://github.com/altair-viz/vega_datasets/blob/${tag}/CHANGES.md";
     license = licenses.mit;
   };
 }
