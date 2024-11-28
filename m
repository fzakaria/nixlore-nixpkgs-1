From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools: use version
Date: Thu, 28 Nov 2024 21:16:19 +0000
Message-ID: <359930.rc1862691909@nixpkgs.nixlore.dev>
In-Reply-To: <359930.rc1862662291@nixpkgs.nixlore.dev>
References: <359930@nixpkgs.nixlore.dev> <359930.rc1862662291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359930#discussion_r1862691909
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-rom-manager/package.nix b/pkgs/by-name/st/steam-rom-manager/package.nix
> @@ -10,11 +10,11 @@ appimageTools.wrapType2 rec {
> [...]
> +    appimageContents = appimageTools.extract { inherit pname version src; };
>      in ''
> -      install -m 444 -D ${appimageContents}/${name}.desktop -t $out/share/applications
> -      substituteInPlace $out/share/applications/${name}.desktop \
> -        --replace 'Exec=AppRun' 'Exec=${name}'
> +      install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +      substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace 'Exec=AppRun' 'Exec=${pname}'

applied
