From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 22:13:37 +0000
Message-ID: <406531.rc2089836247@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2087680236@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2087680236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2089836247
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cusparselt/extension.nix b/pkgs/development/cuda-modules/cusparselt/extension.nix
> @@ -54,17 +50,12 @@ let
> [...]
> -  redistArch = flags.getRedistArch hostPlatform.system;
>    # platformIsSupported :: Manifests -> Boolean
>    platformIsSupported =
>      { feature, redistrib, ... }:
>      (attrsets.attrByPath [
>        pname
> -      redistArch
> +      redistSystem

`nixSystem` refers (through some number of steps) to the `system` (or `hostPlatform.system`) value given when importing Nixpkgs -- I chose that name to make it clear that it's the `system` value (`stdenv.hostPlatform.system`) coming from Nix/Nixpkgs.

I guess I mean to say I'd really prefer with stick with `System` as a suffix -- it makes sense in my head since `nix` and `redist` in `nixSystem` and `redistSystem` both function as qualifying nouns, modifying `System`. Put another way, I read `systemNvidia` in the same uncomfortable way I would read `soup chicken` -- it feels backwards.

I'd be okay with using `nvidiaSystem` instead of `redistSystem`, as that's probably more descriptive.
