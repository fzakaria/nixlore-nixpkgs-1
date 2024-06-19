From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Wed, 19 Jun 2024 23:11:56 +0000
Message-ID: <268378.rc1646747689@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1617932513@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1617932513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1646747689
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    #   else torch
> +    # )
> +    # torchsde
> +    torchvision-bin
> +    # torchaudio
> +    (transformers.override { torch = pytorch-bin; })
> +    (safetensors.override { torch = pytorch-bin; })
> +    (accelerate.override { torch = pytorch-bin; })

I was bit by a variant of https://github.com/NixOS/nixpkgs/issues/138943 (which I think is a separate but related issue from https://github.com/NixOS/nixpkgs/issues/255070).  I've worked past it now.  My latest force-push removes all of this `torch-bin` forcing since I have demonstrated everything works without it for myself.  Thanks!
