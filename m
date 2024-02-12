From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.34.0 -> 0.35.0
Date: Mon, 12 Feb 2024 17:00:03 +0000
Message-ID: <287021.rc1486496605@nixpkgs.nixlore.dev>
In-Reply-To: <287021.rc1486478391@nixpkgs.nixlore.dev>
References: <287021@nixpkgs.nixlore.dev> <287021.rc1486478391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287021#discussion_r1486496605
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

I'm not familiar with the process, that's why i'm asking. I am just wondering why the added size of `hyprland` has ballooned from around 50MB to 278MiB on my system (according to `nix-tree`) and i thought that this change is the reason for it.

However, `gcc` is now only shown as a dependency of hyprland according to `nix-tree`, so maybe it's just that nix-tree is attributing gcc to hyprland now when it was attributed to something else before.

Would the package still compile without the addition of `stdenv.cc` when it's an implicit dependency anyway?
