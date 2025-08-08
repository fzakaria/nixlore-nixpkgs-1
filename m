From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 08 Aug 2025 05:48:38 +0000
Message-ID: <416148.rc2261993190@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2258860395@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2258860395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2261993190
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,532 @@
> [...]
> +              "--remoteConfig=http://localhost:${toString finalSettings.server.internal_port}/api/v1/gerbil/get-config"
> +              "--reportBandwidthTo=http://localhost:${toString finalSettings.server.internal_port}/api/v1/gerbil/receive-bandwidth"
> +            ];
> +          };
> +        };
> +        # make sure traefik places plugins in local dir instead of /
> +        traefik.serviceConfig = {
> +          EnvironmentFile = cfg.traefikEnvironmentFile;

Yes. You'll get an error if both services.pangolin.environmentFile and services.traefik.environmentFiles are set.

Unless the systemd module is evaluated in some funny way? Regardless, it doesn't matter: we shouldn't duplicate the systems present on other modules.
