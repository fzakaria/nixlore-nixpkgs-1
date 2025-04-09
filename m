From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: substitue /usr/share with /run/current-system/sw/share
Date: Wed, 09 Apr 2025 04:09:45 +0000
Message-ID: <397209.rc2034406029@nixpkgs.nixlore.dev>
In-Reply-To: <397209.rc2034368521@nixpkgs.nixlore.dev>
References: <397209@nixpkgs.nixlore.dev> <397209.rc2034368521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397209#discussion_r2034406029
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
> @@ -20,6 +21,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-4b4laUXTnAbdngLVh8/dD144m9QrGReSEjRZoNR6Iks=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace config/src/lib.rs data/v1/all src/wallpaper.rs \
> +      --replace-fail '/usr/share' '/run/current-system/sw/share'

The [`cosmic-wallpapers`](https://github.com/pop-os/cosmic-wallpapers/blob/master/original/orion_nebula_nasa_heic0601a.jpg) package provides it.

> This will not work with non NixOS distros at all, I hope we will find a different solution.

Good catch, I've been too involved in making it work on NixOS that I forgot `/run/current-system` doesn't exist for non-NixOS distributions. I'll see what I can do.

For example, it's better to substitute `/usr` with `${pkgs.cosmic-wallpapers}` for the default wallpaper. But I'm not sure if there's really a solution for other paths that COSMIC performs a "lookup" for.

Maybe those are better patched upstream? I'm not sure.
