From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Thu, 23 Nov 2023 20:33:19 +0000
Message-ID: <268378.rc1403709446@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1401286085@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1401286085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1403709446
X-GitHub-Login: fazo96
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

yes, off the top of my head I think `torchsde`, `torchvision`, `torchaudio`, `transformers`, `safetensors`, `accelerate` all depend on `torch` and therefore they need some kind of rocm variant.

I have tried doing an override on them here, to pass the correct `torch` reference, but it didn't seem like the right way to do it.

I am thinking that we either need to declare a variant for each one like we do for torch, or I will need to do an override here and pass the appropriate `gpuBackend`. However I am not sure which one I should do
