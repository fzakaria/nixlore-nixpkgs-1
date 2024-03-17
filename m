From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Sun, 17 Mar 2024 20:05:55 +0000
Message-ID: <296049.rc1527605261@nixpkgs.nixlore.dev>
In-Reply-To: <296049.patch.193b7cde0be4@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev> <296049.patch.193b7cde0be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#discussion_r1527605261
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mkdir -p ./var/data
> +    mv ./var/cache ./var/cache.sample
> +    mv ./var/log ./var/log.sample
> +    mv ./var/data ./var/data.sample
> +    ln -s /var/lib/kimai/var/cache ./var/cache
> +    ln -s /var/lib/kimai/var/log ./var/log
> +    ln -s /var/lib/kimai/var/data ./var/data
> +    ln -s /var/lib/kimai/var/plugins ./var/plugins

Doesn't this result in an impure package? It's altering stuff outside of its location in the nix store.

Instead this should be handled by a systemd service in a module that does this (maybe by setting the current working dir while running it or doing a bind mount of the source folders to a runtime directory).

This make it so that if people want to have 2 or more instances if kimai running on their server, they'll implicitly share the same directory as well.
