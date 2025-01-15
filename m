From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Wed, 15 Jan 2025 00:21:43 +0000
Message-ID: <367106.rc1915786611@nixpkgs.nixlore.dev>
In-Reply-To: <367106.patch.cc109136cd3e@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.patch.cc109136cd3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1915786611
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -2,29 +2,38 @@
> [...]
> -  package = cfg.package;
> +  package = pkgs.python3.withPackages (
> +    ps:
> +    [
> +      cfg.package
> +    ]
> +    ++ cfg.extraPackages
> +  );

This is also a breaking change that should be mentioned in the changelog. This breaks any setup where `package = <some python environment>` as opposed to `package = <python package>` and using `extraPackages`.
