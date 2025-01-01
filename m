From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyviz-comms: 2.2.1 -> 3.0.3
Date: Wed, 01 Jan 2025 05:31:24 +0000
Message-ID: <369866.patch.eb8171e4d1ee@nixpkgs.nixlore.dev>
In-Reply-To: <369866@nixpkgs.nixlore.dev>
References: <369866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369866/commits/eb8171e4d1ee7baa54ec6556d75977d09578d31f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/holoviz/pyviz_comms/compare/v2.2.1...v3.0.3
---
 .../python-modules/pyviz-comms/default.nix    | 32 ++++++++++++++-----
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyviz-comms/default.nix b/pkgs/development/python-modules/pyviz-comms/default.nix
index a83c27077965..5588b7b5ea14 100644
--- a/pkgs/development/python-modules/pyviz-comms/default.nix
+++ b/pkgs/development/python-modules/pyviz-comms/default.nix
@@ -1,21 +1,37 @@
 {
   buildPythonPackage,
   fetchPypi,
+  hatch-jupyter-builder,
+  hatch-nodejs-version,
+  hatchling,
   lib,
   param,
   panel,
 }:
 
 buildPythonPackage rec {
-  pname = "pyviz_comms";
-  version = "2.2.1";
+  pname = "pyviz-comms";
+  version = "3.0.3";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-omFFuM5D0tk0s8aCbXe5E84QXFKOsuSUyJCz41Jd3zM=";
+    pname = "pyviz_comms";
+    inherit version;
+    hash = "sha256-/eSgF8IhPs7mOppnQUMchF5CpcexWI5Ke6LkNwxYNyg=";
   };
 
-  propagatedBuildInputs = [ param ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"jupyterlab>=4.0.0,<5",' ""
+  '';
+
+  build-system = [
+    hatch-jupyter-builder
+    hatch-nodejs-version
+    hatchling
+  ];
+
+  dependencies = [ param ];
 
   # there are not tests with the package
   doCheck = false;
@@ -26,10 +42,10 @@ buildPythonPackage rec {
     inherit panel;
   };
 
-  meta = with lib; {
-    description = "Launch jobs, organize the output, and dissect the results";
+  meta = {
+    description = "Bidirectional communication for the HoloViz ecosystem";
     homepage = "https://pyviz.org/";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
