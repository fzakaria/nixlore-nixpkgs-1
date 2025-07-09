From: "Willy Hille" <willy.hille@intenta.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cibuildwheel: init at 4.2.0
Date: Wed, 09 Jul 2025 15:42:36 +0000
Message-ID: <423815.patch.2213331b635a@nixpkgs.nixlore.dev>
In-Reply-To: <423815@nixpkgs.nixlore.dev>
References: <423815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423815/commits/2213331b635aa2782d1945b34ab0587dba7023ac
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cibuildwheel/package.nix | 67 ++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ci/cibuildwheel/package.nix

diff --git a/pkgs/by-name/ci/cibuildwheel/package.nix b/pkgs/by-name/ci/cibuildwheel/package.nix
new file mode 100644
index 000000000000..73a4aa19306d
--- /dev/null
+++ b/pkgs/by-name/ci/cibuildwheel/package.nix
@@ -0,0 +1,67 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "cibuildwheel";
+  version = "4.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pypa";
+    repo = "cibuildwheel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mGIAdLyt9iO7NQqns3O7yysS9Kv5+WnQoKKyi1NF2Ek=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    bashlex
+    bracex
+    build
+    certifi
+    dependency-groups
+    filelock
+    humanize
+    packaging
+    platformdirs
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    xdoctest
+  ];
+  checkInputs = with python3Packages; [
+    build
+    filelock
+    jinja2
+    pytest-timeout
+    pytest-xdist
+    pytest-rerunfailures
+    setuptools
+    tomli-w
+    validate-pyproject
+  ];
+  # tests write to ~/.cache and TMPDIR is neatly cleaned up afterwards
+  preCheck = "export HOME=$TMPDIR";
+  # there's also a `tests` folder with integration tests
+  # but we can't / don't want to run these from the build sandbox
+  enabledTestPaths = [ "unit_test" ];
+  disabledTestPaths = [ "unit_test/download_test.py" ];
+  pythonImportsCheck = [ "cibuildwheel" ];
+
+  meta = {
+    description = "Build Python wheels for all the platforms with minimal configuration";
+    homepage = "https://github.com/pypa/cibuildwheel";
+    changelog = "https://github.com/pypa/cibuildwheel/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
+      jemand771
+    ];
+    mainProgram = "cibuildwheel";
+  };
+})
