From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: init
Date: Tue, 19 Mar 2024 23:56:02 +0000
Message-ID: <294923.rc1531287065@nixpkgs.nixlore.dev>
In-Reply-To: <294923.rc1527634742@nixpkgs.nixlore.dev>
References: <294923@nixpkgs.nixlore.dev> <294923.rc1527634742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294923#discussion_r1531287065
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -0,0 +1,96 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = {
> +    warnings =
> +      if (!(cfg.clean.enable -> !config.nix.gc.automatic)) then [

I don't think we need to arbitrarily block settings if they don't _actually_ conflict. Warning seems better IMO.
