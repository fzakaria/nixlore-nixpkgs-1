From: "postgnostic" <postgnostic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-hyprland: init at 0-unstable-2024-07-24; nixos/iio-hyprland: init module
Date: Wed, 20 Mar 2024 20:39:35 +0000
Message-ID: <296607.rc1532824162@nixpkgs.nixlore.dev>
In-Reply-To: <296607.rc1530503129@nixpkgs.nixlore.dev>
References: <296607@nixpkgs.nixlore.dev> <296607.rc1530503129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296607#discussion_r1532824162
X-GitHub-Login: postgnostic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/iio-hyprland.nix b/nixos/modules/programs/iio-hyprland.nix
> @@ -0,0 +1,23 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +      };
> +    };
> +  };
> +
> +  config = mkIf config.programs.iio-hyprland.enable {
> +    hardware.sensor.iio.enable = lib.mkDefault true;

I have removed the `with lib;` instead and (hopefully) added `lib.` wherever it is needed instead.
