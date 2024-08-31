From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: various fixes
Date: Sat, 31 Aug 2024 15:54:47 +0000
Message-ID: <337289.rc1739767606@nixpkgs.nixlore.dev>
In-Reply-To: <337289.rc1739607304@nixpkgs.nixlore.dev>
References: <337289@nixpkgs.nixlore.dev> <337289.rc1739607304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337289#discussion_r1739767606
X-GitHub-Login: llakala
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

> Since this affect quite a few people, we might want to introduce some guiding message here. If we also accept "unset" here, then an assertion could reproduce the changelog above.

Yep, just helped someone that updated their flake and got this issue. Would love to see a PR to make this message cleaner, at least for the short term.
