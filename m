From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.pyobjus: init at 1.2.3
Date: Fri, 31 Jan 2025 23:42:11 +0000
Message-ID: <378373.patch.74138493e8d7@nixpkgs.nixlore.dev>
In-Reply-To: <378373@nixpkgs.nixlore.dev>
References: <378373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378373/commits/74138493e8d7f3336bf06f0dd47fba760fe87ff5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyobjus/default.nix        | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjus/default.nix

diff --git a/pkgs/development/python-modules/pyobjus/default.nix b/pkgs/development/python-modules/pyobjus/default.nix
new file mode 100644
index 000000000000..c411554bd30a
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjus/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cython,
+  setuptools,
+
+  # buildInputs
+  libffi,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyobjus";
+  version = "1.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kivy";
+    repo = "pyobjus";
+    tag = "v${version}";
+    hash = "sha256-8abbxskM3uNNLVKP4Hp6xA9Z45pNNJQKShu+4lj1+4A=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  buildInputs = [
+    libffi
+  ];
+
+  pythonImportsCheck = [ "pyobjus" ];
+
+  preCheck = ''
+    rm -rf pyobjus
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Access Objective-C classes from Python";
+    homepage = "https://github.com/kivy/pyobjus";
+    changelog = "https://github.com/kivy/pyobjus/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b1b2cacb7a9..f519a5eaeda1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10706,6 +10706,8 @@ self: super: with self; {
 
   pynx584 = callPackage ../development/python-modules/pynx584 { };
 
+  pyobjus = callPackage ../development/python-modules/pyobjus { };
+
   pyogrio = callPackage ../development/python-modules/pyogrio { };
 
   pyorthanc = callPackage ../development/python-modules/pyorthanc { };
