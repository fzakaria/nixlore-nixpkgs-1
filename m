From: "gcleroux" <gcleroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Tue, 14 May 2024 00:42:38 +0000
Message-ID: <295447.rc1599244459@nixpkgs.nixlore.dev>
In-Reply-To: <295447.rc1597689563@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.rc1597689563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1599244459
X-GitHub-Login: gcleroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -17,34 +13,40 @@ appimageTools.wrapAppImage rec {
> [...]
>    extraInstallCommands = ''
> -    install -m 444 -D ${src}/Bazecor.desktop -t $out/share/applications
> -    substituteInPlace $out/share/applications/Bazecor.desktop \
> -      --replace 'Exec=Bazecor' 'Exec=bazecor'
> +    ln -s $out/bin/${pname}-${version} $out/bin/${pname}
> +
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/${pname} \

> I would place this behind the enableWayland flag as initially suggested

I thought about it a while ago and it really didn't sit right with me in the end to add a new variable to the build that we would have to maintain. I quickly looked around in the `nixpkgs` repo for other uses of the `enableWayland` input and it was never used the way I intended to use it so it felt very icky.

I updated to `river v0.3.0` recently and bazecor with the wayland flags never crashes on startup. Since Bazecor is still on `1.3.11` and has been for a while, it looks like the crashes were a compositor issue and not related to bazecor anyway. I think the best way going forward is to enable wayland support by default and users who experience problems on their side can overlay the `wrapProgram` command instead. No need for `enableWayland` anymore.


> not sure if this would affect users on Xorg

This PR has no effect on Xorg users since they won't have the `NIXOS_OZONE_WL` var set up in their `configuration.nix`. If `NIXOS_OZONE_WL` is not defined, it wraps the `bazecor` command with nothing.
