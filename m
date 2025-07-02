From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: init
Date: Wed, 02 Jul 2025 12:34:02 +0000
Message-ID: <414337.rc2179938456@nixpkgs.nixlore.dev>
In-Reply-To: <414337.rc2175589213@nixpkgs.nixlore.dev>
References: <414337@nixpkgs.nixlore.dev> <414337.rc2175589213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414337#discussion_r2179938456
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -0,0 +1,161 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    assertions = [

I was told explicitly that `nullOr path` is the correct type here, since users will understand better what they need to change if they get `services.newt.environmentFile must be provided when Newt is enabled`, rather than a general typeerror. Does the efficiency differ that much?
