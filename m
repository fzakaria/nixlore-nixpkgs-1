From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.intervals: init at 0.9.2
Date: Tue, 01 Jul 2025 21:56:31 +0000
Message-ID: <421622.patch.d8fd2cb10f38@nixpkgs.nixlore.dev>
In-Reply-To: <421622@nixpkgs.nixlore.dev>
References: <421622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421622/commits/d8fd2cb10f38e14f03fa7b41e37892e7c1cf88dc
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/intervals/default.nix      | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/intervals/default.nix

diff --git a/pkgs/development/python-modules/intervals/default.nix b/pkgs/development/python-modules/intervals/default.nix
new file mode 100644
index 000000000000..ad881658be99
--- /dev/null
+++ b/pkgs/development/python-modules/intervals/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  infinity,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "intervals";
+  version = "0.9.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kvesteri";
+    repo = "intervals";
+    tag = version;
+    hash = "sha256-5SwbGF7RU+2wgGnqhhFCdV89tsEIum4w7RwPU7+3MRQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ infinity ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "intervals" ];
+
+  meta = {
+    description = "Tools for handling intervals (ranges of comparable objects)";
+    homepage = "https://github.com/kvesteri/intervals";
+    changelog = "https://github.com/kvesteri/intervals/blob/${version}/CHANGES.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d3262b216a4..17176671100e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6966,6 +6966,8 @@ self: super: with self; {
 
   interruptingcow = callPackage ../development/python-modules/interruptingcow { };
 
+  intervals = callPackage ../development/python-modules/intervals { };
+
   intervaltree = callPackage ../development/python-modules/intervaltree { };
 
   into-dbus-python = callPackage ../development/python-modules/into-dbus-python { };
