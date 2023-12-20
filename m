From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Wed, 20 Dec 2023 19:22:00 +0000
Message-ID: <275281.rc1433097356@nixpkgs.nixlore.dev>
In-Reply-To: <275281.rc1432710375@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.rc1432710375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1433097356
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
> @@ -0,0 +1,83 @@
> [...]
> +        config_dir="/var/lib/mympd/config"
> +        mkdir -p "$config_dir"
> +
> +        ${concatStringsSep "\n" (mapAttrsToList (name: value: ''
> +        echo -n "${if isBool value then boolToString value else toString value}" > "$config_dir/${name}"
> +        '') cfg.config)}
> +      '';
> +      serviceConfig = {

@doronbehar , I don't personally find this useful (yet) but we can surely add it.

This actually made me find the upstream service configuration (https://github.com/jcorporation/myMPD/blob/master/contrib/initscripts/mympd.service.in), which is really nice because it has some systemd security features that I need to add.
