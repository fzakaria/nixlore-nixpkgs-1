From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Tue, 08 Oct 2024 09:56:07 +0000
Message-ID: <311394.rc1791576711@nixpkgs.nixlore.dev>
In-Reply-To: <311394.rc1627483529@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.rc1627483529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1791576711
X-GitHub-Login: r-vdp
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

This was pulled out of this PR.
