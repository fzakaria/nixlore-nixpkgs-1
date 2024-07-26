From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faiss: 1.7.4 -> 1.8.0
Date: Fri, 26 Jul 2024 18:19:27 +0000
Message-ID: <330191.c2253256372@nixpkgs.nixlore.dev>
In-Reply-To: <330191@nixpkgs.nixlore.dev>
References: <330191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330191#issuecomment-2253256372
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330191 --extra-nixpkgs-config '{
  cudaSupport = true;
  cudaCapabilities = [
    "7.0"
    "8.0"
    "8.6"
  ];
  cudaEnableForwardCompat = false;
  allowUnfreePredicate =
    p:
    builtins.all (
      license:
      license.free
      || builtins.elem license.shortName [
        "CUDA EULA"
        "cuDNN EULA"
        "cuTENSOR EULA"
        "NVidia OptiX EULA"
      ]
    ) (if builtins.isList p.meta.license then p.meta.license else [ p.meta.license ]);
  permittedInsecurePackages = [
    "electron-24.8.6"
    "zotero-6.0.27"
  ];
}'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python312Packages.txtai
- python312Packages.txtai.dist

  7 packages failed to build:

- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- sqlite-vss
- whisper-ctranslate2
- whisper-ctranslate2.dist

  14 packages built:

- faiss (faissWithCuda ,python312Packages.faiss)
- faiss.demos (faissWithCuda.demos ,python312Packages.faiss.demos)
- python311Packages.autofaiss
- python311Packages.autofaiss.dist
- python311Packages.faiss
- python311Packages.faiss.demos
- python311Packages.pytorch-metric-learning
- python311Packages.pytorch-metric-learning.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python312Packages.autofaiss
- python312Packages.autofaiss.dist
- python312Packages.pytorch-metric-learning
- python312Packages.pytorch-metric-learning.dist
