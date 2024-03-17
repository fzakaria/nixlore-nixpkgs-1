From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-kde: 0.2.4 -> 0.2.6
Date: Sun, 17 Mar 2024 15:00:05 +0000
Message-ID: <296564.rc1527530525@nixpkgs.nixlore.dev>
In-Reply-To: <296564.patch.c4a251356e67@nixpkgs.nixlore.dev>
References: <296564@nixpkgs.nixlore.dev> <296564.patch.c4a251356e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296564#discussion_r1527530525
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
> @@ -1,62 +1,89 @@
> [...]
> +lib.checkListOfEnum "Invalid window decoration style, valid styles are ${toString validWinDecStyles}" validWinDecStyles winDecStyles
>  
> -  installPhase = ''
> -    runHook preInstall
> -    patchShebangs .
> +stdenvNoCC.mkDerivation
> +  rec {
> +    pname = "kde";

TBH this should be rectified to be `catppuccin-kde` like all the other Catppuccin themes — I know it's been here for a while but now's the time to do it, I think
