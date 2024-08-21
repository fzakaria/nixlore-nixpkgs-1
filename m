From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_12_4: init at 12.4.0
Date: Wed, 21 Aug 2024 15:07:26 +0000
Message-ID: <335749.c2302305644@nixpkgs.nixlore.dev>
In-Reply-To: <335749@nixpkgs.nixlore.dev>
References: <335749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335749#issuecomment-2302305644
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix build -I nixpkgs=flake:github:danieldk/nixpkgs/cuda-12.4.0 -f '<nixpkgs>' python3Packages.torch --arg config "import $HOME/.config/nixpkgs/config.nix" --print-out-paths
/nix/store/giba6l3gz9g3gpmfv9s4llcr99r88k4m-python3.12-torch-2.4.0
```
with config
```
{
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
}
```
