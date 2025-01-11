From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.result: refactor
Date: Sat, 11 Jan 2025 12:15:10 +0000
Message-ID: <372913.patch.585cfbd8b77d@nixpkgs.nixlore.dev>
In-Reply-To: <372913@nixpkgs.nixlore.dev>
References: <372913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372913/commits/585cfbd8b77d4c72ad4ca9273e0b3a42ee86c84e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/result/default.nix         | 29 +++++++------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/result/default.nix b/pkgs/development/python-modules/result/default.nix
index db123e031067..cd4793401976 100644
--- a/pkgs/development/python-modules/result/default.nix
+++ b/pkgs/development/python-modules/result/default.nix
@@ -2,21 +2,19 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
   pytest-asyncio,
-  nix-update-script,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
   setuptools,
-  wheel,
 }:
 
 buildPythonPackage rec {
   pname = "result";
   version = "0.17.0";
   pyproject = true;
-  build-system = [
-    setuptools
-    wheel
-  ];
+
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "rustedpy";
@@ -25,27 +23,20 @@ buildPythonPackage rec {
     hash = "sha256-o+7qKxGQCeMUnsmEReggvf+XwQWFHRCYArYk3DxCa50=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace '"--flake8",' "" \
-      --replace '"--tb=short",' "" \
-      --replace '"--cov=result",' "" \
-      --replace '"--cov=tests",' "" \
-      --replace '"--cov-report=term",' "" \
-      --replace '"--cov-report=xml",' ""
-  '';
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
   ];
 
-  passthru.updateScript = nix-update-script { };
   pythonImportsCheck = [ "result" ];
 
   meta = with lib; {
-    description = "A simple Result type for Python 3 inspired by Rust, fully type annotated";
+    description = "A Rust-like result type for Python";
     homepage = "https://github.com/rustedpy/result";
+    changelog = "https://github.com/rustedpy/result/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with lib.maintainers; [ emattiza ];
   };
