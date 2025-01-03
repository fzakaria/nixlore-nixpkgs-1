From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.ahocorapy: init at 1.6.2
Date: Fri, 03 Jan 2025 17:56:37 +0000
Message-ID: <370679.patch.9f0b60a08db9@nixpkgs.nixlore.dev>
In-Reply-To: <370679@nixpkgs.nixlore.dev>
References: <370679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370679/commits/9f0b60a08db9932dcb287282d51917dc1196405b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ahocorapy/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/ahocorapy/default.nix

diff --git a/pkgs/development/python-modules/ahocorapy/default.nix b/pkgs/development/python-modules/ahocorapy/default.nix
new file mode 100644
index 000000000000..cd4f90e8ae5c
--- /dev/null
+++ b/pkgs/development/python-modules/ahocorapy/default.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  future,
+  lib,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ahocorapy";
+  version = "1.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "abusix";
+    repo = "ahocorapy";
+    tag = version;
+    hash = "sha256-ynVkDnrZ12dpNPoKfUdw0/X06aORFkmXFMVH9u0Payo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    future
+  ];
+
+  pythonImportsCheck = [ "ahocorapy" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "tests/ahocorapy_test.py"
+  ];
+
+  meta = {
+    changelog = "https://github.com/abusix/ahocorapy/blob/${src.tag}/CHANGELOG";
+    description = "Pure python Aho-Corasick library";
+    homepage = "https://github.com/abusix/ahocorapy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 959365d03a30..cc05102e2f8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -131,6 +131,8 @@ self: super: with self; {
 
   aggdraw = callPackage ../development/python-modules/aggdraw { };
 
+  ahocorapy = callPackage ../development/python-modules/ahocorapy { };
+
   ahocorasick-rs = callPackage ../development/python-modules/ahocorasick-rs { };
 
   aigpy = callPackage ../development/python-modules/aigpy { };
