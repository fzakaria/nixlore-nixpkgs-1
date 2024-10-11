From: "dylan madisetti" <dylan@madisetti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] marimo: 0.9.1 -> 0.9.9
Date: Fri, 11 Oct 2024 22:55:03 +0000
Message-ID: <348012.patch.99c5c62f3959@nixpkgs.nixlore.dev>
In-Reply-To: <348012@nixpkgs.nixlore.dev>
References: <348012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348012/commits/99c5c62f3959d1bcc388f964f0c64f972f81356a
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/marimo/default.nix         | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index 07bf6ae8c078..3a5c7537ab37 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -3,38 +3,42 @@
   buildPythonPackage,
   fetchPypi,
   pythonOlder,
-  setuptools,
+  hatchling,
   click,
   docutils,
   itsdangerous,
   jedi,
   markdown,
+  narwhals,
   packaging,
   psutil,
   pygments,
   pymdown-extensions,
+  pyyaml,
   ruff,
   starlette,
   tomlkit,
   uvicorn,
   websockets,
-  pyyaml,
-  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+let
   pname = "marimo";
-  version = "0.9.1";
+  version = "0.9.9";
+in
+buildPythonPackage {
+  inherit pname version;
+
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7sG6i1WusNuCpuaojFXhSfPWCA2/nzHXvMF29ApGTDg=";
+    hash = "sha256-sCN17Q98TWhscNTCItuarrpbs6sMVAZYXwka8pUzq28=";
   };
 
-  build-system = [ setuptools ];
+  nativeBuildInputs = [ hatchling ];
 
   # ruff is not packaged as a python module in nixpkgs
   pythonRemoveDeps = [ "ruff" ];
@@ -45,20 +49,19 @@ buildPythonPackage rec {
     itsdangerous
     jedi
     markdown
+    narwhals
     packaging
     psutil
     pygments
     pymdown-extensions
+    pyyaml
     ruff
     starlette
     tomlkit
     uvicorn
     websockets
-    pyyaml
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
   pythonImportsCheck = [ "marimo" ];
 
   meta = with lib; {
