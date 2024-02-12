From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.34.0 -> 0.35.0
Date: Mon, 12 Feb 2024 16:46:49 +0000
Message-ID: <287021.rc1486478391@nixpkgs.nixlore.dev>
In-Reply-To: <287021.patch.f7b58a95d7c7@nixpkgs.nixlore.dev>
References: <287021@nixpkgs.nixlore.dev> <287021.patch.f7b58a95d7c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287021#discussion_r1486478391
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

@fufexan I think this is significantly adding to the derivation according to `nix-tree` (gcc-wrapper-13.2.0 is now a dependency of hyprland-0.3.5 and adds 221.36MiB).

Can this be avoided, e.g. by having it compiled by hydra and not locally?
