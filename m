From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 15 Jul 2024 09:40:09 +0000
Message-ID: <326623.rc1677561971@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1676325712@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1676325712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1677561971
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -1,43 +1,42 @@
> [...]
> -      cfg.package
> -    ];
> -  };
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.packages = [ cfg.package ];
>  
> +    system.activationScripts.openvpn3-admin-init-config = ''

Thanks a lot for your detailed answer!

In this case, I would currently stick to the approach in which the config is re-created (`--force`) on `nixos-rebuild` since it will allow it to pick changes in things like `resolved` (it can be changed via NixOS config). If any user-configurable options will appear in the future, it will probably be possible to expose them via module configuration.

In this case, would you please take a look at the corresponding systemd service in `nixos/modules/programs/openvpn3.nix` (permalink for the current commit):

https://github.com/NixOS/nixpkgs/blob/08d153fb197741c90f93be53510d6f863f9e2f94/nixos/modules/programs/openvpn3.nix#L40-L54

It does not currently work https://cdn2.tgramsearch.com/images/3/2/329cb400773f4a0f0c0e64fa29bda178.jpg but I am working on it, so if there are any advice on it then it would be appreciated.

AFAIKS, being a soft dependency of `openvpn3-session@.service` is not right (it does not get activated when needed) so I am thinking on a better trigger for it.
