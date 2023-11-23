From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beekeeper-studio: 3.6.2 -> 4.0.3, refactor
Date: Thu, 23 Nov 2023 07:42:55 +0000
Message-ID: <269338.rc1403001730@nixpkgs.nixlore.dev>
In-Reply-To: <269338.rc1402851414@nixpkgs.nixlore.dev>
References: <269338@nixpkgs.nixlore.dev> <269338.rc1402851414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269338#discussion_r1403001730
X-GitHub-Login: surfaceflinger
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

idk, no reason rly, I just noticed that many packages with a single icon, copied from a bit random location usually have it installed in pixmaps in the end.

Also, personally - we don't know if the png in this location won't change its size in the future, making eg 256x256 location invalid. Unless if we can just put the icon in hicolor root 🤔?

Not sure what I should do here, perhaps someone could explain what's the best practice in this case?

I can revert this if you want
