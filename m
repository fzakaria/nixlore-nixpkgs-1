From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: intel compute-runtime (Intel GPU driver)
Date: Tue, 31 Oct 2023 14:44:14 +0000
Message-ID: <264522.c1787362987@nixpkgs.nixlore.dev>
In-Reply-To: <264522@nixpkgs.nixlore.dev>
References: <264522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264522#issuecomment-1787362987
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can find intel-gmmlib on Nix but that is very old.

The version in `unstable` is not that old.

> clinfo

This is in the different Nix package: https://search.nixos.org/packages?channel=23.05&from=0&size=50&sort=relevance&type=packages&query=clinfo

> Why do I say "This package actually includes intel-opencl-icd, intel-level-zero-gpu and intel-gmmlib."

Having taken a scan of the upstream CMake definition: https://github.com/intel/compute-runtime/blob/master/CMakeLists.txt - the up-to-date Nix package here: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/intel-compute-runtime/default.nix#L27 is missing the `NEO_BUILD_WITH_OCL`  and `BUILD_WITH_L0`. You can download this Nix file, edit it to include these options at the linked line and build it on your machine with:
```
nix-build -E "with import <nixpkgs> {}; callPackage /home/you/whatever-you-called-it.nix {}"
```
And see if the generated output then fixes this issue for you.
