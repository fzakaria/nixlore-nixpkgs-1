From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.34.0 -> 0.35.0
Date: Mon, 12 Feb 2024 16:49:45 +0000
Message-ID: <287021.rc1486482463@nixpkgs.nixlore.dev>
In-Reply-To: <287021.rc1486478391@nixpkgs.nixlore.dev>
References: <287021@nixpkgs.nixlore.dev> <287021.rc1486478391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287021#discussion_r1486482463
X-GitHub-Login: fufexan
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

Hyprland has an open source license, it is already compiled by Hydra. And from my Nix knowledge, the compiler will be pulled in to the system as well, since it's an implicit dependency. Please correct me if I'm wrong.
