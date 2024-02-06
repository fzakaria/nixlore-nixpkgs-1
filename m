From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 01:35:31 +0000
Message-ID: <284507.rc1479122547@nixpkgs.nixlore.dev>
In-Reply-To: <284507.patch.8ba61ebb8acb@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.patch.8ba61ebb8acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1479122547
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -196,7 +197,7 @@ in
>          };
>  
>          path = [ pkgs.kmod ] ++ optional (cfg.storageDriver == "zfs") pkgs.zfs
> -          ++ optional cfg.enableNvidia pkgs.nvidia-docker
> +          ++ optional (cfg.enableNvidia && !cfg.package.supports-cdi) pkgs.nvidia-docker

My personal preference: `optionals [x]` over `optional x`
