From: "Spencer Pogorzelski" <34356756+spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.binsync: init at 5.2.0
Date: Sat, 30 Nov 2024 05:46:04 +0000
Message-ID: <360310.patch.e03f11cf932b@nixpkgs.nixlore.dev>
In-Reply-To: <360310@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310/commits/e03f11cf932bdab7563b4892eaf2bfd6f13a78e9
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/binsync/default.nix        | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/binsync/default.nix

diff --git a/pkgs/development/python-modules/binsync/default.nix b/pkgs/development/python-modules/binsync/default.nix
new file mode 100644
index 000000000000..ad2a5795e386
--- /dev/null
+++ b/pkgs/development/python-modules/binsync/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  filelock,
+  gitpython,
+  libbs,
+  prompt-toolkit,
+  pycparser,
+  pytestCheckHook,
+  sortedcontainers,
+  toml,
+  tqdm,
+  pyside6,
+  flake8,
+  pytest,
+  pytest-qt,
+}:
+
+buildPythonPackage rec {
+  pname = "binsync";
+  version = "5.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "binsync";
+    repo = "binsync";
+    tag = "v${version}";
+    hash = "sha256-kwwFwCy02nidSQamexyqq3fByjQCJMIrW9jPPTdqL6c=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    filelock
+    gitpython
+    libbs
+    prompt-toolkit
+    pycparser
+    sortedcontainers
+    toml
+    tqdm
+  ];
+
+  optional-dependencies = {
+    ghidra = [ pyside6 ];
+  };
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-qt
+    pyside6
+  ];
+
+  disabledTestPaths = [
+    "tests/test_angr_gui.py" # tries to import angrmanagement
+  ];
+
+  pythonImportsCheck = [ "binsync" ];
+
+  meta = {
+    description = "A reversing plugin for cross-decompiler collaboration, built on git";
+    homepage = "https://github.com/binsync/binsync";
+    changelog = "https://github.com/binsync/binsync/releases/tag/v${version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ scoder12 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index badafbee14a7..4dca75e8ed40 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1711,6 +1711,8 @@ self: super: with self; {
 
   binho-host-adapter = callPackage ../development/python-modules/binho-host-adapter { };
 
+  binsync = callPackage ../development/python-modules/binsync { };
+
   biom-format = callPackage ../development/python-modules/biom-format { };
 
   biopandas = callPackage ../development/python-modules/biopandas { };
