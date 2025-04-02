From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.pyorc: init at 0.10.0
Date: Wed, 02 Apr 2025 17:42:22 +0000
Message-ID: <395541.patch.658620f2f332@nixpkgs.nixlore.dev>
In-Reply-To: <395541@nixpkgs.nixlore.dev>
References: <395541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395541/commits/658620f2f3325586369b5771d758e2d642bcc141
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyorc/default.nix          | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyorc/default.nix

diff --git a/pkgs/development/python-modules/pyorc/default.nix b/pkgs/development/python-modules/pyorc/default.nix
new file mode 100644
index 000000000000..bd2935ef7853
--- /dev/null
+++ b/pkgs/development/python-modules/pyorc/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pybind11,
+  setuptools,
+  pytestCheckHook,
+  tzdata,
+  python,
+  pkgs,
+}:
+
+buildPythonPackage rec {
+  pname = "pyorc";
+  version = "0.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "noirello";
+    repo = "pyorc";
+    tag = "v${version}";
+    hash = "sha256-2w3Qh6g+Yg+D10kTow9YR6B6FhQ+z2DvgDy5GtYxH4g=";
+  };
+
+  build-system = [
+    pybind11
+    setuptools
+  ];
+
+  env = {
+    PYORC_SKIP_ORC_BUILD = "true";
+  };
+
+  buildInputs = [
+    pkgs.lz4
+    pkgs.protobuf
+    pkgs.snappy
+    pkgs.zlib
+    pkgs.zstd
+    pkgs.apache-orc
+  ];
+
+  preCheck = ''
+    # provide timezone data, works only on linux
+    export TZDIR=${tzdata}/${python.sitePackages}/tzdata/zoneinfo
+
+    substituteInPlace "tests/compare/test_writer_cmp.py" \
+      --replace-fail "deps/bin/orc-contents" "orc-contents"
+
+    substituteInPlace "tests/compare/test_reader_cmp.py" \
+      --replace-fail "deps/bin/orc-metadata" "orc-metadata"
+
+    mkdir -p deps
+    ln -s "${pkgs.apache-orc.src}/examples" "deps/"
+  '';
+
+  pythonImportsCheck = [
+    "pyorc"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pkgs.apache-orc
+  ];
+
+  meta = {
+    changelog = "https://github.com/noirello/pyorc/blob/${version}/CHANGELOG.rst";
+    description = "Python module for Apache ORC file format";
+    homepage = "https://github.com/noirello/pyorc";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4593deeb3f64..56661809a70e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12772,6 +12772,8 @@ self: super: with self; {
 
   pyoppleio = callPackage ../development/python-modules/pyoppleio { };
 
+  pyorc = callPackage ../development/python-modules/pyorc { };
+
   pyorthanc = callPackage ../development/python-modules/pyorthanc { };
 
   pyosf = callPackage ../development/python-modules/pyosf { };
