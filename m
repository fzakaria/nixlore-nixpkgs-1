From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcsi: cleanup
Date: Thu, 13 Feb 2025 12:51:35 +0000
Message-ID: <381742.patch.3f804eb5eb23@nixpkgs.nixlore.dev>
In-Reply-To: <381742@nixpkgs.nixlore.dev>
References: <381742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381742/commits/3f804eb5eb234c900d3a5dc8fc455895dc0c3a7e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcsi/package.nix | 44 +++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/vc/vcsi/package.nix b/pkgs/by-name/vc/vcsi/package.nix
index 823a932f08f7..3d679991385b 100644
--- a/pkgs/by-name/vc/vcsi/package.nix
+++ b/pkgs/by-name/vc/vcsi/package.nix
@@ -3,49 +3,57 @@
   python3Packages,
   fetchFromGitHub,
   ffmpeg,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "vcsi";
   version = "7.0.16";
-
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "amietn";
-    repo = pname;
-    rev = "v${version}";
+    repo = "vcsi";
+    tag = "v${version}";
     hash = "sha256-I0o6GX/TNMfU+rQtSqReblRplXPynPF6m2zg0YokmtI=";
   };
 
-  nativeBuildInputs = [ python3Packages.poetry-core ];
+  build-system = with python3Packages; [
+    poetry-core
+  ];
 
-  nativeCheckInputs = [
-    python3Packages.pytestCheckHook
+  pythonRelaxDeps = [
+    "numpy"
+    "pillow"
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
+    jinja2
     numpy
+    parsedatetime
     pillow
-    jinja2
     texttable
-    parsedatetime
-  ];
-
-  pythonRelaxDeps = [
-    "numpy"
-    "pillow"
   ];
 
   pythonImportsCheck = [ "vcsi" ];
 
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ffmpeg ]}" ];
 
-  meta = with lib; {
+  nativeCheckInputs =
+    [
+      versionCheckHook
+    ]
+    ++ (with python3Packages; [
+      pytestCheckHook
+    ]);
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
     description = "Create video contact sheets";
     homepage = "https://github.com/amietn/vcsi";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/amietn/vcsi/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       dandellion
       zopieux
     ];
