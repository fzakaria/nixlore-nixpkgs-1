From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-regtest: init at 2.3.2
Date: Tue, 17 Dec 2024 20:31:24 +0000
Message-ID: <365985.patch.3ec0c69f8b43@nixpkgs.nixlore.dev>
In-Reply-To: <365985@nixpkgs.nixlore.dev>
References: <365985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365985/commits/3ec0c69f8b438bdc1279cc3775bdb232778e2d6d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-regtest/default.nix | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-regtest/default.nix

diff --git a/pkgs/development/python-modules/pytest-regtest/default.nix b/pkgs/development/python-modules/pytest-regtest/default.nix
new file mode 100644
index 000000000000..c924e1281850
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-regtest/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  hatchling,
+  numpy,
+  pandas,
+  polars,
+  pytest,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-regtest";
+  version = "2.3.2";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "uweschmitt";
+    repo = "pytest-regtest";
+    rev = version;
+    hash = "sha256-admWKQCds858Z6rL0iJTB8tWVEev7NfkLTgIis6KZi4=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    pytest
+  ];
+
+  nativeBuildInputs = [
+    pytestCheckHook
+  ];
+
+  checkInputs = [
+    numpy
+    pandas
+    polars
+  ];
+
+  pythonImportsCheck = [
+    "pytest_regtest"
+  ];
+
+  meta = {
+    description = "pytest plugin to implement regression testing";
+    homepage = "https://gitlab.com/uweschmitt/pytest-regtest";
+    changelog = "https://gitlab.com/uweschmitt/pytest-regtest/-/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7066958e5e22..00335cc77276 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10638,6 +10638,8 @@ self: super: with self; {
 
   pytest-pudb = callPackage ../development/python-modules/pytest-pudb { };
 
+  pytest-regtest = callPackage ../development/python-modules/pytest-regtest { };
+
   pytest-ruff = callPackage ../development/python-modules/pytest-ruff { };
 
   pytlv = callPackage ../development/python-modules/pytlv { };
