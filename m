From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Wed, 20 Dec 2023 13:23:48 +0000
Message-ID: <275281.rc1432710375@nixpkgs.nixlore.dev>
In-Reply-To: <275281.patch.3c4ddf82842a@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.patch.3c4ddf82842a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1432710375
X-GitHub-Login: doronbehar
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

Would it be possible to be able to configure the group and user of the service? This is supported by upstream so it seems:

https://jcorporation.github.io/myMPD/running#systemd-usage
