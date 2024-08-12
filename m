From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/29] python311Packages.imagecorruptions: modernize
Date: Mon, 12 Aug 2024 00:49:56 +0000
Message-ID: <334019.patch.a8f9398b683c@nixpkgs.nixlore.dev>
In-Reply-To: <334019@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019/commits/a8f9398b683c6935377156041b3a4b9724edf610
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imagecorruptions/default.nix      | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/imagecorruptions/default.nix b/pkgs/development/python-modules/imagecorruptions/default.nix
index 37a7e1e7056b..fa92484160e1 100644
--- a/pkgs/development/python-modules/imagecorruptions/default.nix
+++ b/pkgs/development/python-modules/imagecorruptions/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   numpy,
   scikit-image,
   lib,
@@ -10,19 +11,18 @@
 buildPythonPackage rec {
   pname = "imagecorruptions";
   version = "1.1.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "044e173f24d5934899bdbf3596bfbec917e8083e507eed583ab217abebbe084d";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "'opencv-python >= 3.4.5'," ""
-  '';
+  pythonRemoveDeps = [ "opencv-python" ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     numpy
     scikit-image
     opencv4
