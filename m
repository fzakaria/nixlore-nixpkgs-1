From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3Packages.rvc-cli
Date: Mon, 25 Nov 2024 21:19:14 +0000
Message-ID: <359116.c2499058240@nixpkgs.nixlore.dev>
In-Reply-To: <359116@nixpkgs.nixlore.dev>
References: <359116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359116#issuecomment-2499058240
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Following flake environment works:
```nix
{
  inputs = {
    nixpkgs.url = "nixpkgs/nixpkgs-unstable";
  };

  outputs =
    {
      self,
      nixpkgs,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
        #Didn't test this to spare my poor CPU
        #config.cudaSupport = true;
      };
      pedalboard = pkgs.callPackage ./nix/pedalboard.nix { };
      noisereduce = pkgs.callPackage ./nix/noisereduce.nix { };
      local-attention = pkgs.callPackage ./nix/local-attention.nix { };
    in
    {
      devShells.${system}.default =
        let
          pythonEnv = pkgs.python3.withPackages (
            ps: with ps; [
              pip
              distutils

              # Core dependencies
              numpy
              requests
              tqdm
              wget
              pydantic
              fastapi
              starlette

              # Audio processing
              ffmpeg-python
              faiss
              librosa
              pyworld
              scipy
              soundfile
              # praat-parselmouth
              parselmouth
              noisereduce
              pedalboard
              # stftpitchshift

              # Machine learning and deep learning
              numba
              torch
              torchaudio
              torchvision
              torchcrepe
              einops
              # libf0
              transformers

              # Visualization and UI
              matplotlib
              tensorboard
              gradio

              # Miscellaneous utilities
              certifi
              antlr4-python3-runtime
              ffmpy
              tensorboardx
              # edge-tts
              pypresence
              beautifulsoup4
              flask
              local-attention

              # UVR
              samplerate
              six
              pydub
              onnx
              # onnx2torch
              onnxruntime
              julius
              # diffq
              # ml_collections
              resampy
              beartype
              rotary-embedding-torch
            ]
          );
        in
        pkgs.mkShell {
          packages = [ pythonEnv ];
        };
    };
}
```
