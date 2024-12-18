From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ome-zarr: 0.9.0 -> 0.10.2
Date: Wed, 18 Dec 2024 12:57:22 +0000
Message-ID: <366142.patch.6f2595bb72f6@nixpkgs.nixlore.dev>
In-Reply-To: <366142@nixpkgs.nixlore.dev>
References: <366142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366142/commits/6f2595bb72f6a88b5227156df202bf199c03a11d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ome-zarr/default.nix       | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/ome-zarr/default.nix b/pkgs/development/python-modules/ome-zarr/default.nix
index ae082ec7d857..d20e3a88845f 100644
--- a/pkgs/development/python-modules/ome-zarr/default.nix
+++ b/pkgs/development/python-modules/ome-zarr/default.nix
@@ -11,24 +11,30 @@
   numpy,
   requests,
   scikit-image,
+  setuptools,
   toolz,
   zarr,
 }:
 
 buildPythonPackage rec {
   pname = "ome-zarr";
-  version = "0.9.0";
-  format = "setuptools";
-  disabled = pythonOlder "3.6";
+  version = "0.10.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "ome";
     repo = "ome-zarr-py";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-YOG9+ONf2OnkSZBL/Vb8Inebx4XDSGJb2fqypaWebhY=";
+    tag = "v${version}";
+    hash = "sha256-USWMae7sBY6P/Sf4418ne/y8gZlz6mcYhSfJtlxJvGI=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     numpy
     dask
     distributed
@@ -81,12 +87,12 @@ buildPythonPackage rec {
     "ome_zarr.utils"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Implementation of next-generation file format (NGFF) specifications for storing bioimaging data in the cloud";
     homepage = "https://pypi.org/project/ome-zarr";
     changelog = "https://github.com/ome/ome-zarr-py/blob/v${version}/CHANGELOG.md";
-    license = licenses.bsd2;
-    maintainers = [ maintainers.bcdarwin ];
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.bcdarwin ];
     mainProgram = "ome_zarr";
   };
 }
