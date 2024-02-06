From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etebase: fix runtime crash due to wrong pydantic..
Date: Tue, 06 Feb 2024 17:17:10 +0000
Message-ID: <283319.rc1480285403@nixpkgs.nixlore.dev>
In-Reply-To: <283319.rc1480075404@nixpkgs.nixlore.dev>
References: <283319@nixpkgs.nixlore.dev> <283319.rc1480075404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283319#discussion_r1480285403
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
> @@ -5,8 +5,8 @@ with lib;
>  let
>    cfg = config.services.etebase-server;
>  
> -  pythonEnv = pkgs.python3.withPackages (ps: with ps;
> -    [ etebase-server daphne ]);
> +  pythonEnv = cfg.pythonPackage.withPackages (ps: with ps;
> +    [ cfg.package daphne ]);

This has been here before this PR, which fixes a non-functional service. Happy to change this in a follow up, it should also use uwsgi as upstream.

It creates a proper venv insofar as it works. (see e.g. nixos tests)
