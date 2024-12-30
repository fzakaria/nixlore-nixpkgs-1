From: "Quentin Boyer" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.periodiq: 0.12.1 -> 0.13.0
Date: Mon, 30 Dec 2024 12:39:29 +0000
Message-ID: <369382.patch.8fc8a565fc82@nixpkgs.nixlore.dev>
In-Reply-To: <369382@nixpkgs.nixlore.dev>
References: <369382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369382/commits/8fc8a565fc825d6e0ed6f12fbe22caf8b9cd8e87
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/bersace/periodiq/-/compare/v0.12.1...v0.13.0
---
 .../python-modules/periodiq/default.nix       | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/periodiq/default.nix b/pkgs/development/python-modules/periodiq/default.nix
index 19eea2d9290e..c909082ee864 100644
--- a/pkgs/development/python-modules/periodiq/default.nix
+++ b/pkgs/development/python-modules/periodiq/default.nix
@@ -9,11 +9,12 @@
   setuptools,
   pytest-mock,
   pytestCheckHook,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "periodiq";
-  version = "0.12.1";
+  version = "0.13.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.5";
@@ -21,15 +22,14 @@ buildPythonPackage rec {
   src = fetchFromGitLab {
     owner = "bersace";
     repo = "periodiq";
-    rev = "v${version}";
-    hash = "sha256-Ar0n+Wi1OUtRdhVxrU7Nz4je8ylaHgPZbXE0a30hzU0=";
+    tag = "v${version}";
+    hash = "sha256-Pyh/T3/HGPYyaXjyM0wkQ1V7p5ibqxE1Q62QwCIJ8To=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace 'pendulum = "^2.0"' 'pendulum = "*"' \
-      --replace 'poetry>=0.12' 'poetry-core' \
-      --replace 'poetry.masonry.api' 'poetry.core.masonry.api'
+      --replace-fail 'poetry>=0.12' 'poetry-core' \
+      --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api'
   '';
 
   nativeBuildInputs = [ poetry-core ];
@@ -43,17 +43,19 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mock
+    versionCheckHook
   ];
+  versionCheckProgramArg = [ "--version" ];
 
   pytestFlagsArray = [ "tests/unit" ];
 
   pythonImportsCheck = [ "periodiq" ];
 
-  meta = with lib; {
+  meta = {
     description = "Simple Scheduler for Dramatiq Task Queue";
     mainProgram = "periodiq";
     homepage = "https://pypi.org/project/periodiq/";
-    license = licenses.lgpl3Only;
-    maintainers = with maintainers; [ traxys ];
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ traxys ];
   };
 }
