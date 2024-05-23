From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add protontricks submodule
Date: Thu, 23 May 2024 15:39:55 +0000
Message-ID: <309585.rc1611926745@nixpkgs.nixlore.dev>
In-Reply-To: <309585.rc1611456387@nixpkgs.nixlore.dev>
References: <309585@nixpkgs.nixlore.dev> <309585.rc1611456387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309585#discussion_r1611926745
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

Yup that's precisely it. You'd basically define an API that's quite a bit more stable than overrideAttrs.
