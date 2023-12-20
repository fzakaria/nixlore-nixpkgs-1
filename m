From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.cuda-samples: migrate from deprecated cudatoolkit, respect cudaFlags, unbreak with cuda12
Date: Wed, 20 Dec 2023 19:33:16 +0000
Message-ID: <275709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275709
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cudaPackages_12 build: https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2Fnwgz3i3afqb7yg70c9lnbkk352skpq53-cuda-samples-12.2.drv/log?via-job=01589e1d-9231-48a5-8f82-0fb9b89672cf

Also shows that `cudaFlags` are ignored

The package is still using the deprecated `cudaPackages.cudatoolkit`: https://github.com/NixOS/nixpkgs/blob/f27bb1216c942b4a7b3ec57fcbd24acb9b34c71c/pkgs/test/cuda/cuda-samples/generic.nix#L44-L46

Additionally, the package doesn't include neither `cudatoolkit` nor `cuda_nvcc` in the `nativeBuildInputs`, i.e. it's probably broken after https://github.com/NixOS/nixpkgs/pull/271078

@NixOS/cuda-maintainers 

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275709
