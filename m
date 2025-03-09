From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joplin-desktop: XDG compliant desktop entry
Date: Sun, 09 Mar 2025 05:30:20 +0000
Message-ID: <388347.rc1986222439@nixpkgs.nixlore.dev>
In-Reply-To: <388347.patch.ccb32eb2dd93@nixpkgs.nixlore.dev>
References: <388347@nixpkgs.nixlore.dev> <388347.patch.ccb32eb2dd93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388347#discussion_r1986222439
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
> @@ -53,11 +53,10 @@ let
> [...]
> -      install -Dm444 ${appimageContents}/@joplinapp-desktop.png -t $out/share/pixmaps
> -      substituteInPlace $out/share/applications/@joplinapp-desktop.desktop \
> -        --replace 'Exec=AppRun' 'Exec=${pname}' \
> -        --replace 'Icon=joplin' "Icon=@joplinapp-desktop"
> +      install -Dm644 ${appimageContents}/@joplinapp-desktop.desktop $out/share/applications/joplin.desktop
> +      install -Dm644 ${appimageContents}/@joplinapp-desktop.png $out/share/pixmaps/joplin.png
> +      substituteInPlace $out/share/applications/joplin.desktop \
> +        --replace-fail 'Exec=AppRun' 'Exec=${pname}'

Please use a string literal in place of pname.
