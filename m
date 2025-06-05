From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: build cache per package
Date: Thu, 05 Jun 2025 17:06:52 +0000
Message-ID: <414076.rc2129379008@nixpkgs.nixlore.dev>
In-Reply-To: <414076.rc2129153345@nixpkgs.nixlore.dev>
References: <414076@nixpkgs.nixlore.dev> <414076.rc2129153345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414076#discussion_r2129379008
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -7,6 +7,67 @@
> [...]
> +          preferLocalBuild = true;
> +        }
> +        // lib.optionalAttrs (package ? meta.priority) { meta.priority = package.meta.priority; }
> +      )
> +      ''
> +        mkdir -p $out
> +        if [ -d $package/share/man ]; then
> +          echo "MANDB_MAP $package/share/man $out" > man.conf

You would have to ask whoever wrote `generateCompletions` in the fish module, but if I'd have to guess it's so you get a more easily accessible back-reference that isn't hidden somewhere in a string.

Anyway, I don't see that being very crucial, so sure why not.
