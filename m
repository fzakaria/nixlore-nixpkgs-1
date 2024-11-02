From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python312Packages.docling-parse: init at 2.0.2
Date: Sat, 02 Nov 2024 17:54:02 +0000
Message-ID: <353183.patch.44fc6841e9b6@nixpkgs.nixlore.dev>
In-Reply-To: <353183@nixpkgs.nixlore.dev>
References: <353183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353183/commits/44fc6841e9b6e0246aec7ea7e746cc817098b431
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 .../python-modules/docling-parse/default.nix  | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/docling-parse/default.nix

diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
new file mode 100644
index 000000000000..d03385c1a05b
--- /dev/null
+++ b/pkgs/development/python-modules/docling-parse/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  cxxopts,
+  poetry-core,
+  pybind11,
+  tabulate,
+  zlib,
+  nlohmann_json,
+  utf8cpp,
+  libjpeg,
+  qpdf,
+  loguru-cpp,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "docling-parse";
+  version = "2.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DS4SD";
+    repo = "docling-parse";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-unXGmMp5xyRCqSoFmqcQAZOBzpE0EzgEEBIfZUHhRcQ=";
+  };
+
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  build-system = [
+    poetry-core
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev utf8cpp}/include/utf8cpp";
+
+  buildInputs = [
+    pybind11
+    cxxopts
+    libjpeg
+    loguru-cpp
+    nlohmann_json
+    qpdf
+    utf8cpp
+    zlib
+  ];
+
+  env.USE_SYSTEM_DEPS = true;
+
+  cmakeFlags = [
+    "-DUSE_SYSTEM_DEPS=True"
+  ];
+
+  dependencies = [
+    tabulate
+  ];
+
+  pythonImportsCheck = [
+    "docling_parse"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/DS4SD/docling-parse/blob/${src.rev}/CHANGELOG.md";
+    description = "Simple package to extract text with coordinates from programmatic PDFs";
+    homepage = "https://github.com/DS4SD/docling-parse";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 167b7b1ecc5a..4de1d05da5d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3688,6 +3688,10 @@ self: super: with self; {
 
   dockerspawner = callPackage ../development/python-modules/dockerspawner { };
 
+  docling-parse = callPackage ../development/python-modules/docling-parse {
+    loguru-cpp = pkgs.loguru;
+  };
+
   docloud = callPackage ../development/python-modules/docloud { };
 
   docstr-coverage = callPackage ../development/python-modules/docstr-coverage { };
