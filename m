From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fprintd: add elanmoc2 support
Date: Mon, 17 Mar 2025 22:31:11 +0000
Message-ID: <363609.rc1999768363@nixpkgs.nixlore.dev>
In-Reply-To: <363609.rc1997492962@nixpkgs.nixlore.dev>
References: <363609@nixpkgs.nixlore.dev> <363609.rc1997492962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363609#discussion_r1999768363
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -56,6 +76,8 @@ in
>        FP_TOD_DRIVERS_DIR = "${cfg.tod.driver}${cfg.tod.driver.driverPath}";
>      };
>  
> -  };
> +    # Apply overlay if elanmoc2 is enabled
> +    nixpkgs.overlays = lib.mkIf cfg.elanmoc2.enable [ myOverlay ];

Now that you have mentioned this, I also think that this would be a good idea.
