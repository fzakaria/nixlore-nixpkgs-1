From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Tue, 22 Jul 2025 22:21:31 +0000
Message-ID: <416148.rc2223936437@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2223936437
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,593 @@
> [...]
> +              "--remoteConfig=http://localhost:${builtins.toString finalSettings.server.internal_port}/api/v1/gerbil/get-config"
> +              "--reportBandwidthTo=http://localhost:${builtins.toString finalSettings.server.internal_port}/api/v1/gerbil/receive-bandwidth"
> +            ];
> +          };
> +        };
> +        # make sure traefik places plugins in local dir instead of /
> +        traefik.serviceConfig = {
> +          EnvironmentFile = cfg.traefikEnvironmentFile;

Please use the exposed `services.traefik.environmentFiles` option.
