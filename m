From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 08 Aug 2025 14:26:35 +0000
Message-ID: <416148.rc2263142768@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2262831832@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2262831832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2263142768
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,532 @@
> [...]
> +          http = {
> +            endpoint = "http://localhost:${toString finalSettings.server.internal_port}/api/v1/traefik-config";
> +            pollInterval = "5s";
> +          };
> +        };
> +        experimental.plugins.badger = {
> +          moduleName = "github.com/fosrl/badger";
> +          version = "v1.1.0";

I'd love it if this could be sourced from the Nix store instead of downloaded by traefik during runtime. I'm not sure how possible that is, though, and it may require changes to the Traefik module.
