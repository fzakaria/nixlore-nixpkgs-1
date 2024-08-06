From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pyemoncms: init at 0.1.1
Date: Tue, 06 Aug 2024 12:04:13 +0000
Message-ID: <332708.patch.890c333d2d35@nixpkgs.nixlore.dev>
In-Reply-To: <332708@nixpkgs.nixlore.dev>
References: <332708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332708/commits/890c333d2d35db96d24c47a4191c67bb7b3d12f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyemoncms/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyemoncms/default.nix

diff --git a/pkgs/development/python-modules/pyemoncms/default.nix b/pkgs/development/python-modules/pyemoncms/default.nix
new file mode 100644
index 000000000000..651b31bd7a7f
--- /dev/null
+++ b/pkgs/development/python-modules/pyemoncms/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  pytest-aiohttp,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyemoncms";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Open-Building-Management";
+    repo = "pyemoncms";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-IBrYys0i9pTAw9ul8bqni0H3KNSvKQYNU6D4OSfR6ZE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  pythonImportsCheck = [ "pyemoncms" ];
+
+  nativeCheckInputs = [
+    pytest-aiohttp
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # requires networking
+    "test_timeout"
+  ];
+
+  meta = {
+    changelog = "https://github.com/Open-Building-Management/pyemoncms/releases/tag/v${version}";
+    description = "Python library for emoncms API";
+    homepage = "https://github.com/Open-Building-Management/pyemoncms";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e799f5000a3..ca1af64ec373 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11302,6 +11302,8 @@ self: super: with self; {
 
   pyemd = callPackage ../development/python-modules/pyemd { };
 
+  pyemoncms = callPackage ../development/python-modules/pyemoncms { };
+
   pyemvue = callPackage ../development/python-modules/pyemvue { };
 
   pyenchant = callPackage ../development/python-modules/pyenchant {
