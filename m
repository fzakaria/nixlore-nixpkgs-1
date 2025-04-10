From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-workspaces-epoch: substitute fallback background path
Date: Thu, 10 Apr 2025 21:01:51 +0000
Message-ID: <397783.rc2038334193@nixpkgs.nixlore.dev>
In-Reply-To: <397783.rc2038318090@nixpkgs.nixlore.dev>
References: <397783@nixpkgs.nixlore.dev> <397783.rc2038318090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397783#discussion_r2038334193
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

Specified it in the commit message:
> Note: We are putting in a different fallback background path alltogether but I believe that this is okay because that is used by upstream in their marketing materials. Meaning, after substitution, we match marketing screenshots from upstream.

If we want to use the exact image as upstream, we can use the `pop-wallpapers` package instead but again the commit message ^ :)
