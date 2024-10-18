From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.pdf2docx: modernize
Date: Fri, 18 Oct 2024 04:17:48 +0000
Message-ID: <349445.patch.cd44a4ad1e1d@nixpkgs.nixlore.dev>
In-Reply-To: <349445@nixpkgs.nixlore.dev>
References: <349445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349445/commits/cd44a4ad1e1dea6ea9042e0b3de72f84588bcc84
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pdf2docx/default.nix           | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pdf2docx/default.nix b/pkgs/development/python-modules/pdf2docx/default.nix
index 6096c5f8edaa..6cdfb3a45ea2 100644
--- a/pkgs/development/python-modules/pdf2docx/default.nix
+++ b/pkgs/development/python-modules/pdf2docx/default.nix
@@ -12,6 +12,7 @@
   opencv4,
   tkinter,
   python-docx,
+  setuptools,
 }:
 let
   version = "0.5.8";
@@ -19,25 +20,25 @@ in
 buildPythonPackage {
   pname = "pdf2docx";
   inherit version;
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "dothinking";
+    owner = "ArtifexSoftware";
     repo = "pdf2docx";
     rev = "refs/tags/v${version}";
     hash = "sha256-tMITDm2NkxWS+H/hhd2LlaPbyuI86ZKaALqqHJqb8V0=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     pip
+    setuptools
   ];
 
   pythonRemoveDeps = [ "opencv-python" ];
 
   preBuild = "echo '${version}' > version.txt";
 
-  propagatedBuildInputs = [
-    tkinter
+  dependencies = [
     pymupdf
     fire
     fonttools
@@ -59,8 +60,8 @@ buildPythonPackage {
   meta = with lib; {
     description = "Convert PDF to DOCX";
     mainProgram = "pdf2docx";
-    homepage = "https://github.com/dothinking/pdf2docx";
-    changelog = "https://github.com/dothinking/pdf2docx/releases/tag/v${version}";
+    homepage = "https://github.com/ArtifexSoftware/pdf2docx";
+    changelog = "https://github.com/ArtifexSoftware/pdf2docx/releases/tag/v${version}";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ happysalada ];
   };
