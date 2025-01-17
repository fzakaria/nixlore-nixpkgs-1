From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepsearch-glm: init at 1.0.0
Date: Fri, 17 Jan 2025 23:26:18 +0000
Message-ID: <374670.patch.55400f8d3c63@nixpkgs.nixlore.dev>
In-Reply-To: <374670@nixpkgs.nixlore.dev>
References: <374670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374670/commits/55400f8d3c63ad443fc434c578582bc15a5eaa89
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deepsearch-glm/default.nix | 106 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   4 +
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/development/python-modules/deepsearch-glm/default.nix

diff --git a/pkgs/development/python-modules/deepsearch-glm/default.nix b/pkgs/development/python-modules/deepsearch-glm/default.nix
new file mode 100644
index 000000000000..734e301f697b
--- /dev/null
+++ b/pkgs/development/python-modules/deepsearch-glm/default.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cmake,
+  cxxopts,
+  deepsearch-toolkit,
+  docling-core,
+  fasttext,
+  fmt,
+  loguru,
+  matplotlib,
+  nlohmann_json,
+  pandas,
+  pcre2,
+  pkg-config,
+  poetry-core,
+  pybind11,
+  python-dotenv,
+  requests,
+  rich,
+  sentencepiece,
+  tabulate,
+  tqdm,
+  utf8cpp,
+  zlib,
+}:
+
+buildPythonPackage rec {
+  pname = "deepsearch-glm";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DS4SD";
+    repo = "deepsearch-glm";
+    tag = "v${version}";
+    hash = "sha256-3sJNkrx0tTm6RMYAwV8Aha7x8dZjf4tGdds8OScRff8=";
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
+    pybind11
+  ];
+
+  env = {
+    NIX_CFLAGS_COMPILE = "-I${lib.getDev utf8cpp}/include/utf8cpp";
+    USE_SYSTEM_DEPS = true;
+  };
+
+  optional-dependencies = {
+    docling = [
+      docling-core
+      pandas
+    ];
+    pyplot = [
+      matplotlib
+    ];
+    toolkit = [
+      deepsearch-toolkit
+      python-dotenv
+    ];
+    utils = [
+      pandas
+      python-dotenv
+      requests
+      rich
+      tabulate
+      tqdm
+    ];
+  };
+
+  buildInputs = [
+    cxxopts
+    fasttext
+    fmt
+    loguru
+    nlohmann_json
+    pcre2
+    sentencepiece
+    utf8cpp
+    zlib
+  ];
+
+  # Test suite insists on downloading models, data etc. from s3 bucket
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "deepsearch_glm"
+  ];
+
+  meta = {
+    changelog = "https://github.com/DS4SD/deepsearch-glm/releases/tag/v${version}";
+    description = "Create fast graph language models from converted PDF documents for knowledge extraction and Q&A";
+    homepage = "https://github.com/DS4SD/deepsearch-glm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ booxter ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6a004a1d6b3..d2047468747e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3121,6 +3121,10 @@ self: super: with self; {
 
   deepmerge = callPackage ../development/python-modules/deepmerge { };
 
+  deepsearch-glm = callPackage ../development/python-modules/deepsearch-glm {
+    inherit (pkgs) loguru sentencepiece fasttext;
+  };
+
   deepsearch-toolkit = callPackage ../development/python-modules/deepsearch-toolkit { };
 
   deeptoolsintervals = callPackage ../development/python-modules/deeptoolsintervals { };
