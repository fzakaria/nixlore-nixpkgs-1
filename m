From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] python3Packages.fish-speech: init at 1.4.3
Date: Sat, 14 Dec 2024 08:52:55 +0000
Message-ID: <365139.patch.a6b5ea596a87@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/a6b5ea596a8771da9b3239138f46b97ab7d47ddc
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fish-speech/default.nix    | 129 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 131 insertions(+)
 create mode 100644 pkgs/development/python-modules/fish-speech/default.nix

diff --git a/pkgs/development/python-modules/fish-speech/default.nix b/pkgs/development/python-modules/fish-speech/default.nix
new file mode 100644
index 000000000000..7016a3091e15
--- /dev/null
+++ b/pkgs/development/python-modules/fish-speech/default.nix
@@ -0,0 +1,129 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  # Dependencies
+  cachetools,
+  datasets,
+  einops,
+  einx,
+  faster-whisper,
+  funasr,
+  gradio,
+  grpcio,
+  hydra-core,
+  kui,
+  librosa,
+  loguru,
+  loralib,
+  modelscope,
+  natsort,
+  numpy,
+  opencc-python-reimplemented,
+  ormsgpack,
+  pyaudio,
+  pydantic,
+  pydub,
+  pytorch-lightning,
+  resampy,
+  rich,
+  setuptools-scm,
+  silero-vad,
+  tensorboard,
+  tiktoken,
+  torch,
+  transformers,
+  uvicorn,
+  vector-quantize-pytorch,
+  wandb,
+  zstandard,
+}:
+let
+  lightning = pytorch-lightning.overrideAttrs (old: {
+    propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ [ pytorch-lightning ];
+    preConfigure = lib.replaceStrings [ "pytorch" ] [ "lightning" ] old.preConfigure;
+    pythonImportsCheck = [ "lightning" ];
+  });
+in
+buildPythonPackage rec {
+  pname = "fish-speech";
+  version = "1.4.3";
+  src = fetchFromGitHub {
+    owner = "fishaudio";
+    repo = "fish-speech";
+    tag = "v${version}";
+    hash = "sha256-5uzox/yVASKyAEmpy92BgscMzMWUm+cLw4rnxWFUqkY=";
+  };
+
+  pyproject = true;
+
+  pythonRelaxDeps = true;
+
+  postPatch = ''
+    sed -i "/pyrootutils/d" pyproject.toml
+
+    find . -name \*.py -exec sed -i \
+      -e "/pyrootutils/d" \
+      {} \;
+  '';
+
+  propagatedBuildInputs = [
+    cachetools
+    datasets
+    einops
+    einx
+    faster-whisper
+    funasr
+    gradio
+    grpcio
+    hydra-core
+    kui
+    librosa
+    lightning
+    loguru
+    loralib
+    modelscope
+    natsort
+    numpy
+    opencc-python-reimplemented
+    ormsgpack
+    pyaudio
+    pydantic
+    pydub
+    resampy
+    rich
+    setuptools-scm
+    silero-vad
+    tensorboard
+    tiktoken
+    torch
+    transformers
+    uvicorn
+    vector-quantize-pytorch
+    wandb
+    zstandard
+  ];
+
+  postInstall = ''
+    mkdir -p $out/bin
+    for F in tools/*.py; do
+      CMD=$(basename "$F")
+      CMD=''${CMD%.py}
+      makeWrapper $(command -v -- python) $out/bin/fish-speech-$CMD \
+        --suffix PYTHONPATH : "$PYTHONPATH" \
+        --add-flags "-m tools.$CMD"
+    done
+  '';
+
+  pythonImportsCheck = [ "fish_speech" ];
+
+  meta = {
+    mainProgram = "fish-speech-api";
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "SOTA Open Source TTS";
+    homepage = "https://speech.fish.audio/";
+    license = with lib.licenses; [ cc-by-nc-sa-40 ];
+    # Fish-speech requires CUDA
+    broken = !torch.cudaSupport;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 175e04591099..2d2fe0a17d66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4583,6 +4583,8 @@ self: super: with self; {
 
   first = callPackage ../development/python-modules/first { };
 
+  fish-speech = callPackage ../development/python-modules/fish-speech { };
+
   fissix = callPackage ../development/python-modules/fissix { };
 
   fitbit = callPackage ../development/python-modules/fitbit { };
