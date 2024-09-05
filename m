From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.fickling: init at 0.1.3
Date: Thu, 05 Sep 2024 12:35:11 +0000
Message-ID: <339785.patch.f4ec76bd673f@nixpkgs.nixlore.dev>
In-Reply-To: <339785@nixpkgs.nixlore.dev>
References: <339785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339785/commits/f4ec76bd673f5658b1b136885051e9581e463216
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Python pickling decompiler and static analyzer

https://github.com/trailofbits/fickling
---
 .../python-modules/fickling/default.nix       | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/fickling/default.nix

diff --git a/pkgs/development/python-modules/fickling/default.nix b/pkgs/development/python-modules/fickling/default.nix
new file mode 100644
index 000000000000..a5de0d913a2c
--- /dev/null
+++ b/pkgs/development/python-modules/fickling/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  astunparse,
+  buildPythonPackage,
+  distutils,
+  fetchFromGitHub,
+  fickling,
+  flit-core,
+  numpy,
+  pytestCheckHook,
+  pythonOlder,
+  torch,
+  torchvision,
+}:
+
+buildPythonPackage rec {
+  pname = "fickling";
+  version = "0.1.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "trailofbits";
+    repo = "fickling";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/cV1XhJ8KMFby9nZ/qXEYxf+P6352Q2DZOLuvebyuHQ=";
+  };
+
+  build-system = [
+    distutils
+    flit-core
+  ];
+
+  dependencies = [ astunparse ];
+
+  optional-dependencies = {
+    torch = [
+      torch
+      torchvision
+    ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "fickling" ];
+
+  meta = with lib; {
+    description = "A Python pickling decompiler and static analyzer";
+    homepage = "https://github.com/trailofbits/fickling";
+    changelog = "https://github.com/trailofbits/fickling/releases/tag/v${version}";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 88504c16e663..8c80523085a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4356,6 +4356,8 @@ self: super: with self; {
 
   fiblary3-fork = callPackage ../development/python-modules/fiblary3-fork { };
 
+  fickling = callPackage ../development/python-modules/fickling { };
+
   fido2 = callPackage ../development/python-modules/fido2 { };
 
   fields = callPackage ../development/python-modules/fields { };
