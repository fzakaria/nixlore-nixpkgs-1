From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pycrdt-store: init at 0.1.1
Date: Wed, 11 Jun 2025 07:57:49 +0000
Message-ID: <415782.patch.e28f7c44ca9a@nixpkgs.nixlore.dev>
In-Reply-To: <415782@nixpkgs.nixlore.dev>
References: <415782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415782/commits/e28f7c44ca9aa2dfe80d5f925ecea06e98cec4d8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycrdt-store/default.nix   | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycrdt-store/default.nix

diff --git a/pkgs/development/python-modules/pycrdt-store/default.nix b/pkgs/development/python-modules/pycrdt-store/default.nix
new file mode 100644
index 000000000000..2efa3879d91a
--- /dev/null
+++ b/pkgs/development/python-modules/pycrdt-store/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  anyio,
+  pycrdt,
+  sqlite-anyio,
+
+  # tests
+  pytestCheckHook,
+
+  # postInstall
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "pycrdt-store";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "y-crdt";
+    repo = "pycrdt-store";
+    tag = version;
+    hash = "sha256-BaU6UKgS9hyqPKt0tTZW46XJtZi+a2ACg5bi0VDiT40=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    anyio
+    pycrdt
+    sqlite-anyio
+  ];
+
+  # pycrdt-store installs to $out/${python.sitePackages}/pycrdt/store, but `pycrdt`' files are not present.
+  # Hence, neither pythonImportsCheck nor pytestCheckPhase work in this derivation.
+  doCheck = false;
+
+  meta = {
+    description = "Persistent storage for pycrdt";
+    homepage = "https://github.com/y-crdt/pycrdt-store";
+    changelog = "https://github.com/y-crdt/pycrdt-store/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1dd003ebee66..9f1f1cb8ba41 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12788,6 +12788,8 @@ self: super: with self; {
 
   pycrdt = callPackage ../development/python-modules/pycrdt { };
 
+  pycrdt-store = callPackage ../development/python-modules/pycrdt-store { };
+
   pycrdt-websocket = callPackage ../development/python-modules/pycrdt-websocket { };
 
   pycritty = callPackage ../development/python-modules/pycritty { };
