From: "Tibso" <thibaut.dls28@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.amulet-leveldb: init at 1.0.2
Date: Fri, 04 Jul 2025 15:55:46 +0000
Message-ID: <422452.patch.a92625982f95@nixpkgs.nixlore.dev>
In-Reply-To: <422452@nixpkgs.nixlore.dev>
References: <422452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422452/commits/a92625982f950d0c285498dbaf605393276100ac
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <hi@pluie.me>
---
 .../python-modules/amulet-leveldb/default.nix | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/amulet-leveldb/default.nix

diff --git a/pkgs/development/python-modules/amulet-leveldb/default.nix b/pkgs/development/python-modules/amulet-leveldb/default.nix
new file mode 100644
index 000000000000..edc6696ab849
--- /dev/null
+++ b/pkgs/development/python-modules/amulet-leveldb/default.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+  pytestCheckHook,
+  nix-update-script,
+  zlib,
+
+  # build-system
+  setuptools,
+  wheel,
+  cython,
+  versioneer,
+
+  # dependencies
+  black,
+  pre-commit,
+  sphinx,
+  sphinx-autodoc-typehints,
+  sphinx-rtd-theme,
+}:
+let
+  version = "1.0.2";
+in
+buildPythonPackage {
+  pname = "amulet-leveldb";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Amulet-Team";
+    repo = "Amulet-LevelDB";
+    tag = version;
+    hash = "sha256-7VJb5TEa3GcwNEZYrnwP3yMWdpxkHeFcydCCeHiB3+w=";
+    fetchSubmodules = true;
+
+    postFetch = ''
+      # De-vendor zlib
+      rm -r $out/zlib
+    '';
+  };
+
+  disabled = pythonOlder "3.8";
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "versioneer.get_version()" "'${version}'"
+  '';
+
+  build-system = [
+    setuptools
+    wheel
+    cython
+    versioneer
+  ];
+
+  buildInputs = [ zlib ];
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
+  pythonImportsCheck = [ "leveldb" ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cython wrapper for Mojang's custom LevelDB";
+    homepage = "https://github.com/Amulet-Team/Amulet-LevelDB";
+    changelog = "https://github.com/Amulet-Team/Amulet-LevelDB/releases/tag/${version}";
+    license = with lib.licenses; [ amulet ];
+    maintainers = with lib.maintainers; [ tibso ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 77e272fdefb3..5f2813dcf5ae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -657,6 +657,8 @@ self: super: with self; {
 
   amshan = callPackage ../development/python-modules/amshan { };
 
+  amulet-leveldb = callPackage ../development/python-modules/amulet-leveldb { };
+
   amulet-nbt = callPackage ../development/python-modules/amulet-nbt { };
 
   anchor-kr = callPackage ../development/python-modules/anchor-kr { };
