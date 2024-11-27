From: "MaartenBehn" <MaartenBehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncu (nsight_compute) fails in finding nsight-compute directory
Date: Wed, 27 Nov 2024 22:13:53 +0000
Message-ID: <288059.c2504884783@nixpkgs.nixlore.dev>
In-Reply-To: <288059@nixpkgs.nixlore.dev>
References: <288059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288059#issuecomment-2504884783
X-GitHub-Login: MaartenBehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue got nsys-ui running with:
```shell 
nix shell --impure --expr 'with builtins; with import (getFlake github:mcwitt/nixpkgs/fix/nsight_systems) { config = { allowUnfree = true; cudaSupport = true; }; }; cudaPackages.nsight_systems' --command 'nsys-ui'
```
but ncu-ui fails with the same error
```shell
ERROR : nsight-compute directory is not found under /nix/store/bamknrlr9vrz5hh04cmq6v8f5bi9fjq2-nsight_compute-2022.3.0.22-bin/bin/../ or /opt/nvidia. Nsight Compute is not installed on your system.
```

Is there anything we can do about this?
