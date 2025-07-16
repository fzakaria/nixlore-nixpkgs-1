From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: reintroduce nvidia runtime wrappers
Date: Wed, 16 Jul 2025 20:08:31 +0000
Message-ID: <421088.rc2211472909@nixpkgs.nixlore.dev>
In-Reply-To: <421088.rc2211451540@nixpkgs.nixlore.dev>
References: <421088@nixpkgs.nixlore.dev> <421088.rc2211451540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421088#discussion_r2211472909
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -286,11 +286,7 @@ in
> [...]
>          };
>  
> -        path =
> -          [ pkgs.kmod ]
> -          ++ optional (cfg.storageDriver == "zfs") pkgs.zfs
> -          ++ optional cfg.enableNvidia pkgs.nvidia-docker
> -          ++ cfg.extraPackages;
> +        path = [ pkgs.kmod ] ++ optional (cfg.storageDriver == "zfs") pkgs.zfs ++ cfg.extraPackages;

It’s a bit of an unrelated change but if it’s better it’s fine. I will update the PR
