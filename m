From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 15 Jul 2024 21:50:35 +0000
Message-ID: <326623.rc1678435470@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1676325712@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1676325712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1678435470
X-GitHub-Login: CertainLach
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

> That's why package install/update is the best place to do this call; not at runtime with a VPN session start.

Unfortunately, there is no package installation step in nixos, however the whole OS configuration is declarative.

Probably it would be best the to directly generate those config files based on system configuration values?
journald is kinda mandatory in nixos, and only remaining (for now) config value is resolvd support, which users won't be toggling frequently. If we store those configs in `/etc`, then we get to declaratively define configuration inside (Using `environment.etc."openvpn3/netconf.json"` option).
One caveat is that it might be possible that `openvpn3` package gets updated, and then some users might experience crash due to outdated config files, but it is possible to write NixOS test to catch those issues.
