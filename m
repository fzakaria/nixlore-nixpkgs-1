From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Sat, 25 May 2024 05:34:46 +0000
Message-ID: <295447.rc1614367516@nixpkgs.nixlore.dev>
In-Reply-To: <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1614367516
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -35,14 +38,18 @@ appimageTools.wrapAppImage rec {
> [...]
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
>  
> +    install -m 444 -D ${src}/Bazecor.desktop -t $out/share/applications
>      install -m 444 -D ${src}/bazecor.png -t $out/share/pixmaps
>  
>      mkdir -p $out/lib/udev/rules.d
> -    ln -s --target-directory=$out/lib/udev/rules.d ${./10-dygma.rules}
> +    ln -s ${./10-dygma.rules} $out/lib/udev/rules.d/10-dygma.rules

```suggestion
    install -Dm444 ${./10-dygma.rules} $out/lib/udev/rules.d/10-dygma.rules
```

Otherwise there will be one more output path in store
