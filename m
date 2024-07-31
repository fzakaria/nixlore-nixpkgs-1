From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-docker: init at 3.1.1
Date: Wed, 31 Jul 2024 19:42:39 +0000
Message-ID: <331359.patch.357094c16fbf@nixpkgs.nixlore.dev>
In-Reply-To: <331359@nixpkgs.nixlore.dev>
References: <331359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331359/commits/357094c16fbfaa6373211bb09d1357d398ced757
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-docker/default.nix  | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-docker/default.nix

diff --git a/pkgs/development/python-modules/pytest-docker/default.nix b/pkgs/development/python-modules/pytest-docker/default.nix
new file mode 100644
index 000000000000..e9ca003e7971
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-docker/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  attrs,
+  docker-compose,
+  pytest,
+  pytestCheckHook,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-docker";
+  version = "3.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-I3FSSASnUqqnZsebnu6OY0U0r924JZfztXPafF1v+18=";
+  };
+
+  postPatch = ''
+    sed -i "/addopts =/d" setup.cfg
+  '';
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ pytest ];
+
+  dependencies = [ attrs ];
+
+  optional-dependencies = {
+    docker-compose-v1 = [ docker-compose ];
+  };
+
+  #Bypass the /homeless/shelter error
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests
+  ];
+
+  disabledTestPaths = [
+    # These tests require docker and docker compose to be available in path to create containers
+    "tests/test_fixtures.py"
+    "tests/test_integration.py"
+  ];
+  pythonImportsCheck = [ "pytest_docker" ];
+
+  meta = {
+    description = "Simple pytest fixtures for Docker and Docker Compose based tests";
+    homepage = "https://github.com/avast/pytest-docker";
+    changelog = "https://github.com/avast/pytest-docker/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ByteSudoer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58b2f56152b0..e16565542c32 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10353,6 +10353,8 @@ self: super: with self; {
 
   pysyncthru = callPackage ../development/python-modules/pysyncthru { };
 
+  pytest-docker = callPackage ../development/python-modules/pytest-docker { };
+
   pytest-mockito = callPackage ../development/python-modules/pytest-mockito { };
 
   pytest-pudb = callPackage ../development/python-modules/pytest-pudb { };
