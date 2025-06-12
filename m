From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 12 Jun 2025 14:11:01 +0000
Message-ID: <416148.rc2142878713@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2142878713
X-GitHub-Login: SigmaSquadron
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

Does this mean that this configuration file may be altered during runtime by Pangolin? If so, can its location be changed?
