From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cutensor: 1.7.0 -> 2.0.2.4
Date: Wed, 10 Jul 2024 20:22:28 +0000
Message-ID: <324674.c2221371727@nixpkgs.nixlore.dev>
In-Reply-To: <324674@nixpkgs.nixlore.dev>
References: <324674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324674#issuecomment-2221371727
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 324674 --extra-nixpkgs-config '{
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

  16 packages failed to build:

- cudaPackages_10.cutensor
- cudaPackages_10.cutensor.dev
- cudaPackages_10.cutensor.lib
- cudaPackages_10.cutensor.static
- python311Packages.chainer
- python311Packages.chainer.dist
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.vllm
- python311Packages.vllm.dist
- python312Packages.chainer
- python312Packages.chainer.dist
- python312Packages.cupy
- python312Packages.cupy.dist
- python312Packages.vllm
- python312Packages.vllm.dist

  20 packages built:

- cudaPackages.cutensor
- cudaPackages.cutensor.dev
- cudaPackages.cutensor.lib
- cudaPackages.cutensor.static
- cudaPackages.cutensor_1_7
- cudaPackages.cutensor_1_7.dev
- cudaPackages.cutensor_1_7.lib
- cudaPackages.cutensor_1_7.static
- cudaPackages_10.cutensor_1_7
- cudaPackages_10.cutensor_1_7.dev
- cudaPackages_10.cutensor_1_7.lib
- cudaPackages_10.cutensor_1_7.static
- cudaPackages_11.cutensor
- cudaPackages_11.cutensor.dev
- cudaPackages_11.cutensor.lib
- cudaPackages_11.cutensor.static
- cudaPackages_11.cutensor_1_7
- cudaPackages_11.cutensor_1_7.dev
- cudaPackages_11.cutensor_1_7.lib
- cudaPackages_11.cutensor_1_7.static
