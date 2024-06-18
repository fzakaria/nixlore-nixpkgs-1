From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 18 Jun 2024 04:11:40 +0000
Message-ID: <268378.rc1643737084@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1617932513@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1617932513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1643737084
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

Hmm, this hasn't worked for me in the end.  I've spun my wheels quite a bit on getting this working.  Currently I'm stuck on this when using this with `pytorch-bin` / `torch-bin` as above:

```
       error: function 'anonymous lambda' called with unexpected argument 'cudaSupport'

       at /nix/store/c7xdr8fi9vbjmp2srk61cidhc9azb9yf-source/pkgs/development/python-modules/torch/bin.nix:1:1:

```

And building `torch` just remains out of reach for me.  The exact error seems to vary based on my exact commit of `nixpkgs` I'm using.  It _almost_ looks like a hardware error, but I've exercised the machine more consistently and extensively than by building `torch` (such as actually using it).  The build machine has 32 GB of ram and it's only used about 200 GB of its total 1 TB of disk.  Some advice suggests resource exhaustion.

I'm kind of stuck on this.  I'll keep trying things.

FWIW I periodically rebase atop `master` so at least I'm not chasing last month's fixed bugs.
