From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsLinux: set crossSystem instead of localSystem
Date: Thu, 06 Jun 2024 15:49:10 +0000
Message-ID: <317651.rc1629785823@nixpkgs.nixlore.dev>
In-Reply-To: <317651.patch.f58717bb0b6a@nixpkgs.nixlore.dev>
References: <317651@nixpkgs.nixlore.dev> <317651.patch.f58717bb0b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317651#discussion_r1629785823
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -249,7 +249,7 @@ let
>        if stdenv.hostPlatform.isLinux
>        then self
>        else nixpkgsFun {
> -        localSystem = lib.systems.elaborate "${stdenv.hostPlatform.parsed.cpu.name}-linux";
> +        crossSystem = lib.systems.elaborate "${stdenv.hostPlatform.parsed.cpu.name}-linux";

This is _meant_ to be a natively built Linux package set, ie a non-cross build that's potentially done on a different machine. Do you think we _non-cross_ would be a clearer description than _natively built_ in the doc above?
Note that the "machine" is easy to set up with for example [`linux-builder`](https://daiderd.com/nix-darwin/manual/#opt-nix.linux-builder.enable).

By changing to cross compilation, we make the user experience worse and increase cost.
- Cross compilation, despite how well it works in Nixpkgs, does not permit tests to be run in package builds
- We don't have a cache for darwin->linux cross builds, afaik. These builds would be unnecessary extra builds, costing compute and cache storage (ofborg, hydra, cache.nixos.org, etc)

Also note that if you're in a team using a mix of Linux and Darwin and you're doing deployment with cross builds, your performing unnecessary redeployments depending on who's initiating it, causing unnecessary disruptions as system services are "updated" to an equivalent package on a different store path. You could solve this by deploying from dedicated infrastructure, but then you might as well use that for remote builds as well.
More importantly though, non-cross builds are more likely to work.
All in all, non-cross deployments are simpler and more robust, so I would not default to cross compilation anywhere, including here.

Perhaps your goal could be achieved by adding `pkgsLinuxCross`, but then I still wouldn't make the test framework use that for the reasons above.
