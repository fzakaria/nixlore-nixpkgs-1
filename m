From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Sat, 13 Jan 2024 09:35:51 +0000
Message-ID: <275947.c1890394905@nixpkgs.nixlore.dev>
In-Reply-To: <275947@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#issuecomment-1890394905
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: `torchWithCuda` failure (dependency failed)

Broken on master https://github.com/NixOS/nixpkgs/issues/280621:
```
❯ nix build -I nixpkgs=flake:github:NixOS/nixpkgs/master -f '<nixpkgs>' --arg config '{ cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; cudaSupport = true; allowUnfree = true; }' -L python3Packages.openai-triton
...
python3.11-triton> /nix/store/xdqs45iclhp9dz8zz9pvn5zivjbhid1a-binutils-2.40/bin/ld: /nix/store/bykdr5c49248qx2y7xlskfy1l7a3yq85-gtest-1.12.1/lib/libgtest_main.so.1.12.1: undefined reference to `std::ios_base_libr
ary_init()@GLIBCXX_3.4.32'                                                                                                                                                                                           
python3.11-triton> collect2: error: ld returned 1 exit status
```
All the basic stuff still works in this branch, as expected:
```
❯ nix run -f . --arg config '{ cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; cudaSupport = true; allowUnfree = true; }' -L cudaPackages.saxpy
Start
Runtime version: 11080
Driver version: 12030
Host memory initialized, copying to the device
Scheduled a cudaMemcpy, calling the kernel
Scheduled a kernel call
Max error: 0.000000
```
I verified that the CPU version of tensorflow works as expected (builds as before using gcc12, links against gcc13's libraries, is importable in python and doesn't conflict e.g. with `import scipy.optimize` regardless of the import order)

I still haven't received any reviews on the cc-wrapper specific parts, but seeing how this PR only "really" affects CUDA and tensorflow and how tensorflow blocks a lot of stuff on master, I'm going to merge.

If anyone finds some of the comments left after cherry-picking or the final form of `stdenvAdapters.useLibsFrom` somehow lacking or incorrect, ping me and we'll fix this in follow up PRs.
