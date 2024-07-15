From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] python312Packages.pytest-mpi: init at 0.6
Date: Mon, 15 Jul 2024 18:08:24 +0000
Message-ID: <327444.patch.332c4cc64d15@nixpkgs.nixlore.dev>
In-Reply-To: <327444@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444/commits/332c4cc64d1515302f7207f07ed08121168bd9c6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-mpi/default.nix     | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-mpi/default.nix

diff --git a/pkgs/development/python-modules/pytest-mpi/default.nix b/pkgs/development/python-modules/pytest-mpi/default.nix
new file mode 100644
index 000000000000..7c375aa1087d
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-mpi/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, sybil
+, pytest
+, pytestCheckHook
+, mpi
+, mpi4py
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-mpi";
+  version = "0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aragilar";
+    repo = "pytest-mpi";
+    rev = "v${version}";
+    hash = "sha256-m3HTGLoPnYeg0oeIA1nzTzch7FtkuXTYpox4rRgo5MU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+  buildInputs = [
+    # Don't propagate it to let a different pytest version be used if needed
+    pytest
+  ];
+  dependencies = [
+    sybil
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    mpi
+    mpi4py
+  ];
+  # Tests cause the Python interpreter to crash from some reason, a hard issue
+  # to debug. (TODO: discuss this with upstream)
+  doCheck = false;
+  pytestFlagsArray = [
+    # https://github.com/aragilar/pytest-mpi/issues/4#issuecomment-634614337
+    "-p" "pytester"
+  ];
+
+  pythonImportsCheck = [ "pytest_mpi" ];
+
+  meta = {
+    description = "Pytest plugin for working with MPI";
+    homepage = "https://github.com/aragilar/pytest-mpi";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbc820b34823..dbfca51c593a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12379,6 +12379,8 @@ self: super: with self; {
 
   pytest-mockservers = callPackage ../development/python-modules/pytest-mockservers { };
 
+  pytest-mpi = callPackage ../development/python-modules/pytest-mpi { };
+
   pytest-mpl = callPackage ../development/python-modules/pytest-mpl { };
 
   pytest-mypy = callPackage ../development/python-modules/pytest-mypy { };
