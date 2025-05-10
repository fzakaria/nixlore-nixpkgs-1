From: =?utf-8?q?Christopher_Wr=C3=B3bel?= <wrobel1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pickledb: init at 1.3.2
Date: Sat, 10 May 2025 15:36:24 +0000
Message-ID: <405922.patch.7e7e8b034d89@nixpkgs.nixlore.dev>
In-Reply-To: <405922@nixpkgs.nixlore.dev>
References: <405922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405922/commits/7e7e8b034d892bba40ee3d4ea588e3f6d290b5a4
X-GitHub-Login: Katzenbiber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pickledb/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/pickledb/default.nix

diff --git a/pkgs/development/python-modules/pickledb/default.nix b/pkgs/development/python-modules/pickledb/default.nix
new file mode 100644
index 000000000000..1d01ae7396f2
--- /dev/null
+++ b/pkgs/development/python-modules/pickledb/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  orjson,
+  aiofiles,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pickledb";
+  version = "1.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "patx";
+    repo = "pickledb";
+    rev = "v${version}";
+    hash = "sha256-19jPKEJ02rRHUYlKs9M0CorDnOMPw2+BpeVQL4Ysj0U=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    orjson
+    aiofiles
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    "tests.py"
+  ];
+
+  disabledTests = [
+    "invalid_file_loading"
+  ];
+
+  pythonImportsCheck = [
+    "pickledb"
+  ];
+
+  meta = {
+    description = "PickleDB is an in memory key-value store using Python's orjson module for persistence";
+    homepage = "https://github.com/patx/pickledb";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ katzenbiber ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index defb5f0b2679..cdff50b2f160 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11089,6 +11089,8 @@ self: super: with self; {
 
   pick = callPackage ../development/python-modules/pick { };
 
+  pickledb = callPackage ../development/python-modules/pickledb { };
+
   pickleshare = callPackage ../development/python-modules/pickleshare { };
 
   pickpack = callPackage ../development/python-modules/pickpack { };
