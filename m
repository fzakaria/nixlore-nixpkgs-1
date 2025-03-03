From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lact: init module
Date: Mon, 03 Mar 2025 00:03:45 +0000
Message-ID: <338059.rc1976754112@nixpkgs.nixlore.dev>
In-Reply-To: <338059.patch.2685904c8825@nixpkgs.nixlore.dev>
References: <338059@nixpkgs.nixlore.dev> <338059.patch.2685904c8825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338059#discussion_r1976754112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
> @@ -0,0 +1,112 @@
> [...]
> +          assertion = (cfg.settings != { }) != (cfg.configFile != null);
> +          message = "The `settings` and `configFile` options are mutually exclusive.";
> +        }
> +      ];
> +
> +      environment.etc."lact/config.yaml".source = configFile;
> +
> +      # Copied from https://github.com/ilya-zlobintsev/LACT/blob/master/res/lactd.service

We can also base off this file and generate our as a dropin but it seems like there is not to much to copy save us from copying over.
