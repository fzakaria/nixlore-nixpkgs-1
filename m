From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 14 Jun 2025 14:23:13 +0000
Message-ID: <416148.rc2146958936@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2142878713@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2142878713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2146958936
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,362 @@
> [...]
> +          dashboard = true;
> +        };
> +        providers = {
> +          http = {
> +            endpoint = "http://localhost:${builtins.toString cfg.internalPort}/api/v1/traefik-config";
> +            pollInterval = "5s";
> +          };
> +          file.filename = "/etc/traefik/dynamic_config.yml";

looks like it can be safely removed from the config
