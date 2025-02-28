From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] volanta: init at 1.10.10
Date: Fri, 28 Feb 2025 09:11:42 +0000
Message-ID: <385206.rc1975066835@nixpkgs.nixlore.dev>
In-Reply-To: <385206.patch.b571e6d98a0d@nixpkgs.nixlore.dev>
References: <385206@nixpkgs.nixlore.dev> <385206.patch.b571e6d98a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385206#discussion_r1975066835
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volanta/package.nix b/pkgs/by-name/vo/volanta/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # Installs the .desktop file to the appropriate location so that it can be found by launchers, etc.
> +  # Note: Volanta needs the env variable APPIMAGE=true to be set in order to work at all.
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appImageContents}/volanta.desktop $out/share/applications/volanta.desktop
> +    install -m 444 -D ${appImageContents}/volanta.png \
> +      $out/share/icons/hicolor/512x512/apps/volanta.png
> +    substituteInPlace $out/share/applications/volanta.desktop \
> +    --replace-fail 'Exec=AppRun' 'Exec=env APPIMAGE=true ${pname}'

```suggestion
    --replace-fail 'Exec=AppRun' 'Exec=env APPIMAGE=true ${meta.mainProgram}'
```
