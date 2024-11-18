From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/obs-studio: nullable package
Date: Mon, 18 Nov 2024 16:34:05 +0000
Message-ID: <356845.rc1846910319@nixpkgs.nixlore.dev>
In-Reply-To: <356845.rc1845952528@nixpkgs.nixlore.dev>
References: <356845@nixpkgs.nixlore.dev> <356845.rc1845952528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356845#discussion_r1846910319
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/obs-studio.nix b/nixos/modules/programs/obs-studio.nix
> @@ -39,11 +42,16 @@ in
> [...]
>      };
>  
> -    environment.systemPackages = [ cfg.finalPackage ];
> +    programs.obs-studio.finalPackage = lib.mapNullable (
> +      obs-studio: pkgs.wrapOBS.override { inherit obs-studio; } { plugins = cfg.plugins; }
> +    ) cfg.package;
> +
> +    environment.systemPackages = if cfg.finalPackage != null then [ cfg.finalPackage ] else [ ];

thanks!
