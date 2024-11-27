From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 27 Nov 2024 12:05:20 +0000
Message-ID: <332699.rc1860543687@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1848800228@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1848800228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1860543687
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/taler/common.nix b/nixos/modules/services/finance/taler/common.nix
> @@ -0,0 +1,117 @@
> [...]
> +          ReadWritePaths = [ runtimeDir ];
> +          Restart = "always";
> +          RestartSec = "10s";
> +        };
> +        requires = [ "taler-${talerComponent}-dbinit.service" ];
> +        after = [ "taler-${talerComponent}-dbinit.service" ];
> +        wantedBy = [ "multi-user.target" ]; # TODO slice?
> +      }))

I've changed it so the main config uses the generated components configs instead of the `/etc/` paths,, so any changes to the components will change the main config, effectively causing the services to restart.
