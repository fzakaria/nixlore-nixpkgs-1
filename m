From: "P." <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.gaphas: 3.11.3 -> 4.0.0, use fetchFromGitHub
Date: Wed, 24 Jan 2024 15:34:20 +0000
Message-ID: <283526.patch.3a92f0caba2c@nixpkgs.nixlore.dev>
In-Reply-To: <283526@nixpkgs.nixlore.dev>
References: <283526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283526/commits/3a92f0caba2ce591eddb10208f98f92be87e215f
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../better-exceptions/default.nix             | 34 +++++++++++++++++++
 .../python-modules/gaphas/default.nix         | 34 ++++++++++++-------
 2 files changed, 55 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/python-modules/better-exceptions/default.nix

diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
new file mode 100644
index 000000000000..00495274c199
--- /dev/null
+++ b/pkgs/development/python-modules/better-exceptions/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools  
+}:
+
+buildPythonPackage rec {
+  pname = "better-exceptions";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Qix-";
+    repo = "better-exceptions";
+    rev = version;
+    hash = "";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "better_exceptions"
+  ];
+
+  meta = {
+    description = "Pretty and useful exceptions in Python, automatically";
+    homepage = "https://github.com/Qix-/better-exceptions";
+    changelog = "https://github.com/Qix-/better-exceptions/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wolfangaukang ];
+  };
+}
diff --git a/pkgs/development/python-modules/gaphas/default.nix b/pkgs/development/python-modules/gaphas/default.nix
index 52428bc3c4eb..c4a3dc5bdc20 100644
--- a/pkgs/development/python-modules/gaphas/default.nix
+++ b/pkgs/development/python-modules/gaphas/default.nix
@@ -1,42 +1,50 @@
 { lib
 , buildPythonPackage
 , pythonOlder
-, fetchPypi
+, fetchFromGitHub
 , poetry-core
 , gobject-introspection
-, gtk3
+, gtk4
 , pycairo
 , pygobject3
-, typing-extensions
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "gaphas";
-  version = "3.11.3";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-NpmNIwZqvWAJDkUEb6+GpfQaRCVtjQk4odkaOd2D2ok=";
+  version = "4.0.0";
+  pyproject = true;
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "gaphor";
+    repo = "gaphas";
+    rev = version;
+    hash = "sha256-GvEa1plRA4LtmIxdRv2F20pAL+C21bVNsJ+FCKVSwYw=";
   };
 
   nativeBuildInputs = [
     poetry-core
+    # Solves ValueError: Namespace Gdk not available
     gobject-introspection
   ];
 
   buildInputs = [
-    gtk3
+    gtk4
   ];
 
   propagatedBuildInputs = [
     pycairo
     pygobject3
-    typing-extensions
   ];
 
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  # Getting a segmentation fault when running tests
+  doCheck = false;
+
   pythonImportsCheck = [
     "gaphas"
   ];
