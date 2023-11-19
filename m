From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sun, 19 Nov 2023 16:35:11 +0000
Message-ID: <268378.c1817907440@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-1817907440
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently stuck due to a problem: I have a ROCm compatible AMD graphics card and I have been using ComfyUI with a nix shell so far, using the `torchWithRocm` package to leverage the hardware acceleration

In this package and service, I made sure the default `torch` package can be replaced via an option or override with `torchWithRocm` or `torchWithCuda` to leverage hardware acceleration

However, when I try to build the derivation using `torchWithRocm` I get the following error:
```
error: collision between `/nix/store/d2a3974p032ln2kjqrlrx9ycy2s1lisf-python3.11-torch-2.0.1/bin/torchrun' and `/nix/store/s0xfhdvmxy6l0qrdy1qb8af0fqri2jzi-python3.11-torch-2.0.1/bin/torchrun'
```
I also tried switching to using `buildPythonPackage` to build the derivation, similar to how my nix shell does it, but then I got the same error just formatted in a better way:
```
pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'torch': 
        torch 2.0.1 (/nix/store/s0xfhdvmxy6l0qrdy1qb8af0fqri2jzi-python3.11-torch-2.0.1/lib/python3.11/site-packages/torch-2.0.1.dist-info)
        torch 2.0.1 (/nix/store/d2a3974p032ln2kjqrlrx9ycy2s1lisf-python3.11-torch-2.0.1/lib/python3.11/site-packages/torch-2.0.1.dist-info)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```
It looks like the problem is that it's trying to put different versions of torch into the same python environment.

I then tried manually overriding all the python deps that use torch so that they would use the torch provided to the comfyui package. This triggered a bunch of compilations, instead of using the hydra cache, so I gave up.

With the following `shell.nix` I can run the application and nothing gets compiled by nix:
```nix
with import <nixpkgs> {};
with python311Packages;

buildPythonPackage rec {
  pname = "comfyui";
  version = "master";
  src = ./.;
  propagatedBuildInputs = [
    torchWithRocm
    torchsde
    torchvision
    torchaudio
    transformers
    safetensors
    aiohttp
    accelerate
    einops
    pyyaml
    pillow
    scipy
    psutil
    tqdm
    # Custom nodes dependencies
    opencv4
    imageio-ffmpeg
  ];
  shellHook = ''
    python main.py --listen --enable-cors-header --preview-method auto
  '';
}
```
I also tried the `enableRocm` nixpkgs config but that just triggers a bunch of recompilations that take very long.

My Nix knowledge is limited to some chatting with @rnhmjoj, me searching the Nixpkgs manual and me looking at the source code of other packages.

I think we'll need some help to understand why the package isn't working with `torchWithRocm` as we are stuck on this.

Using it with `--cpu` (or `useCPU = true;` when using the service) seems to work at least
