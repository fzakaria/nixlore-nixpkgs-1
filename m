From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: init at 0.1.4
Date: Sun, 26 Nov 2023 16:44:06 +0000
Message-ID: <270121.rc1405432291@nixpkgs.nixlore.dev>
In-Reply-To: <270121.patch.d30dca1cd85f@nixpkgs.nixlore.dev>
References: <270121@nixpkgs.nixlore.dev> <270121.patch.d30dca1cd85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270121#discussion_r1405432291
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [ pkgs.libthai ];
> +
> +  extraInstallCommands = ''
> +    # Installs .desktop files
> +    install -Dm444 ${appimageContents}/${name}.desktop -t $out/share/applications
> +    install -Dm444 ${appimageContents}/${name}.png -t $out/share/pixmaps
> +    substituteInPlace $out/share/applications/${name}.desktop \
> +      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${name}'

```suggestion
    install -Dm444 ${appimageContents}/spacedrive.desktop -t $out/share/applications
    install -Dm444 ${appimageContents}/spacedrive.png -t $out/share/pixmaps
    substituteInPlace $out/share/applications/spacedrive.desktop \
      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=spacedrive'
```
