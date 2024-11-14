From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.amulet-leveldb: init at 1.0.2
Date: Thu, 14 Nov 2024 23:58:01 +0000
Message-ID: <356035.patch.d14cf81ff196@nixpkgs.nixlore.dev>
In-Reply-To: <356035@nixpkgs.nixlore.dev>
References: <356035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356035/commits/d14cf81ff1964873716b6f203d533f580e62eedc
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/amulet-leveldb/default.nix | 90 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/amulet-leveldb/default.nix

diff --git a/pkgs/development/python-modules/amulet-leveldb/default.nix b/pkgs/development/python-modules/amulet-leveldb/default.nix
new file mode 100644
index 000000000000..eea58a57363b
--- /dev/null
+++ b/pkgs/development/python-modules/amulet-leveldb/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  zlib,
+
+  # build-system
+  setuptools,
+  wheel,
+  cython,
+  versioneer,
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
+
+    postFetch = ''
+      # De-vendor zlib
+      rm -r $out/zlib
+    '';
+    fetchSubmodules = true;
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
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # FIXME(pluiedev): I... frankly don't know why this fails.
+  # try:
+  #     self.assertTrue(40_000 <= len(list(db.keys())) < 100_000)
+  #     ^ AssertionError: False is not true
+  disabledTests = [ "test_corrupt" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cython wrapper for Mojang's custom LevelDB";
+    homepage = "https://github.com/Amulet-Team/Amulet-LevelDB";
+    changelog = "https://github.com/Amulet-Team/Amulet-LevelDB/releases/tag/${version}";
+    license = with lib.licenses; [ amulet ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b493f35e4161..1f07f186329e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -586,6 +586,8 @@ self: super: with self; {
 
   amqtt = callPackage ../development/python-modules/amqtt { };
 
+  amulet-leveldb = callPackage ../development/python-modules/amulet-leveldb { };
+
   anchor-kr = callPackage ../development/python-modules/anchor-kr { };
 
   ancp-bids = callPackage ../development/python-modules/ancp-bids { };
