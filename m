From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.zstandard: modernize
Date: Sat, 31 May 2025 15:52:25 +0000
Message-ID: <412698.patch.fcc4b91f7412@nixpkgs.nixlore.dev>
In-Reply-To: <412698@nixpkgs.nixlore.dev>
References: <412698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412698/commits/fcc4b91f7412183756d823e5993b0cb051175ded
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zstandard/default.nix      | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/zstandard/default.nix b/pkgs/development/python-modules/zstandard/default.nix
index e902ea024198..1431ef03762f 100644
--- a/pkgs/development/python-modules/zstandard/default.nix
+++ b/pkgs/development/python-modules/zstandard/default.nix
@@ -2,35 +2,43 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  isPyPy,
   cffi,
+  setuptools,
   hypothesis,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "zstandard";
   version = "0.23.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-stjGLQjnJV9o96dAuuhbPJuOVGa6qcv39X8c3grGvAk=";
   };
 
-  propagatedNativeBuildInputs = [ cffi ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools<69.0.0" "setuptools" \
+      --replace-fail "cffi==" "cffi>="
+  '';
+
+  build-system = [
+    cffi
+    setuptools
+  ];
 
-  propagatedBuildInputs = [ cffi ];
+  dependencies = lib.optionals isPyPy [ cffi ];
 
   nativeCheckInputs = [ hypothesis ];
 
   pythonImportsCheck = [ "zstandard" ];
 
-  meta = with lib; {
+  meta = {
     description = "zstandard bindings for Python";
     homepage = "https://github.com/indygreg/python-zstandard";
-    license = licenses.bsdOriginal;
-    maintainers = with maintainers; [ arnoldfarkas ];
+    license = lib.licenses.bsdOriginal;
+    maintainers = with lib.maintainers; [ arnoldfarkas ];
   };
 }
