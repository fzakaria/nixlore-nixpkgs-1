From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Sun, 12 May 2024 18:38:12 +0000
Message-ID: <295447.rc1597689563@nixpkgs.nixlore.dev>
In-Reply-To: <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1597689563
X-GitHub-Login: gvolpe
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

I would place this behind the `enableWayland` flag as initially suggested, not sure if this would affect users on Xorg
