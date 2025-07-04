From: "Tibso" <thibaut.dls28@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.amulet-nbt: init at 2.1.5
Date: Fri, 04 Jul 2025 15:55:45 +0000
Message-ID: <422452.patch.2fa55d395492@nixpkgs.nixlore.dev>
In-Reply-To: <422452@nixpkgs.nixlore.dev>
References: <422452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422452/commits/2fa55d395492ae1f6d887d483883f36e177ae706
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <hi@pluie.me>
Co-authored-by: langsjo <104687438+langsjo@users.noreply.github.com>
---
 .../python-modules/amulet-nbt/default.nix     | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/amulet-nbt/default.nix

diff --git a/pkgs/development/python-modules/amulet-nbt/default.nix b/pkgs/development/python-modules/amulet-nbt/default.nix
new file mode 100644
index 000000000000..3596dd0d83fe
--- /dev/null
+++ b/pkgs/development/python-modules/amulet-nbt/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pytestCheckHook,
+  nix-update-script,
+
+  # build-system
+  setuptools,
+  cython,
+  numpy_1,
+  versioneer,
+
+  # dependencies
+  mutf8,
+  black,
+  pre-commit,
+  sphinx,
+  sphinx-autodoc-typehints,
+  sphinx-rtd-theme,
+}:
+let
+  version = "2.1.5";
+in
+buildPythonPackage {
+  pname = "amulet-nbt";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Amulet-Team";
+    repo = "Amulet-NBT";
+    tag = version;
+    hash = "sha256-bpGaNEk5i5bqAgFbRGQYsFmMIntHx3sV0iPZD/HXqGQ=";
+  };
+
+  build-system = [
+    setuptools
+    cython
+    versioneer
+    numpy_1
+  ];
+
+  dependencies = [ mutf8 ];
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
+  pythonImportsCheck = [ "amulet_nbt" ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # Directory conflicting with tests
+  preCheck = ''
+    rm -r amulet_nbt
+  '';
+
+  # Looks like a forgotten unimplemented test
+  disabledTests = [ "BaseTypeTest" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python library for reading and writing binary NBT and stringified NBT";
+    homepage = "https://github.com/Amulet-Team/Amulet-NBT";
+    changelog = "https://github.com/Amulet-Team/Amulet-NBT/releases/tag/${version}";
+    license = with lib.licenses; [ amulet ];
+    maintainers = with lib.maintainers; [ tibso ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b149871f311..77e272fdefb3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -657,6 +657,8 @@ self: super: with self; {
 
   amshan = callPackage ../development/python-modules/amshan { };
 
+  amulet-nbt = callPackage ../development/python-modules/amulet-nbt { };
+
   anchor-kr = callPackage ../development/python-modules/anchor-kr { };
 
   ancp-bids = callPackage ../development/python-modules/ancp-bids { };
