From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.kmonad: unbreak
Date: Thu, 16 Nov 2023 17:36:45 +0000
Message-ID: <267450.rc1396104489@nixpkgs.nixlore.dev>
In-Reply-To: <267450.rc1394830448@nixpkgs.nixlore.dev>
References: <267450@nixpkgs.nixlore.dev> <267450.rc1394830448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267450#discussion_r1396104489
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2691,4 +2691,9 @@ self: super: {
>    sdl2-gfx = overrideCabal { __propagatePkgConfigDepends = false; } super.sdl2-gfx;
>    sdl2-ttf = overrideCabal { __onlyPropagateKnownPkgConfigModules = true; } super.sdl2-ttf;
>  
> +  # Needs git for compile-time insertion of commit hash into --version string.
> +  kmonad = overrideCabal (drv: {
> +    libraryToolDepends = (drv.libraryToolDepends or []) ++ [pkgs.git];

It does provide the version, but it does not provide the commit hash. KMonad was on version 0.4.1 for a long time, so people compiled from HEAD; knowing the exact commit has turned out to be very useful for troubleshooting
