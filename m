From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010editor: init at 15.0.1
Date: Wed, 04 Dec 2024 11:44:59 +0000
Message-ID: <331313.rc1869326722@nixpkgs.nixlore.dev>
In-Reply-To: <331313.patch.f4be7b83f154@nixpkgs.nixlore.dev>
References: <331313@nixpkgs.nixlore.dev> <331313.patch.f4be7b83f154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331313#discussion_r1869326722
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +        # Unset wrapped QT plugins since they're already included in the package,
> +        # else the program crashes because of the conflict
> +        makeWrapper $out/opt/010editor $out/bin/010editor \
> +          --unset QT_PLUGIN_PATH
> +
> +        # Copy the icon and generated desktop file
> +        install -D $out/opt/010_icon_128x128.png -t $out/share/icons/hicolor/128x128/apps/

```suggestion
        install -D $out/opt/010_icon_128x128.png $out/share/icons/hicolor/128x128/apps/010.png
```
Unless there is some reason to not use the normal naming scheme.
