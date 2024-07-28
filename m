From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] faiss: upkeep
Date: Sun, 28 Jul 2024 02:49:38 +0000
Message-ID: <330555.c2254321896@nixpkgs.nixlore.dev>
In-Reply-To: <330555@nixpkgs.nixlore.dev>
References: <330555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330555#issuecomment-2254321896
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330555 --extra-nixpkgs-config '{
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

  3 packages marked as broken and skipped:

- python312Packages.txtai
- python312Packages.txtai.dist
- sqlite-vss

  23 packages built:

- faiss (faissWithCuda)
- faiss.demos (faissWithCuda.demos)
- faiss.dist (faissWithCuda.dist)
- python311Packages.autofaiss
- python311Packages.autofaiss.dist
- python311Packages.faiss
- python311Packages.faiss.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pytorch-metric-learning
- python311Packages.pytorch-metric-learning.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python312Packages.autofaiss
- python312Packages.autofaiss.dist
- python312Packages.faiss
- python312Packages.faiss.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pytorch-metric-learning
- python312Packages.pytorch-metric-learning.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
