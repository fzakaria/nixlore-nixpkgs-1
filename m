From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Wed, 20 Dec 2023 18:51:16 +0000
Message-ID: <275281.rc1433072281@nixpkgs.nixlore.dev>
In-Reply-To: <275281.rc1432713161@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.rc1432713161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1433072281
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

In the first version of this service, I actually used the classic method of `user`, `group` which did make it possible to configure these two paths; however I ended up using `DynamicUser` because it feels leaner.

I didn't add `systemd.tmpfiles` since we are using a dynamic user, so I don't know what values to provide to `user` and `group`.
