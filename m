From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigma-file-manager: init at 1.7.0
Date: Fri, 15 Dec 2023 22:38:18 +0000
Message-ID: <273954.rc1428556191@nixpkgs.nixlore.dev>
In-Reply-To: <273954.patch.4b97f4964448@nixpkgs.nixlore.dev>
References: <273954@nixpkgs.nixlore.dev> <273954.patch.4b97f4964448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273954#discussion_r1428556191
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sigma-file-manager/package.nix b/pkgs/by-name/si/sigma-file-manager/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  extraInstallCommands = ''
> +
> +      # Installs .desktop files
> +      install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications
> +      install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps
> +      substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'

```suggestion
      install -Dm444 ${appimageContents}/sigma-file-manager.desktop -t $out/share/applications
      install -Dm444 ${appimageContents}/sigma-file-manager.png -t $out/share/pixmaps
      substituteInPlace $out/share/applications/sigma-file-manager.desktop \
        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=sigma-file-manager'
```
