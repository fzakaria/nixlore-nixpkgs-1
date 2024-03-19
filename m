From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-hyprland: init at 0-unstable-2024-07-24; nixos/iio-hyprland: init module
Date: Tue, 19 Mar 2024 13:42:38 +0000
Message-ID: <296607.rc1530393748@nixpkgs.nixlore.dev>
In-Reply-To: <296607.patch.228660743ac1@nixpkgs.nixlore.dev>
References: <296607@nixpkgs.nixlore.dev> <296607.patch.228660743ac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296607#discussion_r1530393748
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/iio-hyprland.nix b/nixos/modules/programs/iio-hyprland.nix
> @@ -0,0 +1,23 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf config.programs.iio-hyprland.enable {
> +    hardware.sensor.iio.enable = lib.mkDefault true;
> +
> +    environment.systemPackages = with pkgs; [ iio-hyprland ];
> +  };

```suggestion
  };

  meta.maintainers = with maintainers; [ yusuf-duran ];
```
New modules require `meta.maintainers`
