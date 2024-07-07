From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Sun, 07 Jul 2024 12:40:18 +0000
Message-ID: <324894.rc1667685654@nixpkgs.nixlore.dev>
In-Reply-To: <324894.patch.c9c14f86dbd8@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.patch.c9c14f86dbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1667685654
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/flaresolverr.nix b/nixos/modules/services/misc/flaresolverr.nix
> @@ -0,0 +1,50 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment = {
> +        HOME = "/run/flaresolverr";
> +      };
> +
> +      serviceConfig = {

i [found](https://github.com/FlareSolverr/FlareSolverr/blob/805a34c9d621cf39c04ca799a5df26ac85dcfd56/flaresolverr.service) a `systemd` service by upstream which included `TimeoutStopSec=30` and `RestartSec=5`

given what this software does i think those probably make sense to include here too
