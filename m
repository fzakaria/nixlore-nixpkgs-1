From: "greaka" <greaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: add setting
Date: Mon, 22 Apr 2024 08:09:11 +0000
Message-ID: <292074.rc1574314881@nixpkgs.nixlore.dev>
In-Reply-To: <292074.rc1573823091@nixpkgs.nixlore.dev>
References: <292074@nixpkgs.nixlore.dev> <292074.rc1573823091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292074#discussion_r1574314881
X-GitHub-Login: greaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -233,7 +242,7 @@ in
>          ''
>          + concatStrings (flip mapAttrsToList cfg.interface (name: i:
>            optionalString (i != null) ''
> -            echo "$delim \"${name}_addr\": \"$(getAddr "${i}")\"" >> /etc/consul-addrs.json
> +            echo "$delim \"${name}_addr\": \"${prefix name}$(getAddr "${i}")\"" >> /etc/consul-addrs.json

It's easy to lock yourself out when doing so. `client` is the only prefix that can be set and is missing from the config and you do not want to forget localhost as a value in there.

Another reason why I proposed this change is that there is a bash script to fetch interface binds. That cannot be replicated using pure nix and json.
