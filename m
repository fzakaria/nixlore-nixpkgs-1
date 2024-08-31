From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: various fixes
Date: Sat, 31 Aug 2024 04:59:42 +0000
Message-ID: <337289.rc1739607383@nixpkgs.nixlore.dev>
In-Reply-To: <337289.rc1739607304@nixpkgs.nixlore.dev>
References: <337289@nixpkgs.nixlore.dev> <337289.rc1739607304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337289#discussion_r1739607383
X-GitHub-Login: Mic92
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

You can see how people will get confused here: https://github.com/NixOS/nixos-hardware/issues/1092#issue-2494532889
