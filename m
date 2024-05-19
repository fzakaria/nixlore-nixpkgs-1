From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing package license on unstable: cudaPackages.* are now unfree
Date: Sun, 19 May 2024 01:53:09 +0000
Message-ID: <312766.c2119060280@nixpkgs.nixlore.dev>
In-Reply-To: <312766@nixpkgs.nixlore.dev>
References: <312766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312766#issuecomment-2119060280
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the license seems to be correctly using `nvidiaCudaRedist` for `cudaPackages.cuda_cccl` on `nixos-unstable`:

```
$ nix eval --impure --expr '(builtins.getFlake "github:nixos/nixpkgs/nixos-unstable").legacyPackages.x86_64-linux.cudaPackages.cuda_cccl.meta.license'

{ deprecated = false; free = false; fullName = "CUDA Toolkit End User License Agreement (EULA)"; redistributable = true; shortName = "CUDA EULA"; url = "https://developer.download.nvidia.com/compute/cuda/redist/cuda_cccl/LICENSE.txt"; }
```
