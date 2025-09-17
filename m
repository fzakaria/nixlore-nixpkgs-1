From: "samhatter" <samhatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: adding StartupWMClass to .desktop file
Date: Wed, 17 Sep 2025 23:29:26 +0000
Message-ID: <407151.rc2356994464@nixpkgs.nixlore.dev>
In-Reply-To: <407151.rc2353851965@nixpkgs.nixlore.dev>
References: <407151@nixpkgs.nixlore.dev> <407151.rc2353851965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407151#discussion_r2356994464
X-GitHub-Login: samhatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
> @@ -133,11 +143,8 @@ buildFHSEnv {
> [...]
>    extraInstallCommands = ''
>      mkdir -p $out/share/applications $out/share/icons/hicolor/scalable/apps
> -    install -m 444 -D ${plex-desktop}/meta/gui/plex-desktop.desktop $out/share/applications/plex-desktop.desktop
> -    substituteInPlace $out/share/applications/plex-desktop.desktop \
> -      --replace-fail \
> -      'Icon=''${SNAP}/meta/gui/icon.png' \
> -      'Icon=${plex-desktop}/meta/gui/icon.png'
> +    install -m 444 -D ${desktopItem}/share/applications/plex-desktop.desktop $out/share/applications/plex-desktop.desktop

> Please use copyDeskopItems

Since we return a buildFHSEnv, I'm not sure if I can add a copyDesktopItems hook. How do you suggest I go about incorporating copyDesktopItems?
