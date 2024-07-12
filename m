From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Fri, 12 Jul 2024 18:40:36 +0000
Message-ID: <326623.rc1676332762@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1676325712@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1676325712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1676332762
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

> Shouldn't it be moved to ExecStartPre?

Sounds right, I will try doing this.

> Or maybe user should call config initialization by themselves?

I don't think so: without this step `openvpn3` will not work if, for instance, `systemd-resolved` is enabled, but I would expect it to observe the change in the configuration.
