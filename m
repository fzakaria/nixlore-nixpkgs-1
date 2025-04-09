From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.colcon-cargo: init at 0.1.3
Date: Wed, 09 Apr 2025 07:31:17 +0000
Message-ID: <397298.patch.89834ea370e4@nixpkgs.nixlore.dev>
In-Reply-To: <397298@nixpkgs.nixlore.dev>
References: <397298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397298/commits/89834ea370e42011446959d62510894241255f73
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colcon-cargo/default.nix   | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-cargo/default.nix

diff --git a/pkgs/development/python-modules/colcon-cargo/default.nix b/pkgs/development/python-modules/colcon-cargo/default.nix
new file mode 100644
index 000000000000..81cd80d2fc1d
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-cargo/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  colcon,
+  cargo,
+  fetchFromGitHub,
+  scspell,
+  setuptools,
+  pythonOlder,
+  pytestCheckHook,
+  rustfmt,
+  toml,
+  writableTmpDirAsHomeHook,
+}:
+buildPythonPackage rec {
+  pname = "colcon-cargo";
+  version = "0.1.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-cargo";
+    tag = version;
+    hash = "sha256-Do8i/Z1nn8wsj0xzCQdSaaXoDf9N34SiMb/GIe4YOs4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
+    toml
+  ];
+
+  nativeCheckInputs = [
+    cargo
+    pytestCheckHook
+    scspell
+    rustfmt
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTestPaths = [
+    # Skip the linter tests
+    "test/test_flake8.py"
+  ];
+
+  pythonImportsCheck = [
+    "colcon_cargo"
+  ];
+
+  meta = {
+    description = "An extension for colcon-core to support Rust packages built with Cargo";
+    homepage = "https://github.com/colcon/colcon-cargo";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 144581c5e046..e83fd711a233 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2683,6 +2683,8 @@ self: super: with self; {
 
   colcon-argcomplete = callPackage ../development/python-modules/colcon-argcomplete { };
 
+  colcon-cargo = callPackage ../development/python-modules/colcon-cargo { };
+
   colcon-defaults = callPackage ../development/python-modules/colcon-defaults { };
 
   colcon-notification = callPackage ../development/python-modules/colcon-notification { };
