From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jan: enable ozone wayland support
Date: Fri, 19 Apr 2024 06:25:44 +0000
Message-ID: <305239.rc1571882099@nixpkgs.nixlore.dev>
In-Reply-To: <305239.r2010618268@nixpkgs.nixlore.dev>
References: <305239@nixpkgs.nixlore.dev> <305239.r2010618268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305239#discussion_r1571882099
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
> @@ -17,9 +14,12 @@ appimageTools.wrapType2 {
> [...]
> -    install -Dm444 ${appimageContents}/jan.desktop -t $out/share/applications
> -    substituteInPlace $out/share/applications/jan.desktop \
> +    mv $out/bin/${pname}-${version} $out/bin/${pname}
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/${pname} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +    install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/${pname}.desktop \

Same here.
