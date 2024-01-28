From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python.pkgs.pyserini: init at 0.23.0
Date: Sun, 28 Jan 2024 08:41:47 +0000
Message-ID: <284467.patch.7ff15426591f@nixpkgs.nixlore.dev>
In-Reply-To: <284467@nixpkgs.nixlore.dev>
References: <284467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284467/commits/7ff15426591f7456c65a1b4cc56887489dba5b6f
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyserini/default.nix       | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyserini/default.nix

diff --git a/pkgs/development/python-modules/pyserini/default.nix b/pkgs/development/python-modules/pyserini/default.nix
new file mode 100644
index 000000000000..56a1a6335717
--- /dev/null
+++ b/pkgs/development/python-modules/pyserini/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, fetchPypi
+, fetchurl
+, buildPythonPackage
+, pythonOlder
+, faiss
+, lightgbm
+, nmslib
+, onnxruntime
+, openai
+, openjdk
+, pandas
+, pybind11
+, pyjnius
+, pyyaml
+, sentencepiece
+, spacy
+, tiktoken
+, torch
+, transformers
+}:
+
+buildPythonPackage rec {
+  pname = "pyserini";
+  version = "0.23.0";
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-poZkhJ4DldB+qIJr6Kdt+ux+UBE/5EtwMs1lytDrpXA=";
+  };
+
+  postPatch = ''
+    sed -i "/pyserini_packages.remove('tests')/d" setup.py
+  '';
+
+  propagatedBuildInputs = [
+    faiss
+    lightgbm
+    nmslib
+    onnxruntime
+    openjdk
+    openai
+    pandas
+    pybind11
+    pyjnius
+    pyyaml
+    sentencepiece
+    spacy
+    tiktoken
+    torch
+    transformers
+  ];
+
+  preCheck = ''
+    export TRANSFORMERS_CACHE=$NIX_BUILD_TOP/cache
+  '';
+
+  # tests try to fetch files from the Internet
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/castorini/pyserini";
+    license = licenses.asl20;
+    sourceProvenance = with sourceTypes; [
+      binaryBytecode
+      # contains Anserini (https://github.com/castorini/anserini) as .jar
+    ];
+    description = "A Python toolkit for reproducible information retrieval research with sparse and dense representations";
+    maintainers = [ maintainers.gm6k ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd081688c27c..d764f0426b43 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11209,6 +11209,8 @@ self: super: with self; {
 
   pyserial = callPackage ../development/python-modules/pyserial { };
 
+  pyserini = callPackage ../development/python-modules/pyserini { };
+
   pysftp = callPackage ../development/python-modules/pysftp { };
 
   pyshp = callPackage ../development/python-modules/pyshp { };
