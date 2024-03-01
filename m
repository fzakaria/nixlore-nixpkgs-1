From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.akonadi: restore mysql backend
Date: Fri, 01 Mar 2024 13:49:23 +0000
Message-ID: <292506.rc1509040238@nixpkgs.nixlore.dev>
In-Reply-To: <292506.rc1508948571@nixpkgs.nixlore.dev>
References: <292506@nixpkgs.nixlore.dev> <292506.rc1508948571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292506#discussion_r1509040238
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
> @@ -5,12 +5,20 @@
> [...]
> -  # FIXME(later): investigate nixpkgs patches
> +  patches = [
> +    # Always regenerate MySQL config, as the store paths don't have accurate timestamps
> +    ./ignore-mysql-config-timestamp.patch
> +  ];
> +
> +  extraCmakeFlags = [
> +    "-DMYSQLD_SCRIPTS_PATH=${mariadb}/bin"

Sure.
