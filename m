From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beekeeper-studio: 3.6.2 -> 4.0.3, refactor
Date: Thu, 23 Nov 2023 07:50:23 +0000
Message-ID: <269338.rc1403007619@nixpkgs.nixlore.dev>
In-Reply-To: <269338.rc1402851414@nixpkgs.nixlore.dev>
References: <269338@nixpkgs.nixlore.dev> <269338.rc1402851414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269338#discussion_r1403007619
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

Looks like icons/hicolor doesn't have any icons in root.

Also noticed that `file` can see resolutions, perhaps I could parse its output and then create appropriate directory.

Would be also a nice idea to have it solved for everyone by having some nativebuildinput/script/whatever you call it to just pass to it directory with icons/direct path to icon and it would create appropriate structure in $out.

unless if that's already solved and I'm blind.
