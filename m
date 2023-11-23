From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beekeeper-studio: 3.6.2 -> 4.0.3, refactor
Date: Thu, 23 Nov 2023 01:51:25 +0000
Message-ID: <269338.rc1402851414@nixpkgs.nixlore.dev>
In-Reply-To: <269338.patch.81d4190c484a@nixpkgs.nixlore.dev>
References: <269338@nixpkgs.nixlore.dev> <269338.patch.81d4190c484a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269338#discussion_r1402851414
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/{${pname}-${version},${pname}}
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/${pname} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +    install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications/
> +    install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps/

Why change from `hicolor/512x512` to `pixmaps`? Is there a guide or standard i may view?
