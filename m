From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.kmonad: unbreak
Date: Thu, 16 Nov 2023 06:36:00 +0000
Message-ID: <267450.rc1395212563@nixpkgs.nixlore.dev>
In-Reply-To: <267450.rc1394830448@nixpkgs.nixlore.dev>
References: <267450@nixpkgs.nixlore.dev> <267450.rc1394830448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267450#discussion_r1395212563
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

Yes—well, sort of. In case of a non-zero exit code (e.g., when `.git` is not present in the project root) kmonad just outputs an empty string (c.f. [here](https://github.com/kmonad/kmonad/blob/master/src/KMonad/Args/TH.hs#L22)). The problem with `git`-the-program not being present is that `readProcessWithExitCode` will return an exception in those cases.

I guess the template Haskell could be a little bit smarter, either checking for the presence of the `git` executable, or the `.git` directory in the project root, and bailing out sooner when either is not found. That's something for 0.4.3, I guess :)
