From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Wed, 27 Aug 2025 07:34:16 +0000
Message-ID: <351516.c3227120610@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-3227120610
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just re-explaining all from above:
> 
> 1. Nixpkgs' gamescope doesn't like `LD_PRELOAD` with Steam Runtime's libraries. You can bypass this with something like:
>   ```
>   env -u LD_PRELOAD /run/current-system/sw/bin/gamescope -- env LD_PRELOAD="$LD_PRELOAD" %command%
>   ```
> 2. Inside the Steam Runtime, it won't have binaries from `/run/wrappers` in `PATH`.

This is no longer true due to https://github.com/NixOS/nixpkgs/pull/351928. These workarounds are no longer necessary, gamescope should work out of the box.

The niceness thing is still true, though this can be fixed with a setuid bubblewrap; Theoretically, [the steam module does this](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/programs/steam.nix#L85), someone needs to dig into why it's not working.

If gamescope isn't launching for you at all, even without the nice capability config, something else is wrong, and may reach from outdated nixpkgs to driver issues. You should probably open a separate issue and/or ask on the NixOS discourse/matrix for help debugging.
