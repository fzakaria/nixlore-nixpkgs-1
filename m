From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] python3Packages.funasr: init at 0-unstable-2024-12-13
Date: Sat, 14 Dec 2024 08:52:54 +0000
Message-ID: <365139.patch.0a93d2156d94@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/0a93d2156d94334200818a903e1e21fa7e3cd0a9
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/funasr/default.nix         | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/funasr/default.nix

diff --git a/pkgs/development/python-modules/funasr/default.nix b/pkgs/development/python-modules/funasr/default.nix
new file mode 100644
index 000000000000..32539101eb46
--- /dev/null
+++ b/pkgs/development/python-modules/funasr/default.nix
@@ -0,0 +1,79 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  # Dependencies
+  editdistance,
+  hydra-core,
+  jaconv,
+  jamo,
+  jieba,
+  kaldiio,
+  librosa,
+  modelscope,
+  onnx,
+  onnxconverter-common,
+  oss2,
+  pydub,
+  pytorch-wpe,
+  pyyaml,
+  requests,
+  scipy,
+  sentencepiece,
+  soundfile,
+  tensorboardx,
+  torch-complex,
+  torchaudio,
+  tqdm,
+  umap-learn,
+}:
+buildPythonPackage rec {
+  pname = "funasr";
+  version = "0-unstable-2024-12-13";
+  src = fetchFromGitHub {
+    owner = "modelscope";
+    repo = "FunASR";
+    rev = "7263fb08e9170e90e67cb9b48884cc6a35cb3b62";
+    hash = "sha256-iSOlvjs5/cZXPmaHzY7miL1PwFLgb/kJczLKjSkPxBQ=";
+  };
+
+  propagatedBuildInputs = [
+    editdistance
+    hydra-core
+    jaconv
+    jamo
+    jieba
+    kaldiio
+    librosa
+    modelscope
+    onnx
+    onnxconverter-common
+    oss2
+    pydub
+    pytorch-wpe
+    pyyaml
+    requests
+    scipy
+    sentencepiece
+    soundfile
+    tensorboardx
+    torch-complex
+    torchaudio
+    tqdm
+    umap-learn
+  ];
+
+  postPatch = ''
+    substituteInPlace "setup.py" \
+      --replace-fail '"pytest-runner",' ""
+  '';
+
+  pythonImportsCheck = [ "funasr" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Fundamental End-to-End Speech Recognition Toolkit and Open Source SOTA Pretrained Models";
+    homepage = "https://www.funasr.com/";
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 97d7e131f9bf..175e04591099 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4950,6 +4950,8 @@ self: super: with self; {
 
   fugashi = callPackage ../development/python-modules/fugashi { };
 
+  funasr = callPackage ../development/python-modules/funasr { };
+
   func-timeout = callPackage ../development/python-modules/func-timeout { };
 
   funcparserlib = callPackage ../development/python-modules/funcparserlib { };
