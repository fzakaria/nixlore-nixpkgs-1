From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] edex-ui: init to 2.2.8
Date: Wed, 06 Nov 2024 19:37:07 +0000
Message-ID: <344553.rc1831608779@nixpkgs.nixlore.dev>
In-Reply-To: <344553.patch.77adf02c8929@nixpkgs.nixlore.dev>
References: <344553@nixpkgs.nixlore.dev> <344553.patch.77adf02c8929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344553#discussion_r1831608779
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edex-ui/package.nix b/pkgs/by-name/ed/edex-ui/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
> +    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/${pname}.png \
> +    $out/share/icons/hicolor/512x512/apps/${pname}.png
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +    --replace 'Exec=AppRun' 'Exec=${pname} %U'

```suggestion
    --replace 'Exec=AppRun' 'Exec=edex-ui %U'
```
Same for other uses of pname. #277994
