From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-workspaces-epoch: substitute fallback background path
Date: Fri, 11 Apr 2025 02:53:13 +0000
Message-ID: <397783.rc2038722406@nixpkgs.nixlore.dev>
In-Reply-To: <397783.rc2038318090@nixpkgs.nixlore.dev>
References: <397783@nixpkgs.nixlore.dev> <397783.rc2038318090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397783#discussion_r2038722406
X-GitHub-Login: JohnRTitor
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

Old - from `pop-wallpapers` package: https://github.com/pop-os/wallpapers/blob/03a25a14a76eaf3825b980ab50aad6698c1c5a35/original/kate-hazen-COSMIC-desktop-wallpaper.png

New - from `cosmic-wallpapers` package: https://github.com/pop-os/cosmic-wallpapers/blob/189c2c63d31da84ebb161acfd21a503f98a1b4c7/original/orion_nebula_nasa_heic0601a.jpg

I still think we shouldn't change upstream defaults without good reason. but I will leave this to Cosmic maintainers
