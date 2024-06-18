From: "aryanjassal" <aryanjassal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Tue, 18 Jun 2024 01:25:23 +0000
Message-ID: <282184.c2174731840@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-2174731840
X-GitHub-Login: aryanjassal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to compile jax using the commit `cdd38b2`, which appears to have closed this issue. When I tried to run jax on CUDA using this commit, I would need to compile jaxlib from scratch. During the compilation, I get a hash mismatch error in a library that `jaxlib` is compiling.
```console
[user@system:~/jax]$ nix-shell
[...snip...]
INFO: Analyzed 2 targets (240 packages loaded, 20380 targets configured).
 checking cached actions
INFO: Found 2 targets...
INFO: Elapsed time: 115.749s, Critical Path: 0.00s
INFO: 0 processes.
INFO: Build completed successfully, 0 total actions
buildPhase completed in 1 minutes 56 seconds
Running phase: installPhase
installPhase completed in 49 seconds
error: hash mismatch in fixed-output derivation '/nix/store/yjm7vri9hzasddanrjhzd4fi1a9406ip-bazel-build-jaxlib-0.4.24-deps.tar.gz.drv':
         specified: sha256-IEKoHjCOtKZKvU/DUUjbvXldORFJuyO1R3F6CZZDXxM=
            got:    sha256-DLx5NHoSP9cOCf6hBgLXqNDb/XhJ3OWxA8/HGiTBBUo=
error: 1 dependencies of derivation '/nix/store/dsd7ssdqbmi82fvj1fcf8pnzv95wf6c4-bazel-build-jaxlib-0.4.24.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yivr8ykzvg43g33hlm87f400568vd9ly-python3.11-jaxlib-0.4.24.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vhr8syx8h5s3j18bp4kw9ifr3wviqd8p-python3.11-jax-0.4.24.drv' failed to build
```

I even tried to use a later commit `d97b37` to get the following output:
```console
[user@system:~/jax]$ TF_CPP_MIN_LOG_LEVEL=0 python -c "from jax.lib import xla_bridge; print(xla_bridge.get_backend().platform)"
2024-06-17 06:08:48.914216: I external/tsl/tsl/cuda/cudart_stub.cc:31] Could not find cuda drivers on your machine, GPU will not be used.
2024-06-17 06:08:48.970135: I external/tsl/tsl/cuda/cudart_stub.cc:31] Could not find cuda drivers on your machine, GPU will not be used.
2024-06-17 06:08:48.970677: I external/tsl/tsl/cuda/cudart_stub.cc:31] Could not find cuda drivers on your machine, GPU will not be used.
2024-06-17 06:08:49.123745: I external/tsl/tsl/cuda/cudart_stub.cc:31] Could not find cuda drivers on your machine, GPU will not be used.
CUDA backend failed to initialize: Unable to load CUDA. (Set TF_CPP_MIN_LOG_LEVEL=0 and rerun for more info.)
cpu
```

This is my shell.nix:
```nix
{ pkgs ? import ./pkgs.nix { inherit builtins; } }:

pkgs.mkShell {
  name = "jax-gpu";

  buildInputs = with pkgs; with pkgs.python3Packages; with pkgs.cudaPackages; [
    python3
    jax
    jaxlib-bin
    numpy
    cuda_cccl.dev
  ];
}
```

And this is my pkgs.nix (for the newer commit):
```nix
{ builtins }:

let
  revision = "d97b37430f8f0262f97f674eb357551b399c2003";
  url = "https://github.com/nixos/nixpkgs/archive/${revision}.tar.gz";

  nixpkgs = builtins.fetchTarball {
    url = url;
    sha256 = "0za8bwgvk83r18z1b7ll1hlh45ijimp388ll5r8z44yglfcp28gx";
  };
in
  import nixpkgs {
    config = {
      allowUnfree = true;
      cudaSupport = true;
    };
  }
```
