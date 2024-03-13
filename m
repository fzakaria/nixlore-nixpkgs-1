From: "f3rn0s" <f3rn0s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caido: 0.29.2 -> 0.33.0
Date: Wed, 13 Mar 2024 01:15:44 +0000
Message-ID: <295356.rc1522340639@nixpkgs.nixlore.dev>
In-Reply-To: <295356.rc1522117765@nixpkgs.nixlore.dev>
References: <295356@nixpkgs.nixlore.dev> <295356.rc1522117765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295356#discussion_r1522340639
X-GitHub-Login: f3rn0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
> @@ -21,8 +21,6 @@ in appimageTools.wrapType2 {
>    extraInstallCommands = ''
>      mv $out/bin/${pname}-${version} $out/bin/${pname}
>      install -m 444 -D ${appimageContents}/caido.desktop -t $out/share/applications
> -    substituteInPlace $out/share/applications/caido.desktop \
> -      --replace 'Exec=AppRun' 'Exec=${pname}'

```
[Desktop Entry]
Categories=Development;
Comment=The lightweight web security auditing toolkit
Exec=caido
Icon=caido
Name=Caido
Terminal=false
Type=Application
```

The new .AppImage doesn't contain Exec=AppRun, so I removed it.
