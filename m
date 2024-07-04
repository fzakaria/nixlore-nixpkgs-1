From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 09:39:02 +0000
Message-ID: <318727.rc1665439223@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1665260963@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1665260963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665439223
X-GitHub-Login: SuperSandro2000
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

well, we don't want them to run at the same time ideally.
