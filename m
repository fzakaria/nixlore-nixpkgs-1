From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: various fixes
Date: Sat, 31 Aug 2024 13:07:37 +0000
Message-ID: <337289.rc1739713732@nixpkgs.nixlore.dev>
In-Reply-To: <337289.rc1739607304@nixpkgs.nixlore.dev>
References: <337289@nixpkgs.nixlore.dev> <337289.rc1739607304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337289#discussion_r1739713732
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -254,10 +254,21 @@ in
> [...]
>        };
>  
> -      open = lib.mkEnableOption ''
> -        the open source NVIDIA kernel module
> +      open = lib.mkOption {
> +        example = true;
> +        description = "Whether to enable the open source NVIDIA kernel module.";
> +        type = lib.types.bool;

> If we also accept "unset" here, then an assertion could reproduce the changelog above.

That's the original version of this pr, accepting null. But then we would have to cast `nullOr types.bool` to `types.bool` on every place referencing `cfg.open`, or adding a pretty ugly `isOpen` indirection. I would rather prefer improving the error message for all mandatory options as in https://github.com/NixOS/nixpkgs/pull/338362
