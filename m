From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Wed, 14 Feb 2024 14:59:33 +0000
Message-ID: <287236.rc1489620688@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1489620688
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,480 @@
> [...]
> -            config.environment = builtins.mapAttrs (_: mkDefault) {
> -              NB_CONFIG = "/var/lib/${config.stateDir}/config.json";
> -              NB_LOG_FILE = "console";
> -              NB_WIREGUARD_PORT = builtins.toString config.port;
> -              NB_INTERFACE_NAME = name;
> -              NB_DAEMON_ADDR = "unix:///var/run/${config.stateDir}/sock";
> +            config.environment = {
> +              NB_CONFIG = "/etc/${config.name}/config.json";

It's not really a config, it's a [state](https://github.com/netbirdio/netbird/issues/430) file. State should be in `/var/lib`
