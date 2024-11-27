From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3Packages.rvc-cli
Date: Wed, 27 Nov 2024 06:37:55 +0000
Message-ID: <359116.c2503023596@nixpkgs.nixlore.dev>
In-Reply-To: <359116@nixpkgs.nixlore.dev>
References: <359116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359116#issuecomment-2503023596
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derivation:
```nix
{
  pkgs,
  fetchFromGitHub,
}:

let
  pedalboard = pkgs.callPackage ./pedalboard.nix { };
  noisereduce = pkgs.callPackage ./noisereduce.nix { };
  local-attention = pkgs.callPackage ./local-attention.nix { };
in
pkgs.stdenv.mkDerivation rec {
  pname = "rvc-cli";
  version = "1.0";

  src = fetchFromGitHub {
    owner = "blaisewf";
    repo = "rvc-cli";
    rev = "3c0424dad3d2cca98c6e02d217a0a3cc4632619d";
    sha256 = "sha256-lnxq+nDB0ikT2v6jEWWiH4P54Gl3FH065IKybjJLa38=";
  };

  # Custom install phase to wrap the `rvc_cli.py` script
  installPhase = ''
        mkdir -p $out/bin
        cat <<EOF > $out/bin/rvc_cli
    #!/usr/bin/env bash
    export PYTHONPATH=$PYTHONPATH:${src}
    exec ${pkgs.python3Packages.python.interpreter} ${src}/rvc_cli.py "\$@"
    EOF
        chmod +x $out/bin/rvc_cli
  '';

  # Dependencies for your Python application
  propagatedBuildInputs = with pkgs.python3Packages; [
    distutils
    numpy
    requests
    tqdm
    wget
    pydantic
    fastapi
    starlette
    ffmpeg-python
    faiss
    librosa
    pyworld
    scipy
    soundfile
    parselmouth
    numba
    torch
    torchaudio
    torchvision
    torchcrepe
    einops
    transformers
    matplotlib
    tensorboard
    gradio
    certifi
    antlr4-python3-runtime
    ffmpy
    tensorboardx
    pypresence
    beautifulsoup4
    flask
    samplerate
    six
    pydub
    onnx
    onnxruntime
    julius
    resampy
    beartype
    rotary-embedding-torch
    pedalboard
    noisereduce
    local-attention
  ];
}
```
