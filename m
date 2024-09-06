From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.packaging-legacy: init at 23.0.post0
Date: Fri, 06 Sep 2024 14:01:15 +0000
Message-ID: <340099.patch.f179901ab1f2@nixpkgs.nixlore.dev>
In-Reply-To: <340099@nixpkgs.nixlore.dev>
References: <340099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340099/commits/f179901ab1f2e35b28ace200462d047a33d3ba76
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to support for legacy Python Packaging functionality

https://github.com/di/packaging_legacy
---
 .../packaging-legacy/default.nix              | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/packaging-legacy/default.nix

diff --git a/pkgs/development/python-modules/packaging-legacy/default.nix b/pkgs/development/python-modules/packaging-legacy/default.nix
new file mode 100644
index 000000000000..1f6b2f314c00
--- /dev/null
+++ b/pkgs/development/python-modules/packaging-legacy/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  packaging,
+  pretend,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "packaging-legacy";
+  version = "23.0.post0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "di";
+    repo = "packaging_legacy";
+    rev = "refs/tags/${version}";
+    hash = "sha256-2TnJjxasC8+c+qHY60e6Jyqhf1nQJfj/tmIA/LvUsT8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ packaging ];
+
+  nativeCheckInputs = [
+    pretend
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "packaging_legacy" ];
+
+  meta = {
+    description = "Module to support for legacy Python Packaging functionality";
+    homepage = "https://github.com/di/packaging_legacy";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 49045d27c5b8..2a1e290d46cc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9461,6 +9461,8 @@ self: super: with self; {
 
   packaging = callPackage ../development/python-modules/packaging { };
 
+  packaging-legacy = callPackage ../development/python-modules/packaging-legacy { };
+
   packbits = callPackage ../development/python-modules/packbits { };
 
   packet-python = callPackage ../development/python-modules/packet-python { };
