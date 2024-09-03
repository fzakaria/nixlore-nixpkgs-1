From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: enable updateScript & inherit meta
Date: Tue, 03 Sep 2024 21:23:59 +0000
Message-ID: <328708.rc1742707602@nixpkgs.nixlore.dev>
In-Reply-To: <328708.patch.88ef44241b6c@nixpkgs.nixlore.dev>
References: <328708@nixpkgs.nixlore.dev> <328708.patch.88ef44241b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328708#discussion_r1742707602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
> @@ -104,48 +105,54 @@ let
> [...]
> +    install -m 444 -D ${plex-desktop}/meta/gui/plex-desktop.desktop $out/share/applications/plex-desktop.desktop
> +    substituteInPlace $out/share/applications/plex-desktop.desktop \
> +      --replace-fail \
> +      'Icon=''${SNAP}/meta/gui/icon.png' \
> +      'Icon=${plex-desktop}/meta/gui/icon.png' \
> +      --replace-fail \
> +      'Exec=plex-desktop' \
> +      'Exec=plex-desktop-${version}'

```suggestion
      --replace-fail 'Icon=''${SNAP}/meta/gui/icon.png' 'Icon=${plex-desktop}/meta/gui/icon.png' \
      --replace-fail 'Exec=plex-desktop' 'Exec=plex-desktop-${version}'
```
