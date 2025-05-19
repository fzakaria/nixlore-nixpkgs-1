From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hatch-autorun: init at 1.1.0
Date: Mon, 19 May 2025 22:57:56 +0000
Message-ID: <408889.patch.f6ea3240121e@nixpkgs.nixlore.dev>
In-Reply-To: <408889@nixpkgs.nixlore.dev>
References: <408889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408889/commits/f6ea3240121ea9bc4fa1beaa2b95f96d6328eba9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4f2d59409f8df55ec826b733c75e2caf6f2a9e8)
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
index 5c2f9ce3350c..85605c129639 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6224,6 +6224,8 @@ self: super: with self; {
 
   hatasmota = callPackage ../development/python-modules/hatasmota { };
 
+  hatch-autorun = callPackage ../development/python-modules/hatch-autorun { };
+
   hatch-babel = callPackage ../development/python-modules/hatch-babel { };
 
   hatch-fancy-pypi-readme = callPackage ../development/python-modules/hatch-fancy-pypi-readme { };
