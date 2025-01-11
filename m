From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 11 Jan 2025 12:31:50 +0000
Message-ID: <303849.rc1912004129@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1911977047@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1911977047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1912004129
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

TLDR: This seemed to work fine, but the specific check of `prevArgs ? crossSystem` still seems to be left-over and not needed. I can add crossSystem unconditionally here, at least that's what the test results suggest - and also my reasoning below.

---

So `mkHybridPkgs` does the following:
- If we're already cross, i.e. build and host already differ, then we need to treat the new arguments for the host system, only, thus pass them to crossSystem only.
- If we're not cross, yet, i.e. build and host are the same, then we'd like to modify the build system instead, thus pass to localSystem.

There are two native / non-cross cases:
- prevArgs.localSystem is set, prevArgs.crossSystem is not: In this case, only localSystem will be set. :heavy_check_mark: 
- prevArgs.localSystem and prevArgs.crossSystem are both set and result in the same platforms: In this case both conditions apply and both localSystem and crossSystem will be set to newSystem. :heavy_check_mark: 

There is one cross case:
- prevArgs.localSystem and prevArgs.crossSystem are both set and the platforms differ: In this case only the second condition applies, so only crossSystem is set. :heavy_check_mark: 

The last possible case is an invalid case that should error out earlier already: Not setting localSystem, but setting crossSystem instead. So we don't need to consider that one.

I don't see a bug here, I think it behaves exactly as you want it to.

> By differentiating on the presence of `crossSystem`,

We are not differentiating "cross or not" on the presence of `crossSystem`, but on the check one line above, where we compare both platforms.

Basically, with the `prevArgs ? crossSystem` check only preserve the property of "did you pass crossSystem with the same values or not pass it at all?". But as you say, those cases should be (and are) indistinguishable - so we can just pass crossSystem all the time.
