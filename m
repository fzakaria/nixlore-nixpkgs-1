From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.objexplore: refactor
Date: Sat, 20 Jul 2024 16:56:02 +0000
Message-ID: <328700.patch.98028b791b72@nixpkgs.nixlore.dev>
In-Reply-To: <328700@nixpkgs.nixlore.dev>
References: <328700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328700/commits/98028b791b722d7ceca5df8622686ca78f989f5f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Sort inputs
- Replace `substituteInPlace` with `pythonRelaxDeps`
- Change `with lib;` to smaller with statements (license, maintainers)
- Use `refs/tags` for version
---
 .../python-modules/objexplore/default.nix     | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/objexplore/default.nix b/pkgs/development/python-modules/objexplore/default.nix
index 189af2fc0515..25e63a706c8f 100644
--- a/pkgs/development/python-modules/objexplore/default.nix
+++ b/pkgs/development/python-modules/objexplore/default.nix
@@ -1,13 +1,13 @@
 {
-  blessed,
-  buildPythonPackage,
-  fetchFromGitHub,
   lib,
-  pandas,
-  pytestCheckHook,
+  buildPythonPackage,
   pythonOlder,
-  rich,
+  fetchFromGitHub,
   setuptools,
+  blessed,
+  rich,
+  pytestCheckHook,
+  pandas
 }:
 
 buildPythonPackage rec {
@@ -20,14 +20,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "kylepollina";
     repo = "objexplore";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-FFQIiip7pk9fQhjGLxMSMakwoXbzaUjXcbQgDX52dnI=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '==' '>='
-  '';
+  pythonRelaxDeps = [ "blessed" "rich" ];
 
   build-system = [ setuptools ];
 
@@ -53,10 +50,10 @@ buildPythonPackage rec {
     "objexplore.utils"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Terminal UI to interactively inspect and explore Python objects";
     homepage = "https://github.com/kylepollina/objexplore";
-    license = licenses.mit;
-    maintainers = with maintainers; [ pbsds ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbsds ];
   };
 }
