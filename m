From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.spsdk-pyocd: init at 0.3.1
Date: Mon, 28 Apr 2025 11:40:57 +0000
Message-ID: <402515.patch.4e1898a28eb0@nixpkgs.nixlore.dev>
In-Reply-To: <402515@nixpkgs.nixlore.dev>
References: <402515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402515/commits/4e1898a28eb04a45f6d0f9d7aae7dce1cc3b4f8d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spsdk-pyocd/default.nix    | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/spsdk-pyocd/default.nix

diff --git a/pkgs/development/python-modules/spsdk-pyocd/default.nix b/pkgs/development/python-modules/spsdk-pyocd/default.nix
new file mode 100644
index 000000000000..87aa71450d14
--- /dev/null
+++ b/pkgs/development/python-modules/spsdk-pyocd/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  pyocd,
+  pyocd-pemicro,
+  spsdk,
+
+  # tests
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+
+  # passthru
+  spsdk-pyocd,
+}:
+
+buildPythonPackage rec {
+  pname = "spsdk-pyocd";
+  version = "0.3.1";
+  pyproject = true;
+
+  # Latest tag missing on GitHub
+  src = fetchPypi {
+    pname = "spsdk_pyocd";
+    inherit version;
+    hash = "sha256-yVQtX2T1l0TmFwaZDSFCXMuoFxTalfOr3b4CCTeteKI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pyocd
+  ];
+
+  optional-dependencies = {
+    pemicro = [
+      pyocd-pemicro
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    spsdk
+    writableTmpDirAsHomeHook
+  ];
+
+  # Cyclic dependency with spsdk
+  doCheck = false;
+
+  passthru.tests = {
+    pytest = spsdk-pyocd.overridePythonAttrs {
+      pythonImportsCheck = [ "spsdk_pyocd" ];
+
+      doCheck = true;
+    };
+  };
+
+  meta = {
+    description = "Debugger probe plugin for SPSDK";
+    homepage = "https://pypi.org/project/spsdk-pyocd";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 409ddc395268..df5d8ba98ef1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16437,6 +16437,8 @@ self: super: with self; {
 
   spsdk-mcu-link = callPackage ../development/python-modules/spsdk-mcu-link { };
 
+  spsdk-pyocd = callPackage ../development/python-modules/spsdk-pyocd { };
+
   spur = callPackage ../development/python-modules/spur { };
 
   spyder = callPackage ../development/python-modules/spyder { };
