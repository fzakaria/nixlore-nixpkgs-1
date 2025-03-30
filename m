From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.py-dactyl: init at 2.0.5
Date: Sun, 30 Mar 2025 05:43:06 +0000
Message-ID: <394531.patch.a6c74872117d@nixpkgs.nixlore.dev>
In-Reply-To: <394531@nixpkgs.nixlore.dev>
References: <394531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394531/commits/a6c74872117de18c2a2d2ae502828065b274ea79
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-dactyl/default.nix      | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-dactyl/default.nix

diff --git a/pkgs/development/python-modules/py-dactyl/default.nix b/pkgs/development/python-modules/py-dactyl/default.nix
new file mode 100644
index 000000000000..7906828e1ba0
--- /dev/null
+++ b/pkgs/development/python-modules/py-dactyl/default.nix
@@ -0,0 +1,48 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "py-dactyl";
+  version = "2.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "iamkubi";
+    repo = "pydactyl";
+    tag = "v${version}";
+    hash = "sha256-yw5S4I4mtb9URnZ1So1nlZi4v7y0Nz4msx+8SwSi8N4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+  ];
+
+  pythonImportsCheck = [ "pydactyl" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # upstream's tests are not fully maintained
+    "test_get_file_contents"
+    "test_paginated_response_multipage_iterator"
+    "test_pterodactyl_client_debug_param"
+  ];
+
+  meta = {
+    changelog = "https://github.com/iamkubi/pydactyl/releases/tag/${src.tag}";
+    description = "Python wrapper for the Pterodactyl Panel API";
+    homepage = "https://github.com/iamkubi/pydactyl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7aaf06856b21..d021eaaab78f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11554,6 +11554,8 @@ self: super: with self; {
 
   py-cpuinfo = callPackage ../development/python-modules/py-cpuinfo { };
 
+  py-dactyl = callPackage ../development/python-modules/py-dactyl { };
+
   py-datastruct = callPackage ../development/python-modules/py-datastruct { };
 
   py-deprecate = callPackage ../development/python-modules/py-deprecate { };
