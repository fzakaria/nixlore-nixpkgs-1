From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Wed, 05 Jun 2024 10:43:16 +0000
Message-ID: <311394.rc1627487107@nixpkgs.nixlore.dev>
In-Reply-To: <311394.r2098742235@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.r2098742235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1627487107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -151,8 +159,8 @@ let
>        # containerInit and stage2 have to handle this as well.
>        exec ${config.systemd.package}/bin/systemd-nspawn \
>          --keep-unit \
> -        -M "$INSTANCE" -D "$root" $extraFlags \
> -        $EXTRA_NSPAWN_FLAGS \
> +        -M "$INSTANCE" -D "$root" "$extraFlags" \
> +        "$EXTRA_NSPAWN_FLAGS" \

Since extra flags is a string here, this will work. Normally, especially in stdenv, extraFlags is an array, which would mean we would mess with quoting here.
