From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wootility: implement `NIXOS_OZONE_WL` and add `.desktop` file
Date: Sun, 23 Jun 2024 00:41:19 +0000
Message-ID: <321659.rc1649824763@nixpkgs.nixlore.dev>
In-Reply-To: <321659.rc1649598330@nixpkgs.nixlore.dev>
References: <321659@nixpkgs.nixlore.dev> <321659.rc1649598330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321659#discussion_r1649824763
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wootility/default.nix b/pkgs/tools/misc/wootility/default.nix
> @@ -15,6 +16,20 @@ appimageTools.wrapType2 rec {
> [...]
> +      wrapProgram $out/bin/wootility \
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +
> +      install -Dm444 ${contents}/wootility-lekker.desktop -t $out/share/applications
> +      install -Dm444 ${contents}/wootility-lekker.png -t $out/share/pixmaps
> +      substituteInPlace $out/share/applications/wootility-lekker.desktop \
> +        --replace-fail 'Exec=AppRun' 'Exec=wootility' \
> +        --replace-warn 'Name=wootility-lekker' 'Name=Wootility'

This application is called `Wootility` in all user-facing places (including the nixpkgs pname); the name `wootility-lekker` is an internal codename referring to a specific branch of development (like the `firefox` package is packaging Firefox Quantum; but that's not the user-facing name). See e.g. their website (https://wooting.io/wootility), and names the app uses to reference itself (screenshot attached of titlebar and settings page)

![image](https://github.com/NixOS/nixpkgs/assets/37938646/cf1ccf24-727f-4e06-8c22-751428505fb6)

Additionally, it is stylized with a capital first letter, which is typical for desktop entries, and it matches Wooting's branding (see screenshot, especially titlebar)
