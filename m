From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 13:22:03 +0000
Message-ID: <312268.rc1609946641@nixpkgs.nixlore.dev>
In-Reply-To: <312268.rc1609463577@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev> <312268.rc1609463577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#discussion_r1609946641
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -177,7 +177,21 @@ in {
>        };
>      };
>  
> -    programs.steam.extraPackages = config.fonts.packages;
> +    programs.steam.extraPackages = config.fonts.packages ++ (

Those two can be added unconditonally then, as libkrb5 is already in the closure, and keyutils is tiny. 

The real issue here is that Steam messes with `LD_LIBRARY_PATH`, which breaks our library resolution, because LD_LIBRARY_PATH is preferred over `DT_RUNPATH`. This works out well enough for gamescope, but not for Xwayland, which gamescope tries to spawn. Steam tries to prevent it by putting /usr/lib on `LD_LIBRARY_PATH` so on normal distros distro libraries are picked _first_, but we're not quite a normal distro.

We already have a workaround for that here: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/games/steam/fhsenv.nix#L197

So it's probably fine to just add to that (with a comment noting why it was done, preferably in a separate PR).

For fonts, it's very likely we just need to enable `fonts.fontconfig.cache32Bit` and Steam will work automagically with system fonts.
