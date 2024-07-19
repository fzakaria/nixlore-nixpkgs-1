From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Fri, 19 Jul 2024 23:53:51 +0000
Message-ID: <326623.rc1685158811@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1676325712@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1676325712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1685158811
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

Thanks a lot for your feedback! I've implemented this logic in the module: now the configurations are written to `/etc` at the right moment and are modifiable via module configuration.

Now marking the PR as ready for review
