From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hatch-autorun: init at 1.1.0
Date: Thu, 08 May 2025 10:17:15 +0000
Message-ID: <405188.patch.e4f2d59409f8@nixpkgs.nixlore.dev>
In-Reply-To: <405188@nixpkgs.nixlore.dev>
References: <405188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405188/commits/e4f2d59409f8df55ec826b733c75e2caf6f2a9e8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hatch-autorun/default.nix  | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/hatch-autorun/default.nix

diff --git a/pkgs/development/python-modules/hatch-autorun/default.nix b/pkgs/development/python-modules/hatch-autorun/default.nix
new file mode 100644
index 000000000000..434853b00a2f
--- /dev/null
+++ b/pkgs/development/python-modules/hatch-autorun/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  pytestCheckHook,
+  build,
+}:
+
+buildPythonPackage rec {
+  pname = "hatch-autorun";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ofek";
+    repo = "hatch-autorun";
+    tag = "v${version}";
+    hash = "sha256-79k3KolvmjGf8ubCQMhtOH5+OeqQrmz2Q6r0ZG98424=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [
+    "hatch_autorun"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    build
+  ];
+
+  disabledTestPaths = [
+    # requires network via invoking pip
+    "tests/test_build.py"
+  ];
+
+  meta = {
+    description = "Hatch build hook plugin to inject code that will automatically run";
+    homepage = "https://github.com/ofek/hatch-autorun";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0eb34fc8f6f..892b5f26f0b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6186,6 +6186,8 @@ self: super: with self; {
 
   hatasmota = callPackage ../development/python-modules/hatasmota { };
 
+  hatch-autorun = callPackage ../development/python-modules/hatch-autorun { };
+
   hatch-babel = callPackage ../development/python-modules/hatch-babel { };
 
   hatch-fancy-pypi-readme = callPackage ../development/python-modules/hatch-fancy-pypi-readme { };
