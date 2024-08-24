From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/39] python312Packages.videocr: modernize
Date: Sat, 24 Aug 2024 00:37:44 +0000
Message-ID: <336899.patch.7b602b545698@nixpkgs.nixlore.dev>
In-Reply-To: <336899@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899/commits/7b602b5456989ac8223c4f1e15fd0a0357d63635
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/videocr/default.nix          | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/videocr/default.nix b/pkgs/development/python-modules/videocr/default.nix
index cb388dd66d00..262c109325d9 100644
--- a/pkgs/development/python-modules/videocr/default.nix
+++ b/pkgs/development/python-modules/videocr/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   levenshtein,
   pytesseract,
   opencv4,
@@ -11,14 +12,16 @@
 buildPythonPackage rec {
   pname = "videocr";
   version = "0.1.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1clifwczvhvbaw2spgxkkyqsbqh21vyfw3rh094pxfmq89ylyj63";
+    hash = "sha256-w0hPfUK4un5JAjAP7vwOAuKlsZ+zv6sFV2vD/Rl3kbI=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     levenshtein
     pytesseract
     opencv4
@@ -27,12 +30,12 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "python-Levenshtein" "Levenshtein" \
-      --replace "opencv-python" "opencv"
+      --replace-fail "python-Levenshtein" "Levenshtein" \
+      --replace-fail "opencv-python" "opencv"
     substituteInPlace videocr/constants.py \
-      --replace "master" "main"
+      --replace-fail "master" "main"
     substituteInPlace videocr/video.py \
-      --replace '--tessdata-dir "{}"' '--tessdata-dir="{}"'
+      --replace-fail '--tessdata-dir "{}"' '--tessdata-dir="{}"'
   '';
 
   # Project has no tests
