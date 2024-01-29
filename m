From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 13:18:09 +0000
Message-ID: <283768.rc1469580025@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469580025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix
> @@ -0,0 +1,787 @@
> [...]
> +    })
> +    (lib.mkIf (cfg.webserver.type == "caddy") {
> +      services.caddy.enable = true;
> +      networking.firewall.allowedTCPPorts = lib.optionals cfg.webserver.openFirewall [ 80 443 ];
> +      systemd.services.caddy.serviceConfig.AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> +
> +      systemd.services.netmaker.after = [ "caddy.service" ];
> +      systemd.services.netmaker.requires = [ "caddy.service" ];

```suggestion
      systemd.services.netmaker = {
        after = [ "caddy.service" ];
      	requires = [ "caddy.service" ];
      }:
```
