From: "Tibso" <thibaut.dls28@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.amulet-nbt: init at 2.1.5
Date: Fri, 09 May 2025 11:43:05 +0000
Message-ID: <405548.patch.610cbd278939@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548/commits/610cbd278939f0ed072ceab73d93d58ed2fe1e9c
X-GitHub-Login: Tibso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <hi@pluie.me>
Co-authored-by: langsjo <104687438+langsjo@users.noreply.github.com>
---
 .../python-modules/amulet-nbt/default.nix     | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/amulet-nbt/default.nix

diff --git a/pkgs/development/python-modules/amulet-nbt/default.nix b/pkgs/development/python-modules/amulet-nbt/default.nix
new file mode 100644
index 000000000000..1f935bfc154e
--- /dev/null
+++ b/pkgs/development/python-modules/amulet-nbt/default.nix
@@ -0,0 +1,79 @@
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
+    hash = "sha256-sxA/kijsDoql5jWuY7rzVjAmeVNFP0YNGCeb8wkztwY=";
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
+    # polyform license: https://github.com/Amulet-Team/Amulet-NBT/blob/5.0/LICENSE
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ tibso ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e8eabcad039..8c2106d594b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -634,6 +634,8 @@ self: super: with self; {
 
   amshan = callPackage ../development/python-modules/amshan { };
 
+  amulet-nbt = callPackage ../development/python-modules/amulet-nbt { };
+
   anchor-kr = callPackage ../development/python-modules/anchor-kr { };
 
   ancp-bids = callPackage ../development/python-modules/ancp-bids { };
