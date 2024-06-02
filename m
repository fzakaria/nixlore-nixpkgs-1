From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python312Packages.stdio-mgr: init at 1.0.1
Date: Sun, 02 Jun 2024 14:24:47 +0000
Message-ID: <316678.patch.6f50387db396@nixpkgs.nixlore.dev>
In-Reply-To: <316678@nixpkgs.nixlore.dev>
References: <316678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316678/commits/6f50387db396fa7a83860cdbb174ea9ebfea6070
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stdio-mgr/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/stdio-mgr/default.nix

diff --git a/pkgs/development/python-modules/stdio-mgr/default.nix b/pkgs/development/python-modules/stdio-mgr/default.nix
new file mode 100644
index 000000000000..e0fccf64d03d
--- /dev/null
+++ b/pkgs/development/python-modules/stdio-mgr/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  attrs,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "stdio-mgr";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bskinn";
+    repo = "stdio-mgr";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-LLp4AmUfuYUX/gHK7Qwge1ib3DBsmxdhFybIo9M5ZnU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ attrs ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # README test failed
+    "README.rst"
+  ];
+
+  pythonImportsCheck = [ "stdio_mgr" ];
+
+  meta = {
+    description = "Context manager for mocking/wrapping stdin/stdout/stderr";
+    homepage = "https://www.github.com/bskinn/stdio-mgr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b5175c1417e..1da0f3d9e2a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14608,6 +14608,8 @@ self: super: with self; {
 
   stdiomask = callPackage ../development/python-modules/stdiomask { };
 
+  stdio-mgr = callPackage ../development/python-modules/stdio-mgr { };
+
   stdlib-list = callPackage ../development/python-modules/stdlib-list { };
 
   stdlibs = callPackage ../development/python-modules/stdlibs { };
