From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Fri, 05 Jul 2024 22:09:51 +0000
Message-ID: <318727.rc1667184999@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1665260963@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1665260963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1667184999
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -269,30 +385,76 @@ in
> [...]
> +                # run django migrations
> +                ${seahub}/manage.py migrate
> +                echo "${seahub.version}-mysql" > "${seafRoot}/seahub-setup"
>              fi
>            '';
>          };
> +
> +        seaf-gc = {

I reformatted the gc options into its own attrset, and added the options that nix.gc presented.
