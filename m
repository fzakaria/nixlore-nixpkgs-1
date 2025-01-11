From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 11 Jan 2025 12:36:51 +0000
Message-ID: <303849.rc1912009713@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1911977047@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1911977047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1912009713
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -176,155 +176,104 @@ let
> [...]
> +    });
> +    # This is only cross when we are already cross, otherwise local.
> +    # For the case of "native cross", i.e. pkgsCross.gnu64 on a x86_64-linux system, we need to adjust **both**
> +    # localSystem **and** crossSystem, otherwise they're out of sync.
> +    mkHybridPkgs = name: hybridAttrs: mkPkgs name (prevArgs: let
> +        newSystem = (lib.systems.systemToAttrs (lib.defaultTo prevArgs.localSystem prevArgs.crossSystem or null)) // hybridAttrs;
> +      in lib.optionalAttrs (stdenv.hostPlatform == stdenv.buildPlatform) { localSystem = newSystem; }
> +      // lib.optionalAttrs (prevArgs ? crossSystem) { crossSystem = newSystem; }

Removed the `prevArgs ? crossSystem` check.
