From: "bLuka" <bLuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing package license on unstable: cudaPackages.* are now unfree
Date: Mon, 20 May 2024 00:08:12 +0000
Message-ID: <312766.c2119463944@nixpkgs.nixlore.dev>
In-Reply-To: <312766@nixpkgs.nixlore.dev>
References: <312766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312766#issuecomment-2119463944
X-GitHub-Login: bLuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the license seems to be correctly using `nvidiaCudaRedist` for `cudaPackages.cuda_cccl` on `nixos-unstable`:
> 
> ```
> $ nix eval --impure --expr '(builtins.getFlake "github:nixos/nixpkgs/nixos-unstable").legacyPackages.x86_64-linux.cudaPackages.cuda_cccl.meta.license'
> 
> { deprecated = false; free = false; fullName = "CUDA Toolkit End User License Agreement (EULA)"; redistributable = true; shortName = "CUDA EULA"; url = "https://developer.download.nvidia.com/compute/cuda/redist/cuda_cccl/LICENSE.txt"; }
> ```

Oops! I think I got a bit lost by the sources, thank you for pointing it out!

I got a bit confused also because I was unable to accept the license using `allowlistedLicenses = with lib.licenses; [ nvidiaCudaRedist ];`

It looks like the reason is because the link contained within the package’s license is different from the original license link:

```
$ nix eval --impure --expr '(builtins.getFlake "github:nixos/nixpkgs/nixos-unstable").legacyPackages.x86_64-linux.cudaPackages.cuda_cccl.meta.license'
{ deprecated = false; free = false; fullName = "CUDA Toolkit End User License Agreement (EULA)"; redistributable = true; shortName = "CUDA EULA"; url = "https://developer.download.nvidia.com/compute/cuda/redist/cuda_cccl/LICENSE.txt"; }

$ nix eval --impure --expr '(builtins.getFlake "github:nixos/nixpkgs/nixos-unstable").lib.licenses.nvidiaCudaRedist.url'
{ deprecated = false; free = false; fullName = "CUDA Toolkit End User License Agreement (EULA)"; redistributable = true; shortName = "CUDA EULA"; url = "https://docs.nvidia.com/cuda/eula/index.html#cuda-toolkit-supplement-license-agreement"; }
```

Is the package’s license definition allowing me to properly whitelist `lib.licenses.nvidiaCudaRedist` for all packages?
