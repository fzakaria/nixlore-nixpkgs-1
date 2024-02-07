From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heynote: init at 1.6.0
Date: Wed, 07 Feb 2024 22:15:18 +0000
Message-ID: <287071.rc1482160913@nixpkgs.nixlore.dev>
In-Reply-To: <287071.patch.7929252ae15f@nixpkgs.nixlore.dev>
References: <287071@nixpkgs.nixlore.dev> <287071.patch.7929252ae15f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287071#discussion_r1482160913
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heynote/package.nix b/pkgs/by-name/he/heynote/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    mkdir -p  $out/bin $out/share/${pname} $out/share/applications $out/share/pixmaps
> +    cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
> +    cp -a ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
> +    cp -a ${appimageContents}/usr/share/icons $out/share
> +    ln -s $out/share/icons/hicolor/0x0/apps/${pname}.png $out/share/pixmaps/${pname}.png
> +
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'

Please replace `${pname}` with `heynote`. See #277994.
