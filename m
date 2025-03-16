From: "dje4321" <dje4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fprintd: add elanmoc2 support
Date: Sun, 16 Mar 2025 05:55:52 +0000
Message-ID: <363609.rc1997492962@nixpkgs.nixlore.dev>
In-Reply-To: <363609.patch.780f2002ebe8@nixpkgs.nixlore.dev>
References: <363609@nixpkgs.nixlore.dev> <363609.patch.780f2002ebe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363609#discussion_r1997492962
X-GitHub-Login: dje4321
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

An overlay here is almost certainly the wrong choice. The only examples of overlays I can find within nixpkgs are usage in tests to fake system environments. 

The standard approach would be adding an `elanmoc2` package and having the option simply replace the libfprint package used by fprintd
