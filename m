From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Fri, 07 Jun 2024 08:40:19 +0000
Message-ID: <311394.rc1630854127@nixpkgs.nixlore.dev>
In-Reply-To: <311394.rc1627487107@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.rc1627487107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1630854127
X-GitHub-Login: r-vdp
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

So there's nothing to be done here? Would you do this differently?

For an array, I guess you'd want to do `"${extraFlags[@]}"` instead, but then we'd need to test first whether the variable is an array or a string and act accordingly. I'm not sure that that's needed here currently?
