From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.imread: refactor
Date: Sun, 04 Aug 2024 13:03:40 +0000
Message-ID: <332238.patch.2fec6104fefe@nixpkgs.nixlore.dev>
In-Reply-To: <332238@nixpkgs.nixlore.dev>
References: <332238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332238/commits/2fec6104fefe6baf4e020e266ddd585969d78192
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 .../development/python-modules/imread/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/imread/default.nix b/pkgs/development/python-modules/imread/default.nix
index 98ae59f9a4cd..632a3aefb8d9 100644
--- a/pkgs/development/python-modules/imread/default.nix
+++ b/pkgs/development/python-modules/imread/default.nix
@@ -18,15 +18,13 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchPypi {
-    inherit version;
-    pname = "imread";
+    inherit pname version;
     hash = "sha256-ULPXCJyGJQTCKyVu9R/kWFGzRhbbFMDr/FU2AByZYBU=";
   };
 
-  nativeBuildInputs = [
-    pkg-config
-    setuptools
-  ];
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     libjpeg
@@ -35,7 +33,7 @@ buildPythonPackage rec {
     libwebp
   ];
 
-  propagatedBuildInputs = [ numpy ];
+  dependencies = [ numpy ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -56,7 +54,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python package to load images as numpy arrays";
-    homepage = "https://imread.readthedocs.io/en/latest/";
+    homepage = "https://imread.readthedocs.io/";
+    changelog = "https://github.com/luispedro/imread/blob/v${version}/ChangeLog";
     maintainers = with maintainers; [ luispedro ];
     license = licenses.mit;
     platforms = platforms.unix;
