From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sun, 21 Sep 2025 08:31:30 +0000
Message-ID: <416148.rc2366099138@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2366099138
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,536 @@
> [...]
> +              "--reachableAt=http://localhost:${toString cfg.gerbilPort}"
> +              "--generateAndSaveKeyTo=${toString cfg.dataDir}/config/key"
> +              "--remoteConfig=http://localhost:${toString finalSettings.server.internal_port}/api/v1/gerbil/get-config"
> +            ];
> +          };
> +        };
> +        # make sure traefik places plugins in local dir instead of /
> +        traefik.serviceConfig.WorkingDirectory = "${cfg.dataDir}/config/traefik";

Wasn't this added to the Traefik module already?
