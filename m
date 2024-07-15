From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 15 Jul 2024 09:21:11 +0000
Message-ID: <326623.rc1677537608@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1676325712@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1676325712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1677537608
X-GitHub-Login: dsommers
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

There are currently 2 config files in `/var/lib/openvpn3`.  The `netcfg.json` and `log-service.json` files; which are used by the `openvpn3-service-netcfg` and `openvpn3-service-log` services. But it may come more config files in later releases.

These config files are normally to be modified by `openvpn3-admin` via the `log-service` and `netcfg-service` "commands".

The `openvpn3-admin init-config` will by default not modify any configuration files, unless `--write-configs` is provided.  But it will never overwrite any existing configuration settings unless `--force ` is provided.  It is therefore safe to run `openvpn3-admin init-config --write-configs` during the install phase.  For fresh installs, the system will be probed for what is considered to be the best settings for OpenVPN 3 Linux.  For version updates, the existing configs will normally not change existing settings.

In the future, the `openvpn3-admin init-config --write-configs` may upgrade existing configuration files if needed (if settings changes names, values or "types"), but the main goal will be to try to preserve the existing behaviour as far as possible.  To overwrite existing settings with a potentially different behaviour should require `--force`.
