From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 21 Nov 2023 22:28:56 +0000
Message-ID: <268378.rc1401286085@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1401286085
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    ps.accelerate
> +    ps.aiohttp
> +    ps.einops
> +    ps.pyyaml
> +    ps.pillow
> +    ps.scipy
> +    ps.psutil
> +    ps.tqdm

```suggestion
  pythonEnv = (python3Packages.python.withPackages (ps: with ps; [
    (
      if gpuBackend == "cuda"
      then torchWithCuda
      else if gpuBackend == "rocm"
      then torchWithRocm
      else torch
    )
    torchsde
    torchvision
    torchaudio
    transformers
    safetensors
    accelerate
    aiohttp
    einops
    pyyaml
    pillow
    scipy
    psutil
    tqdm
```

Many of the torch-related packages here likely need rocm variants.
