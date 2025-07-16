From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: reintroduce nvidia runtime wrappers
Date: Wed, 16 Jul 2025 20:01:05 +0000
Message-ID: <421088.rc2211451540@nixpkgs.nixlore.dev>
In-Reply-To: <421088.patch.117bbae49ce0@nixpkgs.nixlore.dev>
References: <421088@nixpkgs.nixlore.dev> <421088.patch.117bbae49ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421088#discussion_r2211451540
X-GitHub-Login: ConnorBaker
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

I'd recommend using `boot.zfs.package` instead of `pkgs.zfs`: https://github.com/NixOS/nixpkgs/blob/62e0f05ede1da0d54515d4ea8ce9c733f12d9f08/nixos/modules/tasks/filesystems/zfs.nix#L295
