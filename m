From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 11 Jan 2025 11:47:59 +0000
Message-ID: <303849.rc1911977047@nixpkgs.nixlore.dev>
In-Reply-To: <303849.patch.2acca93befe5@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.patch.2acca93befe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1911977047
X-GitHub-Login: roberth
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

Cross-ness is not an intrinsic, but derived property of a build+host configuration.
By differentiating on the presence of `crossSystem`, we're extending the configuration space from build+host to build+host+cross, which complicates the interface and/or user interface of Nixpkgs as a function.

Concretely, a configuration where the `localSystem` and `crossSystem` are identical values should be indistinguishable from a configuration where only `localSystem` was passed.
I believe this is currently not entirely the case, which is a bug.

This particularly line with expression `prevArgs?crossSystem` seems either affected by or prone to that bug.
