From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python312Packages.pymctranslate: init at 1.2.29
Date: Thu, 14 Nov 2024 23:58:04 +0000
Message-ID: <356035.patch.e27ec2674819@nixpkgs.nixlore.dev>
In-Reply-To: <356035@nixpkgs.nixlore.dev>
References: <356035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356035/commits/e27ec2674819e668ce14b4660085f7e15d1ecf4b
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymctranslate/default.nix  | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymctranslate/default.nix

diff --git a/pkgs/development/python-modules/pymctranslate/default.nix b/pkgs/development/python-modules/pymctranslate/default.nix
new file mode 100644
index 000000000000..e9bbfa8afd6c
--- /dev/null
+++ b/pkgs/development/python-modules/pymctranslate/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  setuptools,
+  wheel,
+  versioneer,
+
+  # dependencies
+  numpy,
+  amulet-nbt,
+  black,
+  pre-commit,
+  sphinx,
+  sphinx-autodoc-typehints,
+  sphinx-rtd-theme,
+
+  pytestCheckHook,
+  nix-update-script,
+}:
+let
+  version = "1.2.30";
+in
+buildPythonPackage {
+  pname = "pymctranslate";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gentlegiantJGC";
+    repo = "PyMCTranslate";
+    tag = version;
+    hash = "sha256-ezLByCYaj9OwXXrvpGduQW/E+UhWexK0mFZEnxoy0ZI=";
+  };
+
+  disabled = pythonOlder "3.9";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'versioneer-518' 'versioneer'
+
+    substituteInPlace setup.py \
+      --replace-fail "versioneer.get_version()" "'${version}'"
+  '';
+
+  build-system = [
+    setuptools
+    wheel
+    versioneer
+  ];
+
+  dependencies = [
+    numpy
+    amulet-nbt
+  ];
+
+  optional-dependencies = {
+    dev = [
+      black
+      pre-commit
+    ];
+    docs = [
+      sphinx
+      sphinx-autodoc-typehints
+      sphinx-rtd-theme
+    ];
+  };
+
+  pythonImportsCheck = [ "PyMCTranslate" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # ¯\_(ツ)_/¯ This uses a nonexistent method for no reason - someone probably just forgot
+  disabledTestPaths = [ "tests/basic_test.py" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minecraft data translation system";
+    homepage = "https://github.com/gentlegiantJGC/PyMCTranslate";
+    changelog = "https://github.com/gentlegiantJGC/PyMCTranslate/releases/tag/${version}";
+    license = with lib.licenses; [ amulet ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 772be0baf9a5..04e346d1534b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11958,6 +11958,8 @@ self: super: with self; {
 
   pymc = callPackage ../development/python-modules/pymc { };
 
+  pymctranslate = callPackage ../development/python-modules/pymctranslate { };
+
   pymdstat = callPackage ../development/python-modules/pymdstat { };
 
   pymdown-extensions = callPackage ../development/python-modules/pymdown-extensions { };
