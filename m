From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.deid: 0.3.22 -> 0.3.25
Date: Wed, 11 Dec 2024 17:16:27 +0000
Message-ID: <364286.patch.e7d194c79af7@nixpkgs.nixlore.dev>
In-Reply-To: <364286@nixpkgs.nixlore.dev>
References: <364286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364286/commits/e7d194c79af7cd72c3bf670eee81fdc03fef0b5e
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deid/default.nix           | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/deid/default.nix b/pkgs/development/python-modules/deid/default.nix
index 180b7a8e2947..8d60dd9aa3e9 100644
--- a/pkgs/development/python-modules/deid/default.nix
+++ b/pkgs/development/python-modules/deid/default.nix
@@ -14,11 +14,13 @@ let
   deid-data = buildPythonPackage rec {
     pname = "deid-data";
     version = "unstable-2022-12-06";
-    format = "pyproject";
+    pyproject = true;
+
     disabled = pythonOlder "3.7";
 
-    nativeBuildInputs = [ setuptools ];
-    propagatedBuildInputs = [ pydicom ];
+    build-system = [ setuptools ];
+
+    dependencies = [ pydicom ];
 
     src = fetchFromGitHub {
       owner = "pydicom";
@@ -37,9 +39,9 @@ let
 in
 buildPythonPackage rec {
   pname = "deid";
-  version = "0.3.22";
+  version = "0.3.25";
+  pyproject = true;
 
-  format = "pyproject";
   disabled = pythonOlder "3.7";
 
   # Pypi version has no tests
@@ -47,11 +49,13 @@ buildPythonPackage rec {
     owner = "pydicom";
     repo = pname;
     # the github repo does not contain Pypi version tags:
-    rev = "40dc96125daeb65856d643e12c3d6dfec756be0d";
-    hash = "sha256-OtxQPF29eqt8I1Q12ga8a1IjBVO+VBk6y0DQmRtCNoU=";
+    rev = "830966d52846c6b721fabb4cc1c75f39eabd55cc";
+    hash = "sha256-+slwnQSeRHpoCsvZ24Gq7rOBpQL37a6Iqrj4Mqj6PCo=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     matplotlib
     pydicom
     python-dateutil
@@ -64,11 +68,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "deid" ];
 
-  meta = with lib; {
+  meta = {
     description = "Best-effort anonymization for medical images";
     mainProgram = "deid";
+    changelog = "https://github.com/pydicom/deid/blob/${version}/CHANGELOG.md";
     homepage = "https://pydicom.github.io/deid";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
   };
 }
