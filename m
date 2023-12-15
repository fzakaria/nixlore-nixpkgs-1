From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Fri, 15 Dec 2023 03:27:40 +0000
Message-ID: <274319.c1857213542@nixpkgs.nixlore.dev>
In-Reply-To: <274319@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#issuecomment-1857213542
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that `meta.platform` should list all of the platforms the package potentially could support, and that we prefer it to be static. It is also sufficient to set `badPlatforms` to affect `meta.unsupported`:
> 
> ```
> nix-repl> (runCommand "" { meta.badPlatforms = [builtins.currentSystem]; } "").meta.unsupported
> true
> ```
> 
> I don't think we need to specify `badPlatforms` for source-provisioned packages, given that their dependencies' `outPaths` do not throw (well, except for the broken/unsupported errors). I didn't validate this however

Ah, yes I agree. I've switched to using `brokenConditions` for unrecognized or unsupported platforms (in the code this is the different between `redistArch` being `null` and `src` being set to `null`): https://github.com/NixOS/nixpkgs/blob/4c27877794122e7300f5cea588aa50c60c31b210/pkgs/development/cuda-modules/generic-builders/manifest.nix#L112-L117

`getNixSystem` has changed so it now returns `aarch64-linux` regardless of what we're targeting. Here's the old code:

https://github.com/NixOS/nixpkgs/blob/c7530f3499c5ae0a6ddbe8b02807e58d47addc32/pkgs/development/cuda-modules/flags.nix#L148-L166

And here's the new code:

https://github.com/NixOS/nixpkgs/blob/4c27877794122e7300f5cea588aa50c60c31b210/pkgs/development/cuda-modules/flags.nix#L145-L156

As a result, we can now see platforms for packages which aren't available on the current host (previously this would return the empty list when evaluated on `x86_64-linux`:

```console
$ nix eval --impure .#cudaPackages.cuda_compat.meta.platforms
[ "aarch64-linux" ]
```
