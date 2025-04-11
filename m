From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-workspaces-epoch: substitute fallback background path
Date: Fri, 11 Apr 2025 04:49:08 +0000
Message-ID: <397783.rc2038793008@nixpkgs.nixlore.dev>
In-Reply-To: <397783.rc2038318090@nixpkgs.nixlore.dev>
References: <397783@nixpkgs.nixlore.dev> <397783.rc2038318090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397783#discussion_r2038793008
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
> @@ -23,6 +24,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-3jivE0EaSddPxMYn9DDaYUMafPf60XeCwVeQegbt++c=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace src/view/mod.rs \
> +      --replace-fail '/usr/share/backgrounds/pop/kate-hazen-COSMIC-desktop-wallpaper.png' "${cosmic-wallpapers}/share/backgrounds/cosmic/orion_nebula_nasa_heic0601a.jpg"

I agree about not changing upstream's defaults but this is one of the instances where we are being consistent with the background image used.

Upstream uses the Orion wallpaper that I have substituted with in `cosmic-greeter` ([here](https://github.com/pop-os/cosmic-bg/blob/epoch-1.0.0-alpha.6/config/src/lib.rs#L142) and [here](https://github.com/pop-os/cosmic-bg/blob/epoch-1.0.0-alpha.6/data/v1/all#L3)). This sets the default wallpaper in absence of any wallpaper set by user.

Again, also because this Orion wallpaper is what upsteram uses in their marketing materials. I think the use of wallpapers from `pop-wallpapers` is probably a carry-over from the GNOME shell and an unintentional mistake.
