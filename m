From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.image-go-nord: modernize
Date: Wed, 30 Oct 2024 22:16:37 +0000
Message-ID: <352473.patch.a7ea63b05591@nixpkgs.nixlore.dev>
In-Reply-To: <352473@nixpkgs.nixlore.dev>
References: <352473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352473/commits/a7ea63b055915050fc95d282e9509f8f112ba9b7
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/image-go-nord/default.nix  | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/image-go-nord/default.nix b/pkgs/development/python-modules/image-go-nord/default.nix
index 7138340d94a6..aed3810f0c05 100644
--- a/pkgs/development/python-modules/image-go-nord/default.nix
+++ b/pkgs/development/python-modules/image-go-nord/default.nix
@@ -5,15 +5,18 @@
   ffmpeg-python,
   numpy,
   pillow,
+  pypaInstallHook,
   pytestCheckHook,
   pythonOlder,
   requests,
+  setuptoolsBuildHook,
 }:
 
 buildPythonPackage rec {
   pname = "image-go-nord";
   version = "1.1.0";
-  format = "setuptools";
+  pyproject = false;
+
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
@@ -23,7 +26,12 @@ buildPythonPackage rec {
     hash = "sha256-2Dnl0dcdMo4PnhHTb/5cJ7C0CvW84av4CCbrTLPqopg=";
   };
 
-  propagatedBuildInputs = [
+  nativeBuildInputs = [
+    pypaInstallHook
+    setuptoolsBuildHook
+  ];
+
+  dependencies = [
     ffmpeg-python
     numpy
     pillow
@@ -32,10 +40,13 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  meta = with lib; {
+  pythonImportsCheck = [ "ImageGoNord" ];
+
+  meta = {
     description = "Tool that can convert rgb images to nordtheme palette";
     homepage = "https://github.com/Schrodinger-Hat/ImageGoNord-pip";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kranzes ];
+    changelog = "https://github.com/Schroedinger-Hat/ImageGoNord-pip/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kranzes ];
   };
 }
