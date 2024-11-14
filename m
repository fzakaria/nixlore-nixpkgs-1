From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python312Packages.amulet-core: init at 1.9.27
Date: Thu, 14 Nov 2024 23:58:05 +0000
Message-ID: <356035.patch.51915e62c3c6@nixpkgs.nixlore.dev>
In-Reply-To: <356035@nixpkgs.nixlore.dev>
References: <356035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356035/commits/51915e62c3c6316bd5e0858de6cb07d233df2059
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/amulet-core/default.nix    | 105 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/python-modules/amulet-core/default.nix

diff --git a/pkgs/development/python-modules/amulet-core/default.nix b/pkgs/development/python-modules/amulet-core/default.nix
new file mode 100644
index 000000000000..5f86bc1a1a0f
--- /dev/null
+++ b/pkgs/development/python-modules/amulet-core/default.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  setuptools,
+  wheel,
+  cython,
+  versioneer,
+  numpy,
+
+  # dependencies
+  amulet-nbt,
+  pymctranslate,
+  portalocker,
+  amulet-leveldb,
+  platformdirs,
+  lz4,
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
+  version = "1.9.27";
+in
+buildPythonPackage {
+  pname = "amulet-core";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Amulet-Team";
+    repo = "Amulet-Core";
+    tag = version;
+    hash = "sha256-cwk70qg97BIFPTpBnGG5WQElzvS5CYP5HIEIYd0w96I=";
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
+    cython
+    versioneer
+    numpy
+  ];
+
+  dependencies = [
+    numpy
+    amulet-nbt
+    pymctranslate
+    portalocker
+    amulet-leveldb
+    platformdirs
+    lz4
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
+  pythonRelaxDeps = [ "platformdirs" ];
+
+  pythonImportsCheck = [ "amulet" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    # Required for tests that want to write to the home directory
+    export HOME=$(mktemp -d)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python library for reading and writing the Minecraft save formats";
+    homepage = "https://github.com/Amulet-Team/Amulet-Core";
+    changelog = "https://github.com/Amulet-Team/Amulet-Core/releases/tag/${version}";
+    license = with lib.licenses; [ amulet ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 04e346d1534b..7a72aaae46b9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -586,6 +586,8 @@ self: super: with self; {
 
   amqtt = callPackage ../development/python-modules/amqtt { };
 
+  amulet-core = callPackage ../development/python-modules/amulet-core { };
+
   amulet-leveldb = callPackage ../development/python-modules/amulet-leveldb { };
 
   amulet-nbt = callPackage ../development/python-modules/amulet-nbt { };
