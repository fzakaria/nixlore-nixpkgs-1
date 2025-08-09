From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 09 Aug 2025 08:27:48 +0000
Message-ID: <416148.rc2264603392@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2258860395@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2258860395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2264603392
X-GitHub-Login: jackrosenberg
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

Sure, i'll change it to the existing infra.
