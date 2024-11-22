From: "SnakeOPM" <SnakeOPM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret: extra features
Date: Fri, 22 Nov 2024 00:06:09 +0000
Message-ID: <356339.rc1853104012@nixpkgs.nixlore.dev>
In-Reply-To: <356339.patch.3890e029e310@nixpkgs.nixlore.dev>
References: <356339@nixpkgs.nixlore.dev> <356339.patch.3890e029e310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356339#discussion_r1853104012
X-GitHub-Login: SnakeOPM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
> @@ -96,34 +98,79 @@ in
> [...]
>              message = "You have to specify zapret parameters. See the params option's description.";
>            }
> +          {
> +            assertion = cfg.udpSupport -> (builtins.length cfg.udpPorts) != 0;
> +            message = "You have to specify UDP ports or disable UDP support.";
> +          }
> +          {
> +            assertions = !cfg.configureFirewall || !config.networking.nftables.enable;

I think you got a typo here, so it produces "error: attribute 'assertion' missing", change it please
