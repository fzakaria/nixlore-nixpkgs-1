From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] responsively-app: init at 1.15.0
Date: Sat, 02 Nov 2024 14:21:44 +0000
Message-ID: <307444.rc1826578174@nixpkgs.nixlore.dev>
In-Reply-To: <307444.r2411260766@nixpkgs.nixlore.dev>
References: <307444@nixpkgs.nixlore.dev> <307444.r2411260766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307444#discussion_r1826578174
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/responsively-desktop/package.nix b/pkgs/by-name/re/responsively-desktop/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/responsivelyapp.desktop $out/share/applications/responsivelyapp.desktop
> +    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/responsivelyapp.png \
> +      $out/share/icons/hicolor/512x512/apps/responsivelyapp.png
> +    substituteInPlace $out/share/applications/responsivelyapp.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'

```suggestion
      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
```
