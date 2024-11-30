From: "Spencer Pogorzelski" <34356756+spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.pyqodeng: init at 0.0.11
Date: Sat, 30 Nov 2024 05:46:05 +0000
Message-ID: <360310.patch.8777f326ed95@nixpkgs.nixlore.dev>
In-Reply-To: <360310@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310/commits/8777f326ed95ac7caddb1e14d189c3431b99ea77
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqodeng-angr/default.nix  | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqodeng-angr/default.nix

diff --git a/pkgs/development/python-modules/pyqodeng-angr/default.nix b/pkgs/development/python-modules/pyqodeng-angr/default.nix
new file mode 100644
index 000000000000..d0a57da32491
--- /dev/null
+++ b/pkgs/development/python-modules/pyqodeng-angr/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  future,
+  pygments,
+  pyside6,
+  pytestCheckHook,
+  pytest-xdist,
+  qtpy,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "pyqodeng-angr";
+  version = "0.0.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = "pyqodeng";
+    tag = "v${version}";
+    hash = "sha256-QA/h5CHGrv3HYIrRaJ1Eq+iXXmQ6dYbq2zixeO9rS1c=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-quiet 'PySide6-Essentials' 'PySide6'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pygments
+    future
+    qtpy
+    pyside6
+  ];
+
+  # Tests appear to be broken with pyside6
+  doCheck = false;
+
+  nativeCheckInputs = [
+    pytest-xdist
+    pytestCheckHook
+    pyside6
+  ];
+
+  pythonImportsCheck = [ "pyqodeng" ];
+
+  meta = {
+    description = "Angr's fork of pyQode.core, used as part of angr management";
+    homepage = "https://github.com/angr/pyqodeng";
+    changelog = "https://github.com/angr/pyqodeng/blob/${src.rev}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ scoder12 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4dca75e8ed40..1a07145a6a4f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12789,6 +12789,8 @@ self: super: with self; {
 
   pyqldb = callPackage ../development/python-modules/pyqldb { };
 
+  pyqodeng-angr = callPackage ../development/python-modules/pyqodeng-angr { };
+
   pyqrcode = callPackage ../development/python-modules/pyqrcode { };
 
   pyqt-builder = callPackage ../development/python-modules/pyqt-builder { };
