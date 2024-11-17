From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtile-bonsai: init at 0.4.0
Date: Sun, 17 Nov 2024 11:46:16 +0000
Message-ID: <356697.patch.e6f71e036f49@nixpkgs.nixlore.dev>
In-Reply-To: <356697@nixpkgs.nixlore.dev>
References: <356697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356697/commits/e6f71e036f493e54ad664a2877fce4c04343fa6c
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtile-bonsai/default.nix   | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/qtile-bonsai/default.nix

diff --git a/pkgs/development/python-modules/qtile-bonsai/default.nix b/pkgs/development/python-modules/qtile-bonsai/default.nix
new file mode 100644
index 000000000000..913f8fe8fe23
--- /dev/null
+++ b/pkgs/development/python-modules/qtile-bonsai/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  cairocffi,
+  cffi,
+  strenum,
+  psutil,
+  xcffib,
+  pdm-backend,
+  pytestCheckHook,
+  pyside6,
+  pyvirtualdisplay,
+  qtile,
+  extraPackages ? [ ],
+}:
+
+buildPythonPackage rec {
+  pname = "qtile-bonsai";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aravinda0";
+    repo = "qtile-bonsai";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-IWy/YEVdZc+UgIKl75ZpOkOIvpS5hCX0ihQenUOuJHo=";
+  };
+
+  build-system = [
+    setuptools
+    pdm-backend
+  ];
+
+  dependencies = extraPackages ++ [
+    strenum
+    psutil
+    pyside6
+    pyvirtualdisplay
+    setuptools
+    setuptools-scm
+    (cairocffi.override { withXcffib = true; })
+    cffi
+    xcffib
+    qtile
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    qtile
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  disabledTestPaths = [
+    # Needs a running DBUS
+    "tests/integration/test_layout.py"
+    "tests/integration/test_widget.py"
+  ];
+
+  pythonImportCheck = [ "qtile-bonsai" ];
+
+  meta = with lib; {
+    description = "A flexible custom layout for the qtile window manager that supports arbitrarily nestable tabs and splits.";
+    homepage = "https://github.com/aravinda0/qtile-bonsai";
+    changelog = "https://github.com/aravinda0/qtile-bonsai/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ gurjaka ];
+  };
+}
