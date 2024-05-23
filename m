From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add protontricks submodule
Date: Thu, 23 May 2024 10:47:11 +0000
Message-ID: <309585.rc1611456387@nixpkgs.nixlore.dev>
In-Reply-To: <309585.patch.fcaec6bdf72d@nixpkgs.nixlore.dev>
References: <309585@nixpkgs.nixlore.dev> <309585.patch.fcaec6bdf72d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309585#discussion_r1611456387
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -20,6 +22,11 @@ let
>        Exec=${steam-gamescope}/bin/steam-gamescope
>        Type=Application
>      '').overrideAttrs (_: { passthru.providedSessions = [ "steam" ]; });
> +
> +  protontricks = cfg.protontricks.package.overrideAttrs (prev: {
> +    makeWrapperArgs = prev.makeWrapperArgs ++
> +      (lib.optional (cfg.extraCompatPackages != [ ]) "--set STEAM_EXTRA_COMPAT_TOOLS_PATHS ${extraCompatPaths}");
> +  });

It'd be better if protontricks provided a proper override option for this. `overrideAttrs` isn't really a stable interface.
