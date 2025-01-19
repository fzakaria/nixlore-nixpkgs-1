From: "jarrodsfarrell" <jarrodsfarrell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wivrn: non-free exception for `cuda-merged` due to cmake flag even if not wanting `cudaSupport`
Date: Sun, 19 Jan 2025 23:38:30 +0000
Message-ID: <375191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375191
X-GitHub-Login: jarrodsfarrell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/107d5ef05c0b1119749e381451389eded30fb0d5/pkgs/by-name/wi/wivrn/package.nix#L211
Looks like it needs to be changed like so to prevent causing a non-free:
```nix
++ lib.optionals cudaSupport [
  (lib.cmakeFeature "CUDA_TOOLKIT_ROOT_DIR" "${cudaPackages.cudatoolkit}") 
];
```
Maintainer: @PassiveLemon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375191
