From: "clement" <clement.jvdm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.pytest-lsp: init at 0.4.3
Date: Tue, 26 Nov 2024 22:24:08 +0000
Message-ID: <359437.patch.ee611d1c8704@nixpkgs.nixlore.dev>
In-Reply-To: <359437@nixpkgs.nixlore.dev>
References: <359437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359437/commits/ee611d1c87045b66933d610896a68097f0ab9c13
X-GitHub-Login: clemjvdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-lsp/default.nix     | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-lsp/default.nix

diff --git a/pkgs/development/python-modules/pytest-lsp/default.nix b/pkgs/development/python-modules/pytest-lsp/default.nix
new file mode 100644
index 000000000000..4fa32e477d79
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-lsp/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  hatchling,
+  pygls,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-lsp";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "pytest_lsp";
+    hash = "sha256-ND9r2i+qMg7V/Ld8lCDScDzlZdHRRP6CfjGYp9wpkRw=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    pygls
+    pytest-asyncio
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pytest_lsp" ];
+
+  meta = {
+    homepage = "https://github.com/swyddfa/lsp-devtools";
+    changelog = "https://github.com/swyddfa/lsp-devtools/blob/develop/lib/pytest-lsp/CHANGES.md";
+    description = "Pytest plugin for writing end-to-end tests for language servers";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      clemjvdm
+      fliegendewurst
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7a1259039077..5dfba3db4565 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10552,6 +10552,8 @@ self: super: with self; {
 
   pytask = callPackage ../development/python-modules/pytask { };
 
+  pytest-lsp = callPackage ../development/python-modules/pytest-lsp { };
+
   pytest-mockito = callPackage ../development/python-modules/pytest-mockito { };
 
   pytest-pudb = callPackage ../development/python-modules/pytest-pudb { };
