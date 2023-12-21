From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Thu, 21 Dec 2023 13:46:50 +0000
Message-ID: <275281.rc1434098427@nixpkgs.nixlore.dev>
In-Reply-To: <275281.rc1432713161@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.rc1432713161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1434098427
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    systemd.services.mympd = {
> +      description = "MyMPD Server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = with lib; ''
> +        config_dir="/var/lib/mympd/config"
> +        mkdir -p "$config_dir"

@pbsds , what's your take on this? Should we use DynamicUser or user-configurable user/group?
I could do either of them, IMHO since i already had it implemented.
