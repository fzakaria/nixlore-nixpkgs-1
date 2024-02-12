From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.34.0 -> 0.35.0
Date: Mon, 12 Feb 2024 17:12:44 +0000
Message-ID: <287021.rc1486512355@nixpkgs.nixlore.dev>
In-Reply-To: <287021.rc1486478391@nixpkgs.nixlore.dev>
References: <287021@nixpkgs.nixlore.dev> <287021.rc1486478391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287021#discussion_r1486512355
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
> @@ -114,17 +114,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    postInstall = ''
>      ln -s ${wlroots}/include/wlr $dev/include/hyprland/wlroots
>      ${lib.optionalString wrapRuntimeDeps ''
>        wrapProgram $out/bin/Hyprland \
> -        --suffix PATH : ${lib.makeBinPath [binutils pciutils]}
> +        --suffix PATH : ${lib.makeBinPath [binutils pciutils stdenv.cc]}

Ok, then i guess it's just the way `nix-tree` works, thank you. The option to disable the wallpapers would be nice still (i'm using a pure black background and it would be wasted space for me).

For reference, these are the dependencies of `hyprland-0.35.0` according to `nix-tree` on my system. The values in parentheses is the added size, so it's close to zero if it's already installed:

![image](https://github.com/NixOS/nixpkgs/assets/64630479/cd4e6aa5-3176-401d-b245-20f70645fde3)
