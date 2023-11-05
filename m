From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.latexify-py: 0.2.0 -> 0.3.1
Date: Sun, 05 Nov 2023 20:18:17 +0000
Message-ID: <265721.patch.a6a80ca903f6@nixpkgs.nixlore.dev>
In-Reply-To: <265721@nixpkgs.nixlore.dev>
References: <265721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265721/commits/a6a80ca903f6470876395496c80ed6c39b0f0bd3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: google/latexify_py@refs/tags/v0.2.0...v0.3.1

Changelog: https://github.com/google/latexify_py/releases/tag/v0.3.1
---
 .../python-modules/latexify-py/default.nix    | 30 +++++++++++++------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/latexify-py/default.nix b/pkgs/development/python-modules/latexify-py/default.nix
index f0da746107b0..cecba90e33ea 100644
--- a/pkgs/development/python-modules/latexify-py/default.nix
+++ b/pkgs/development/python-modules/latexify-py/default.nix
@@ -1,38 +1,50 @@
 { lib
 , buildPythonPackage
+, dill
 , fetchFromGitHub
 , hatchling
-, dill
 , pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "latexify-py";
-  version = "0.2.0";
+  version = "0.3.1";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "google";
     repo = "latexify_py";
     rev = "refs/tags/v${version}";
-    hash = "sha256-b0/cKMfIONVd6A5AYRyLx/qsFVpUjeAsadQyu/mPYxo=";
+    hash = "sha256-uWSLs7Dem+cj93RWIincCXzPkjZUwQskpDac/L+fgjQ=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    dill
+  ];
 
-  propagatedBuildInputs = [ dill ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "latexify"
+  ];
 
   preCheck = ''
     cd src
   '';
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "latexify" ];
-
   meta = with lib; {
     description = "Generates LaTeX math description from Python functions";
     homepage = "https://github.com/google/latexify_py";
+    changelog = "https://github.com/google/latexify_py/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ prusnak ];
   };
