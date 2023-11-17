From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python311Packages.open-clip-torch: init at 2.23.0
Date: Fri, 17 Nov 2023 03:54:19 +0000
Message-ID: <268015.patch.e388b91008ea@nixpkgs.nixlore.dev>
In-Reply-To: <268015@nixpkgs.nixlore.dev>
References: <268015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268015/commits/e388b91008eaf39d7fba2e924d6b0c0c0a264a79
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../open-clip-torch/default.nix               | 106 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/development/python-modules/open-clip-torch/default.nix

diff --git a/pkgs/development/python-modules/open-clip-torch/default.nix b/pkgs/development/python-modules/open-clip-torch/default.nix
new file mode 100644
index 000000000000..0234ee4ec3e7
--- /dev/null
+++ b/pkgs/development/python-modules/open-clip-torch/default.nix
@@ -0,0 +1,106 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, stdenv
+
+# build-system
+, setuptools
+
+# dependencies
+, ftfy
+, huggingface-hub
+, protobuf
+, regex
+, sentencepiece
+, timm
+, torch
+, torchvision
+, tqdm
+
+# optional-dependencies
+, braceexpand
+, fsspec
+, pandas
+, transformers
+, webdataset
+
+# tests
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "open-clip-torch";
+  version = "2.23.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mlfoundations";
+    repo = "open_clip";
+    rev = "v${version}";
+    hash = "sha256-Txm47Tc4KMbz1i2mROT+IYbgS1Y0yHK80xY0YldgBFQ=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    ftfy
+    huggingface-hub
+    protobuf
+    regex
+    sentencepiece
+    timm
+    torch
+    torchvision
+    tqdm
+  ];
+
+  passthru.optional-dependencies.training = [
+    braceexpand
+    fsspec
+    pandas
+    transformers
+    webdataset
+  ];
+
+  pythonImportsCheck = [
+    "open_clip"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    transformers
+  ] ++ passthru.optional-dependencies.training;
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  disabledTests = [
+    # requires downloads from hugging face
+    "test_download_pretrained_from_hfh"
+    "test_pretrained_text_encoder"
+    "test_inference_with_data"
+    "test_inference_simple"
+    "test_training_mt5"
+  ] ++ lib.optionals (stdenv.isAarch64) [
+    # dataloader crashes
+    "test_training"
+    "test_training_coca"
+    "test_training_unfreezing_vit"
+    "test_training_clip_with_jit"
+    "test_single_source"
+    "test_two_sources"
+    "test_two_sources_same_weights"
+    "test_two_sources_with_upsampling"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/mlfoundations/open_clip/releases/tag/v${version}";
+    description = "An open source implementation of CLIP";
+    homepage = "https://github.com/mlfoundations/open_clip";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d776fe90191..6c817b0d1aec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8461,6 +8461,8 @@ self: super: with self; {
 
   opcua-widgets = callPackage ../development/python-modules/opcua-widgets { };
 
+  open-clip-torch = callPackage ../development/python-modules/open-clip-torch { };
+
   open-garage = callPackage ../development/python-modules/open-garage { };
 
   open-meteo = callPackage ../development/python-modules/open-meteo { };
