From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Wed, 05 Jun 2024 10:41:20 +0000
Message-ID: <311394.rc1627483529@nixpkgs.nixlore.dev>
In-Reply-To: <311394.r2098742235@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.r2098742235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1627483529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -85,8 +85,13 @@ let
> [...]
> -      mkdir -p -m 0700 "$root/var/lib/private" "$root/root" /run/nixos-containers
> +      # Declare root explicitly to avoid shellcheck warnings, it comes from the env
> +      declare root
> +
> +      mkdir -p "$root/etc" "$root/var/lib"
> +      chmod 0755 "$root/etc" "$root/var/lib"
> +      mkdir -p "$root/var/lib/private" "$root/root" /run/nixos-containers
> +      chmod 0700 "$root/var/lib/private" "$root/root" /run/nixos-containers

I am not sure what the layout is before this. If $root already exists, we could also drop the -p where possible.

Also I don't think your change is fixing the issue shellcheck is noting. The directories along the path still will have the same permissions as before and the ones created by -p still have the default umask permissions.
