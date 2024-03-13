From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setupCudaHook: detect incompatible components (e.g. cudatoolkit and cuda_nvcc)
Date: Wed, 13 Mar 2024 17:02:54 +0000
Message-ID: <295649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295649
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The hook should detect and fail if we've accidentally propagated the legacy runfile-based `cudatoolkit` and `cuda_nvcc` into the same derivation. Not doing this leads to certain packages accidentally choosing the (propagated) `cudaPackages.cudatoolkit` instead of the (direct) `cudaPackages.cuda_nvcc`

Similarly, we should detect if we're propagating libraries from different CUDA releases

@NixOS/cuda-maintainers 

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295649
