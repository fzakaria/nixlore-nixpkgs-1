From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Fri, 08 Mar 2024 06:33:30 +0000
Message-ID: <288644.c1985115292@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-1985115292
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick how to test zluda out using Blender:
```sh
# nvcc must be present for blender to attempt to detect CUDA
NIXPKGS_CUDA_SUPPORT=1 NIXPKGS_ALLOW_UNFREE=1 nix-shell -p cudaPackages.cuda_nvcc

## Blender
nix-shell -p blender

nix run nixpkgs#nixpkgs-review -- pr 288644
alias zluda="LD_LIBRARY_PATH=$(env | grep -oE '\-L([^ ]*zluda[^ ]*/lib)' | sed -e 's/^-L//' | head -1):${LD_LIBRARY_PATH}"
zluda blender
# Edit -> Preferences -> System -> CUDA - should see AMD card with (Zluda)
```

Also tried to run pytorch as well but unfortunately, couldn't get it working because of these... ran out of time:

1. [libtorch_cuda.so: undefined symbol: ncclCommRegister](https://github.com/pytorch/pytorch/issues/119072) (fixable by downgrading to 2.1.2; but don't know how to do that from `nix-shell`)
```
NIXPKGS_CUDA_SUPPORT=1 NIXPKGS_ALLOW_UNFREE=1 nix-shell -p python311Packages.pytorch-bin python311Packages.numpy
```
2.  `import torch` -> `OSError: libstdc++.so.6: cannot open shared object file: No such file or directory`
```
python -m venv .venv
. .venv/bin/activate
pip install "torch==2.1.2" numpy
```
