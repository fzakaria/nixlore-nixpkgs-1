From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.akonadi: enable support for SQLite and PostgreSQL backends
Date: Fri, 28 Feb 2025 05:26:48 +0000
Message-ID: <384804.rc1974802416@nixpkgs.nixlore.dev>
In-Reply-To: <384804.patch.c5a810062fc4@nixpkgs.nixlore.dev>
References: <384804@nixpkgs.nixlore.dev> <384804.patch.c5a810062fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384804#discussion_r1974802416
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
> @@ -16,24 +26,40 @@ mkKdeDerivation {
> [...]
>    # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
> -  postFixup = ''
> -    mkdir -p $out/nix-support
> -    echo "${mariadb}" > $out/nix-support/depends
> -  '';
> +
> +  postFixup =
> +    lib.optional (backend == "mysql" || backend == "postgres") ''

Can really be unconditional, an empty directory is whatever IMO instead of this readability disaster.
